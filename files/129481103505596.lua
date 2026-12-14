local ALLOWED_PLACE_ID = 129481103505596
local SCRIPT_URL = "https://raw.githubusercontent.com/NOXIEMHub/Noxium/main/files/scrip02.lua"

if game.PlaceId ~= ALLOWED_PLACE_ID then
    warn("[Config] สคริปต์นี้รันได้เฉพาะแมพ PlaceId: " .. tostring(ALLOWED_PLACE_ID))
    return
end

local success, err = pcall(function()
    local source = game:HttpGet(SCRIPT_URL)
    local fn = loadstring(source)
    if type(fn) == "function" then
        fn()
    else
        error("ไม่สามารถ compile โค้ดจาก URL ได้")
    end
end)

if not success then
    warn("[Config] โหลดสคริปต์ไม่สำเร็จ: " .. tostring(err))
end
