"""Texture edits for the WRP orangutans (run with Python + OpenCV, outside Blender).

    python orangutan_texture_tools.py baby  <baby_original.png>  <baby_out.png>
    python orangutan_texture_tools.py adult <adult_original.png> <adult_out.png>

baby  : repaints model C (stylised baby) toward a real infant orangutan. Pixels are classified by
        colour, not by UV island, because the texture is an auto-generated atlas.
          doll-pink skin       -> dusky grey-brown (detail kept by scaling with local brightness)
          eye whites + rings   -> dark brown (orangutans show almost no white of the eye)
          white muzzle         -> pale pink (infants have pale skin round the mouth and eyes)
          drawn smile, painted catchlights -> removed by inpainting
          fur                  -> slightly redder, value x1.1
adult : model A coat: hue +3 deg, saturation x0.9, value x0.8 (adult males are darker, browner).
Status: PROPOSED (2026-12-14).
"""
import sys
import numpy as np
import cv2


def _hsv(img):
    hsv = cv2.cvtColor(img, cv2.COLOR_BGR2HSV).astype(np.float32)
    return hsv[..., 0] * 2, hsv[..., 1] / 255, hsv[..., 2] / 255


def _soft(m, k):
    return cv2.GaussianBlur(m.astype(np.float32), (k, k), 0)[..., None]


def _tint(L, mask, rgb, strength):
    m = mask.astype(bool)
    mean = L[m].mean() if m.any() else 0.5
    rel = (L / max(mean, 1e-3)) ** strength
    return np.clip(rel[..., None] * np.array(rgb[::-1], np.float32), 0, 1)


def _scale_fur(img, dh, ks, kv, select):
    hsv = cv2.cvtColor(img, cv2.COLOR_BGR2HSV).astype(np.float32)
    H, S, V = hsv[..., 0] * 2, hsv[..., 1] / 255, hsv[..., 2] / 255
    m = cv2.GaussianBlur(select(H, S, V).astype(np.float32), (7, 7), 0)
    hsv[..., 0] = np.clip(hsv[..., 0] + m * dh / 2, 0, 179)
    hsv[..., 1] = np.clip(hsv[..., 1] * (1 + m * (ks - 1)), 0, 255)
    hsv[..., 2] = np.clip(hsv[..., 2] * (1 + m * (kv - 1)), 0, 255)
    return cv2.cvtColor(hsv.astype(np.uint8), cv2.COLOR_HSV2BGR)


def baby(src):
    H, S, V = _hsv(src)
    L = cv2.cvtColor(src, cv2.COLOR_BGR2GRAY).astype(np.float32) / 255
    im = src.astype(np.float32) / 255
    pupil = (V < 0.14).astype(np.uint8)
    pink = ((~((V > 0.72) & (S < 0.28))) & (S > 0.12) & (S < 0.55) & (V > 0.42) & ((H < 35) | (H > 330))).astype(np.uint8)
    near = cv2.dilate(pupil, cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (75, 75)))
    eye = near & ((S < 0.4) & (V > 0.25)).astype(np.uint8) & (1 - pupil)
    muzzle = ((V > 0.62) & (S < 0.32)).astype(np.uint8) & (1 - near)
    out = im * (1 - _soft(pink, 5)) + _tint(L, pink, (0.40, 0.31, 0.28), 0.6) * _soft(pink, 5)
    out = out * (1 - _soft(muzzle, 11)) + _tint(L, muzzle, (0.62, 0.47, 0.42), 0.25) * _soft(muzzle, 11)
    out = out * (1 - _soft(eye, 7)) + _tint(L, eye, (0.22, 0.13, 0.08), 0.15) * _soft(eye, 7)
    out = (np.clip(out, 0, 1) * 255).astype(np.uint8)
    # remove the drawn smile and painted catchlights
    g = cv2.cvtColor(out, cv2.COLOR_BGR2GRAY).astype(np.float32)
    zone = cv2.dilate(muzzle, cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (9, 9)))
    smile = cv2.dilate(((g < cv2.blur(g, (31, 31)) - 18) & (zone > 0)).astype(np.uint8), np.ones((3, 3), np.uint8))
    _, _, Vo = _hsv(out)
    spot = cv2.dilate(((Vo > 0.55) & (near > 0) & (pupil == 0)).astype(np.uint8), np.ones((5, 5), np.uint8))
    out = cv2.inpaint(out, np.clip(smile + spot, 0, 1).astype(np.uint8) * 255, 7, cv2.INPAINT_TELEA)
    out = _scale_fur(out, -4, 1.0, 1.0, lambda h, s, v: (s > 0.6) & (v > 0.15) & (h < 40))
    return _scale_fur(out, 0, 1.0, 1.1, lambda h, s, v: (s > 0.6) & (v > 0.15) & (h < 40))


def adult(src):
    return _scale_fur(src, 3, 0.9, 0.8, lambda h, s, v: (s > 0.35) & (v > 0.2) & ((h < 40) | (h > 340)))


if __name__ == "__main__":
    mode, a, b = sys.argv[1:4]
    img = cv2.imread(a, cv2.IMREAD_COLOR)
    cv2.imwrite(b, baby(img) if mode == "baby" else adult(img))
