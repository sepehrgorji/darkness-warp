local WarpSystem = {
    ped = PlayerPedId
}

function WarpSystem:ExecuteWarp(targetCoords)
    local currentPed = self.ped()
    
    if IsPedInAnyVehicle(currentPed) then 
        self.veh = GetVehiclePedIsIn(currentPed, false)
        self.targetPos = targetCoords
        self.cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", 1)
        
        RenderScriptCams(true, 1, 1500, true, true)
        self:ProcessCameraTransition(self.cam)
    else
        SetEntityCoords(currentPed, targetCoords.x, targetCoords.y, targetCoords.z, false, false, false, false)
    end
end

function WarpSystem:ProcessCameraTransition(cam)
    local vehPos = GetEntityCoords(self.veh)
    local vehFront = GetEntityForwardVector(self.veh)
    local camPos = vehPos - (vehFront * 3.0) - vector3(0.0, 0.0, 2.0)

    local _, _, rotZ = table.unpack(GetEntityRotation(self.ped()))
    local camFov = GetGameplayCamFov()

    SetCamCoord(cam, camPos.x, camPos.y, camPos.z + 0.2)
    PointCamAtCoord(cam, vehPos.x, vehPos.y, vehPos.z + 0.2)
    SetCamFov(cam, camFov - 20.0)

    Wait(1500)
    
    SetPedCoordsKeepVehicle(self.ped(), self.targetPos.x, self.targetPos.y, self.targetPos.z)
    
    -- Update positions after warp
    vehPos = GetEntityCoords(self.veh)
    vehFront = GetEntityForwardVector(self.veh)
    camPos = vehPos - (vehFront * 3.0) - vector3(0.0, 0.0, 2.0)
    
    SetCamCoord(cam, camPos.x, camPos.y, camPos.z + 0.2)
    PointCamAtCoord(cam, vehPos.x, vehPos.y, vehPos.z + 0.2)

    Wait(1000)
    RenderScriptCams(false, 1, 1500, false, false)
    DestroyCam(cam, false)
end

-- Optimized UI Rendering
local function Draw3DText(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    if not onScreen then return end

    local camCoords = GetGameplayCamCoords()
    local distance = #(camCoords - vector3(x, y, z))
    local scale = (1 / distance) * 2
    local fov = (1 / GetGameplayCamFov()) * 100
    scale = scale * fov * 0.3

    SetTextScale(0.0, scale)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextOutline()
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    DrawText(_x, _y)
end

-- Main Thread
CreateThread(function()
    while true do 
        local sleep = 1500
        local pedCoords = GetEntityCoords(WarpSystem.ped())

        for _, warpData in pairs(Config.Warps) do
            local dist = #(pedCoords - warpData.Enter)
            
            if dist < 10.0 then 
                sleep = 0 
                local color = warpData.MarkerColor or {r = 255, g = 255, b = 255}
                
                DrawMarker(2, warpData.Enter.x, warpData.Enter.y, warpData.Enter.z, 
                    0.0, 0.0, 0.0, 0.0, 180.0, 0.0, 
                    0.3, 0.3, 0.3, 
                    color.r, color.g, color.b, 200, 
                    false, true, 2, nil, nil, false)
                
                if dist < 2.0 then
                    Draw3DText(warpData.Enter.x, warpData.Enter.y, warpData.Enter.z + 0.4, "~p~[E]~w~ - Warp")
                    if IsControlJustReleased(1, 38) then -- E key
                        WarpSystem:ExecuteWarp(warpData.Exit)
                    end
                end
            end
        end
        Wait(sleep)
    end
end)