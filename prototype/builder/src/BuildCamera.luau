-- WRP Builder prototype 0.2 — build camera (child module of StarterPlayerScripts.WRP_BuildClient)
-- Free camera over the land, like a park builder: pan, orbit, zoom, follows the ground.
--   keyboard: WASD / arrows pan, Q/E orbit (read from InputActions by the client script)
--   mouse: wheel zoom, right-drag orbit and tilt, middle-drag pan; a short right click (no drag)
--          calls `OnRightClick` instead, which the client uses as "cancel"
--   touch: pinch zoom, two-finger rotate, two-finger drag pan
-- Status: PROPOSED (2026-12-14).

local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local Cam = {}
Cam.__index = Cam

local function terrainParams(): RaycastParams
	local p = RaycastParams.new()
	p.FilterType = Enum.RaycastFilterType.Include
	p.FilterDescendantsInstances = { workspace.Terrain }
	p.IgnoreWater = false
	return p
end

function Cam.new(config, bounds)
	local self = setmetatable({}, Cam)
	self.cfg = config
	self.bounds = bounds -- { x0, x1, z0, z1 }
	self.active = false
	self.pan = Vector2.zero -- set every frame by the client (InputAction state)
	self.orbit = 0
	self.params = terrainParams()
	self.conns = {}
	self.OnRightClick = nil :: (() -> ())?
	return self
end

function Cam:groundY(x: number, z: number, fallback: number): number
	local r = workspace:Raycast(Vector3.new(x, 600, z), Vector3.new(0, -900, 0), self.params)
	return if r then r.Position.Y else fallback
end

function Cam:Enter(focus: Vector3, yaw: number)
	local c = self.cfg
	self.focus, self.tFocus = focus, focus
	self.yaw, self.tYaw = yaw, yaw
	self.pitch, self.tPitch = math.rad(c.startPitch), math.rad(c.startPitch)
	self.dist, self.tDist = c.startDist, c.startDist
	self.active = true
	local camera = workspace.CurrentCamera
	camera.CameraType = Enum.CameraType.Scriptable

	local dragOrbit, dragPan = false, false
	local rightStart, rightMoved = 0, 0
	table.insert(self.conns, UIS.InputBegan:Connect(function(input, gp)
		if input.UserInputType == Enum.UserInputType.MouseButton2 and not gp then
			dragOrbit = true
			rightStart, rightMoved = os.clock(), 0
			UIS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
		elseif input.UserInputType == Enum.UserInputType.MouseButton3 and not gp then
			dragPan = true
		end
	end))
	table.insert(self.conns, UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			if dragOrbit and os.clock() - rightStart < 0.35 and rightMoved < 6 and self.OnRightClick then
				self.OnRightClick()
			end
			dragOrbit = false
			UIS.MouseBehavior = Enum.MouseBehavior.Default
		elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
			dragPan = false
		end
	end))
	table.insert(self.conns, UIS.InputChanged:Connect(function(input, gp)
		if input.UserInputType == Enum.UserInputType.MouseWheel and not gp then
			self.tDist = math.clamp(self.tDist * (1 - c.zoomStep * input.Position.Z), c.minDist, c.maxDist)
		elseif input.UserInputType == Enum.UserInputType.MouseMovement then
			if dragOrbit then
				rightMoved += input.Delta.Magnitude
				self.tYaw -= math.rad(input.Delta.X * c.dragOrbit)
				self.tPitch = math.clamp(self.tPitch + math.rad(input.Delta.Y * c.dragOrbit), math.rad(c.minPitch), math.rad(c.maxPitch))
			elseif dragPan then
				self:panBy(Vector2.new(-input.Delta.X, input.Delta.Y) * self.tDist * 0.0025)
			end
		end
	end))
	table.insert(self.conns, UIS.TouchPinch:Connect(function(_, scale, _, state, gp)
		if gp then
			return
		end
		if state == Enum.UserInputState.Begin then
			self.pinchStart = self.tDist
		elseif self.pinchStart and scale > 0 then
			self.tDist = math.clamp(self.pinchStart / scale, c.minDist, c.maxDist)
		end
	end))
	table.insert(self.conns, UIS.TouchRotate:Connect(function(_, rotation, _, state, gp)
		if gp then
			return
		end
		if state == Enum.UserInputState.Begin then
			self.rotStart = self.tYaw
		elseif self.rotStart then
			self.tYaw = self.rotStart - math.rad(rotation)
		end
	end))
	table.insert(self.conns, UIS.TouchPan:Connect(function(positions, translation, _, state, gp)
		if gp or #positions < 2 then
			return
		end
		if state == Enum.UserInputState.Begin then
			self.panStart = self.tFocus
		elseif self.panStart then
			local f = self.tDist * 0.004
			local r = CFrame.Angles(0, self.tYaw, 0)
			local d = r.RightVector * (-translation.X * f) + r.LookVector * (translation.Y * f)
			self.tFocus = self:clampFocus(self.panStart + Vector3.new(d.X, 0, d.Z))
		end
	end))

	RunService:BindToRenderStep("WRP_BuildCamera", Enum.RenderPriority.Camera.Value + 1, function(dt)
		self:step(dt)
	end)
end

function Cam:clampFocus(p: Vector3): Vector3
	local b = self.bounds
	return Vector3.new(math.clamp(p.X, b.x0, b.x1), p.Y, math.clamp(p.Z, b.z0, b.z1))
end

-- move the focus in camera-relative directions: v.X right, v.Y forward (studs)
function Cam:panBy(v: Vector2)
	local r = CFrame.Angles(0, self.tYaw, 0)
	local d = r.RightVector * v.X + r.LookVector * v.Y
	self.tFocus = self:clampFocus(self.tFocus + Vector3.new(d.X, 0, d.Z))
end

function Cam:step(dt: number)
	local c = self.cfg
	if self.pan.Magnitude > 0.01 then
		self:panBy(self.pan * c.panSpeed * self.tDist * dt)
	end
	if math.abs(self.orbit) > 0.01 then
		self.tYaw += math.rad(self.orbit * c.orbitSpeed * dt)
	end
	local gy = self:groundY(self.tFocus.X, self.tFocus.Z, self.tFocus.Y)
	self.tFocus = Vector3.new(self.tFocus.X, gy, self.tFocus.Z)
	local a = 1 - math.exp(-c.smooth * dt)
	self.focus = self.focus:Lerp(self.tFocus, a)
	self.yaw += (self.tYaw - self.yaw) * a
	self.pitch += (self.tPitch - self.pitch) * a
	self.dist += (self.tDist - self.dist) * a
	local offset = (CFrame.Angles(0, self.yaw, 0) * CFrame.Angles(-self.pitch, 0, 0)).LookVector * -self.dist
	local pos = self.focus + offset
	-- keep the camera above the ground between it and the focus
	local hit = workspace:Raycast(self.focus + Vector3.new(0, 1, 0), offset, self.params)
	if hit then
		pos = hit.Position - offset.Unit * 1.5
	end
	local camera = workspace.CurrentCamera
	camera.CFrame = CFrame.lookAt(pos, self.focus)
	camera.Focus = CFrame.new(self.focus)
end

function Cam:GetFocus(): Vector3
	return self.focus
end

function Cam:GetYaw(): number
	return self.yaw
end

function Cam:Exit()
	self.active = false
	RunService:UnbindFromRenderStep("WRP_BuildCamera")
	for _, c in self.conns do
		c:Disconnect()
	end
	self.conns = {}
	UIS.MouseBehavior = Enum.MouseBehavior.Default
	workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
end

return Cam
