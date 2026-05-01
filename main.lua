if getgenv().F3Xmod then return getgenv().F3Xmod end

local RunService=game:GetService("RunService")
local Players=game:GetService("Players")
local plr=Players.LocalPlayer

local function getchar(p) return (p or plr).Character end

local function getf3x()
	local c=getchar()
	local t=c and c:FindFirstChild("F3X") or plr.Backpack:FindFirstChild("F3X")
	if t and not c:FindFirstChild("F3X") then getchar():FindFirstChildWhichIsA("Humanoid"):EquipTool(t) end
	local s=t:FindFirstChild("SyncAPl") or t:FindFirstChild("SyncAPI")
	local r=s:FindFirstChild("ServerEndPoint") or s:FindFirstChild("ServerEndPoint"..utf8.char(8203))
	return {tool=t,handle=t:FindFirstChild("Handle"),sync=r}
end

local queue={}
local stream={}

local finished=Instance.new("BindableEvent")

local function addq(part,changes)
	queue[part]=changes
end

local function doq()
	local ch={}
	for p,props in queue do
		local s={}
		for k,v in props do
			local bk=#k==4 or #k==8 or #k==16 and k.."\0." or k.."\0"
			s[bk]=v
		end
		table.insert(ch,{Part=p,Surfaces=s})
	end
	queue={}
	if #ch>0 then getf3x().sync:InvokeServer("SyncSurface",ch) end
	finished:Fire(#ch)
end

RunService.Heartbeat:Connect(function()
	for p,props in stream do
		if not props then continue end
		local pt={}
		for _,pr in props do pt[pr]=p[pr] end
		addq(p,pt)
	end
	doq()
end)

local F3Xmod={}

F3Xmod.GetF3X=getf3x
F3Xmod.GetCharacter=getchar

F3Xmod.QueuePartChange=function(p,c) addq(p,c) return finished.Event:Wait() end
F3Xmod.QueuePartChangeAsync=addq

F3Xmod.StartStreaming=function(parts,props)
	for _,p in parts do stream[p]=props end
end
F3Xmod.StopStreaming=function(parts)
	for _,p in parts do stream[p]=nil end
end

F3Xmod.Clone=function(parts) return getf3x().sync:InvokeServer("JUgZNEWGGdWu",parts) end

F3Xmod.CreatePart=function(shape,cf)
	local shapes={"Normal","Truss","Wedge","Corner","Cylinder","Ball","Seat","Vehicle Seat","Spawn"}
	return getf3x().sync:InvokeServer("ztyCETNySL1Y",shapes[shape or 1] or "Normal",cf)
end

F3Xmod.Remove=function(parts) getf3x().sync:InvokeServer("bwQ1YR25XRpc",parts) end
F3Xmod.Restore=function(parts) getf3x().sync:InvokeServer("euq28hgFDHqS",parts) end

F3Xmod.Move=function(data) getf3x().sync:InvokeServer("eysFEmrS4f94",data) end
F3Xmod.Resize=function(data) getf3x().sync:InvokeServer("ewdgAalIUk47",data) end
F3Xmod.Rotate=F3Xmod.Move

F3Xmod.Color=function(data) getf3x().sync:InvokeServer("aGBcjBm2jh21",data) end
F3Xmod.Surfaces=function(data) getf3x().sync:InvokeServer("nCV90LPVwSR2",data) end

F3Xmod.CreateLights=function(data) return getf3x().sync:InvokeServer("Tqtsy2IOruAY",data) end
F3Xmod.SyncLights=function(data) getf3x().sync:InvokeServer("GNLqGAadViXu",data) end

F3Xmod.CreateDecorations=function(data) return getf3x().sync:InvokeServer("5IbqCcBiVsrp",data) end
F3Xmod.SyncDecorations=function(data) getf3x().sync:InvokeServer("hg3vP4YsnaPD",data) end

F3Xmod.CreateSpecialMesh=function(data) return getf3x().sync:InvokeServer("JgsKqcLctEW7",data) end
F3Xmod.SyncSpecialMesh=function(data) getf3x().sync:InvokeServer("LbALt5VLjJYq",data) end

F3Xmod.CreateTextures=function(data) return getf3x().sync:InvokeServer("qqSNCtPwOMMD",data) end
F3Xmod.SyncTextures=function(data) getf3x().sync:InvokeServer("de1wvqp5o4ZZ",data) end

F3Xmod.SyncAnchored=function(data) getf3x().sync:InvokeServer("VA4fHFfNXnne",data) end
F3Xmod.SyncCanCollide=function(data) getf3x().sync:InvokeServer("LwGYa30PF5Ln",data) end
F3Xmod.SyncMaterial=function(data) getf3x().sync:InvokeServer("pIAugi8tzJG1",data) end

F3Xmod.CreateWelds=function(p0,p1) return getf3x().sync:InvokeServer("ZlxQn1bV2N6X",p1,p0) end
F3Xmod.RemoveWelds=function(welds) getf3x().sync:InvokeServer("r5fxU6bTHCs7",welds) end
F3Xmod.RestoreWelds=function(welds) getf3x().sync:InvokeServer("gHWAqmW4rrdf",welds) end

F3Xmod.RecolorHandle=function(color) getf3x().sync:InvokeServer("VSyJoGy4XA23",color) end

getgenv().F3Xmod=F3Xmod
return F3Xmod
