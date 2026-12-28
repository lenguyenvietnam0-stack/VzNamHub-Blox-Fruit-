-- Loader cua loader: chi bao TAI THANH CONG hoac LOI
-- Log luu o workspace: VzNamHub_LoaderLog.txt

-- Sua o day: ten + link (hoac ten file trong workspace), chay theo thu tu tu tren xuong
local DANH_SACH = {
	{ "VzNamHub", "https://gist.githubusercontent.com/lenguyenvietnam0-stack/6f16694b4ab7e987e43ff9efbd20e617/raw/2d3245b40b8f25afb2e32482449f58fd71c1eba9/loader.lua" },
}

local FILE = "VzNamHub_LoaderLog.txt"
local lines = {}

local function log(text, ok)
	table.insert(lines, os.date("%H:%M:%S ") .. text)
	pcall(writefile, FILE, table.concat(lines, "\n"))

	if ok then
		print(text)
	else
		warn(text)
	end

	task.spawn(function()
		for _ = 1, 5 do
			local sent = pcall(function()
				game:GetService("StarterGui"):SetCore("SendNotification", {
					Title = ok and "Loader: OK" or "Loader: LỖI",
					Text = string.sub(text, 1, 180),
					Duration = ok and 5 or 15
				})
			end)

			if sent then
				break
			end

			task.wait(1)
		end
	end)
end

-- Dem tung lop: moi lan co code goi loadstring thi bao lop do tai duoc hay loi
-- (khong phai sua hay ma hoa lai cac loader ben trong)
local real = loadstring
local layer = 0

getgenv().loadstring = function(code, chunkname)
	layer += 1

	local id = layer
	local chunk, problem = real(code, chunkname)

	if chunk then
		log("Lớp " .. id .. ": tải thành công", true)
	else
		log("Lớp " .. id .. ": lỗi - " .. tostring(problem) .. " | nhận: " .. string.sub(tostring(code), 1, 100), false)
	end

	return chunk, problem
end

local function load(name, source)
	local ok, code = pcall(function()
		if string.sub(source, 1, 4) == "http" then
			return game:HttpGet(source)
		end

		return readfile(source)
	end)

	if not ok or type(code) ~= "string" or code == "" then
		log(name .. ": lỗi tải - " .. tostring(code), false)

		return false
	end

	if string.sub(code, 1, 3) == "404" then
		log(name .. ": lỗi tải - link không tồn tại (404)", false)

		return false
	end

	local chunk, syntax = real(code, "=" .. name)

	if not chunk then
		log(name .. ": lỗi cú pháp - " .. tostring(syntax), false)

		return false
	end

	local ran, problem = xpcall(chunk, function(err)
		return tostring(err) .. "\n" .. debug.traceback()
	end)

	if not ran then
		log(name .. ": lỗi khi chạy - " .. tostring(problem), false)

		return false
	end

	log(name .. ": tải thành công", true)

	return true
end

for _, item in ipairs(DANH_SACH) do
	-- cai truoc loi thi dung, khong chay cai sau
	if not load(item[1], item[2]) then
		break
	end
end
