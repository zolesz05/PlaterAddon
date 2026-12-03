-- Plain-Lua tests for class-colored enemy player health bars (Lua 5.1 or later), run from the repository root:
--   lua tools/test_class_color.lua
-- Part 1 loads Core.lua and Threat.lua with stubbed UnitIsPlayer, UnitClass and RAID_CLASS_COLORS and checks
-- ns.ClassColor: the client's class color, the built-in Classic table without RAID_CLASS_COLORS, and nil for a
-- non-player, an erroring or unreadable UnitClass and an unknown class file.
-- Part 2 loads Core.lua, Threat.lua, Combo.lua and Plates.lua and drives ns.UpdatePlate with the real ns.ReadThreat:
-- with classColors on an attackable player's health bar takes the class color; mobs, and players with classColors off,
-- keep the threat or reaction color they had before.
-- Exits non-zero on any failure.
local root=(arg and arg[0] or ""):match("^(.-)[/\\]?tools[/\\][^/\\]+$") or "."
if root=="" then root="." end
local unpack=unpack or table.unpack
local SECRET=setmetatable({},{__tostring=function() return "<secret>" end})
local failures,count=0,0

-- A frame stub: any method (a capitalised key) is a no-op that records its call in frame.calls[method].
local frameMethods={}
local function NewFrame(kind,parent,template)
    local frame={kind=kind,parent=parent,template=template,calls={},shown=true}
    return setmetatable(frame,{__index=function(t,key)
        if frameMethods[key] then return frameMethods[key] end
        if type(key)~="string" or not key:match("^%u") then return nil end
        return function(self,...)
            local list=self.calls[key] or {}
            self.calls[key]=list
            list[#list+1]={...}
            if key=="Show" then self.shown=true elseif key=="Hide" then self.shown=false end
        end
    end})
end
function frameMethods.CreateTexture(self) return NewFrame("Texture",self) end
function frameMethods.CreateFontString(self) return NewFrame("FontString",self) end
function frameMethods.GetFrameLevel() return 1 end
function frameMethods.IsShown(self) return self.shown end
function frameMethods.GetStatusBarTexture(self) return NewFrame("Texture",self) end
function CreateFrame(kind,name,parent,template) return NewFrame(kind,parent,template) end
SlashCmdList={}
issecretvalue=function(v) return rawequal(v,SECRET) end

-- The units the stubbed API knows: player flag, class file (or a function standing in for UnitClass), reaction, threat.
local units
local function Units(list) units=list end
function UnitIsPlayer(unit) return units[unit] and units[unit].player or false end
function UnitClass(unit)
    local u=units[unit]
    if not u then return nil end
    if type(u.class)=="function" then return u.class() end
    return "Localized",u.class,1
end
function UnitReaction(unit) return units[unit] and units[unit].reaction end
function UnitExists(unit) return units[unit]~=nil end
function UnitCanAttack(_,unit) return units[unit]~=nil end
function UnitAffectingCombat(unit)
    if unit=="player" then return units.player and units.player.combat or false end
    return units[unit] and units[unit].combat or false
end
function UnitDetailedThreatSituation(_,unit)
    local u=units[unit]
    if u and u.tanking~=nil then return u.tanking,u.status,u.percent end
end
function UnitIsTapDenied(unit) return units[unit] and units[unit].tapped or false end
function UnitIsUnit() return false end

local function test(name,fn)
    count=count+1
    RAID_CLASS_COLORS=nil
    local ok,err=pcall(fn)
    if ok then print("ok   "..name) else failures=failures+1;print("FAIL "..name..": "..tostring(err)) end
end
local function eq(actual,expected,what)
    if actual~=expected then error((what or "value")..": expected "..tostring(expected)..", got "..tostring(actual),2) end
end
local function near(actual,expected,what)
    if type(actual)~="number" or math.abs(actual-expected)>1e-6 then
        error((what or "value")..": expected "..tostring(expected)..", got "..tostring(actual),2)
    end
end
local function ExpectColor(color,r,g,b,what)
    if type(color)~="table" then error(what..": expected a color, got "..tostring(color),2) end
    near(color[1],r,what.." r");near(color[2],g,what.." g");near(color[3],b,what.." b")
end
-- The client's table for a few classes, with values the built-in table does not use, to tell the two apart.
local function ClientColors()
    return {MAGE={r=0.1,g=0.2,b=0.3},ROGUE={r=0.9,g=0.8,b=0.7},WARRIOR={r=SECRET,g=0.5,b=0.5}}
end
local CLASSIC={WARRIOR={0.78,0.61,0.43},PALADIN={0.96,0.55,0.73},HUNTER={0.67,0.83,0.45},ROGUE={1,0.96,0.41},
    PRIEST={1,1,1},SHAMAN={0,0.44,0.87},MAGE={0.25,0.78,0.92},WARLOCK={0.53,0.53,0.93},DRUID={1,0.49,0.04}}

-- Part 1: ns.ClassColor.
do
    local ns={}
    assert(loadfile(root.."/MotevePlates/Core.lua"))("MotevePlates",ns)
    assert(loadfile(root.."/MotevePlates/Threat.lua"))("MotevePlates",ns)
    local function Call(unit)
        local ok,color=pcall(ns.ClassColor,unit)
        if not ok then error("ClassColor raised: "..tostring(color),2) end
        return color
    end
    test("player_mage_client_color",function()
        RAID_CLASS_COLORS=ClientColors()
        Units({nameplate1={player=true,class="MAGE"}})
        ExpectColor(Call("nameplate1"),0.1,0.2,0.3,"mage from RAID_CLASS_COLORS")
        Units({nameplate1={player=true,class="ROGUE"}})
        ExpectColor(Call("nameplate1"),0.9,0.8,0.7,"rogue from RAID_CLASS_COLORS")
    end)
    test("player_mage_builtin_color",function()
        Units({nameplate1={player=true,class="MAGE"}})
        ExpectColor(Call("nameplate1"),0.25,0.78,0.92,"mage")
    end)
    test("non_player_nil",function()
        RAID_CLASS_COLORS=ClientColors()
        Units({nameplate1={player=false,class="MAGE"}})
        eq(Call("nameplate1"),nil,"mob with a class")
        Units({nameplate1={player=SECRET,class="MAGE"}})
        eq(Call("nameplate1"),nil,"secret UnitIsPlayer")
        Units({nameplate1={player=1,class="MAGE"}})
        eq(Call("nameplate1"),nil,"non-boolean UnitIsPlayer")
        Units({})
        eq(Call("nameplate1"),nil,"missing unit")
        local saved=UnitIsPlayer;UnitIsPlayer=nil
        Units({nameplate1={player=true,class="MAGE"}})
        local ok,color=pcall(ns.ClassColor,"nameplate1")
        UnitIsPlayer=saved
        eq(ok,true,"no UnitIsPlayer does not raise");eq(color,nil,"no UnitIsPlayer")
    end)
    test("unit_class_errors_nil",function()
        RAID_CLASS_COLORS=ClientColors()
        Units({nameplate1={player=true,class=function() error("UnitClass blocked") end}})
        eq(Call("nameplate1"),nil,"erroring UnitClass")
        local saved=UnitClass;UnitClass=nil
        local ok,color=pcall(ns.ClassColor,"nameplate1")
        UnitClass=saved
        eq(ok,true,"no UnitClass does not raise");eq(color,nil,"no UnitClass")
    end)
    test("unit_class_non_string_nil",function()
        RAID_CLASS_COLORS=ClientColors()
        for what,file in pairs({number=7,boolean=true,table={},empty="",secret=SECRET}) do
            Units({nameplate1={player=true,class=function() return "Localized",file,1 end}})
            eq(Call("nameplate1"),nil,what.." class file")
        end
        Units({nameplate1={player=true,class=function() return nil end}})
        eq(Call("nameplate1"),nil,"nil class file")
    end)
    test("unknown_class_nil",function()
        Units({nameplate1={player=true,class="DEATHKNIGHT_X"}})
        eq(Call("nameplate1"),nil,"unknown without RAID_CLASS_COLORS")
        RAID_CLASS_COLORS=ClientColors()
        eq(Call("nameplate1"),nil,"unknown with RAID_CLASS_COLORS")
    end)
    test("no_raid_class_colors_builtin_all_nine",function()
        RAID_CLASS_COLORS=nil
        local n=0
        for file,c in pairs(CLASSIC) do
            n=n+1
            Units({nameplate1={player=true,class=file}})
            ExpectColor(Call("nameplate1"),c[1],c[2],c[3],file)
        end
        eq(n,9,"nine Classic classes")
    end)
    test("unreadable_raid_class_colors_builtin",function()
        Units({nameplate1={player=true,class="MAGE"}})
        RAID_CLASS_COLORS=SECRET
        ExpectColor(Call("nameplate1"),0.25,0.78,0.92,"secret table")
        RAID_CLASS_COLORS="colors"
        ExpectColor(Call("nameplate1"),0.25,0.78,0.92,"non-table global")
        RAID_CLASS_COLORS={MAGE="blue"}
        ExpectColor(Call("nameplate1"),0.25,0.78,0.92,"non-table entry")
        RAID_CLASS_COLORS={MAGE={r=0.1,g=0.2}}
        ExpectColor(Call("nameplate1"),0.25,0.78,0.92,"entry without b")
        RAID_CLASS_COLORS=ClientColors()
        Units({nameplate1={player=true,class="WARRIOR"}})
        ExpectColor(Call("nameplate1"),0.78,0.61,0.43,"entry with a secret r")
        Units({nameplate1={player=true,class="DRUID"}})
        ExpectColor(Call("nameplate1"),1,0.49,0.04,"class missing from the client's table")
    end)
end

-- Part 2: ns.UpdatePlate's health bar color.
local ns={}
assert(loadfile(root.."/MotevePlates/Core.lua"))("MotevePlates",ns)
assert(loadfile(root.."/MotevePlates/Threat.lua"))("MotevePlates",ns)
ns.Dots={Clear=function() end}
ns.StopNativeAuras=function() end
ns.UseNativeAuras=function() return false end
assert(loadfile(root.."/MotevePlates/Combo.lua"))("MotevePlates",ns)
assert(loadfile(root.."/MotevePlates/Plates.lua"))("MotevePlates",ns)
ns.StylePlate=function() end;ns.UpdateDotMarker=function() end;ns.UpdateQuestMarker=function() end
ns.TargetStyle=function() end;ns.PlaceThreatText=function() end;ns.UpdateRaidMarker=function() end
ns.LevelColor=function() return 1,1,1 end

local function Plate()
    local f=NewFrame("Frame")
    f.unit="nameplate1";f.raidHolder=NewFrame("Frame",f);f.raid=NewFrame("Texture",f.raidHolder)
    f.questBadge=NewFrame("Frame",f);f.cast=NewFrame("StatusBar",f);f.cast.icon=NewFrame("Texture",f)
    f.dot=NewFrame("StatusBar",f);f.auras={NewFrame("Frame",f)}
    for _,key in ipairs({"name","level","health","healthText","healthPct","threatText","threatPct"}) do f[key]=NewFrame("Frame",f) end
    local uf={alpha=1}
    function uf:GetAlpha() return self.alpha end
    function uf:SetAlpha(a) self.alpha=a end
    f.base={UnitFrame=uf}
    return f
end
local function DB(classColors,colorThreat)
    local d={};for key,value in pairs(ns.defaults) do d[key]=value end
    d.role="dps";d.showCast=false;d.showAuras=false;d.showComboPoints=false
    d.classColors=classColors;d.colorThreat=colorThreat
    ns.db=d
end
-- The health bar color ns.UpdatePlate sets on a fresh plate for nameplate1.
local function BarColor()
    local f=Plate()
    local ok,err=pcall(ns.UpdatePlate,f,false)
    if not ok then error("UpdatePlate raised: "..tostring(err),2) end
    local calls=f.health.calls.SetStatusBarColor
    if not calls then error("health bar color never set",2) end
    return {unpack(calls[#calls],1,3)}
end
local S=ns.ThreatStates

test("update_plate_player_class_color",function()
    DB(true,true)
    Units({player={combat=false},nameplate1={player=true,class="MAGE",reaction=2}})
    ExpectColor(BarColor(),0.25,0.78,0.92,"mage, built-in")
    RAID_CLASS_COLORS=ClientColors()
    ExpectColor(BarColor(),0.1,0.2,0.3,"mage, client table")
    Units({player={combat=true},nameplate1={player=true,class="ROGUE",reaction=4,combat=true,tanking=true,status=3,percent=100}})
    ExpectColor(BarColor(),0.9,0.8,0.7,"rogue in combat, passive reaction")
    DB(true,false)
    ExpectColor(BarColor(),0.9,0.8,0.7,"rogue with threat colors off")
end)
test("update_plate_class_colors_off_unchanged",function()
    RAID_CLASS_COLORS=ClientColors()
    DB(false,true)
    Units({player={combat=false},nameplate1={player=true,class="MAGE",reaction=2}})
    local c=S.neutral.color
    ExpectColor(BarColor(),c[1],c[2],c[3],"hostile player, reaction red")
    Units({player={combat=true},nameplate1={player=true,class="MAGE",reaction=4,combat=true,tanking=true,status=3,percent=100}})
    c=S.passive.color
    ExpectColor(BarColor(),c[1],c[2],c[3],"passive player in combat, never a threat color")
    DB(false,false)
    ExpectColor(BarColor(),c[1],c[2],c[3],"threat colors off too")
end)
test("update_plate_unknown_class_unchanged",function()
    DB(true,true)
    Units({player={combat=false},nameplate1={player=true,class=function() error("blocked") end,reaction=2}})
    local c=S.neutral.color
    ExpectColor(BarColor(),c[1],c[2],c[3],"unreadable class")
    Units({player={combat=false},nameplate1={player=true,class="NEWCLASS",reaction=2}})
    ExpectColor(BarColor(),c[1],c[2],c[3],"unknown class")
end)
test("update_plate_mob_unchanged",function()
    RAID_CLASS_COLORS=ClientColors()
    for _,on in ipairs({true,false}) do
        local what=on and "classColors on" or "classColors off"
        DB(on,true)
        -- A mob that answers UnitClass (as every unit does) still keeps the mob colors.
        Units({player={combat=false},nameplate1={player=false,class="WARRIOR",reaction=2}})
        local c=S.neutral.color;ExpectColor(BarColor(),c[1],c[2],c[3],what.." hostile mob")
        Units({player={combat=false},nameplate1={player=false,class="WARRIOR",reaction=4}})
        c=S.passive.color;ExpectColor(BarColor(),c[1],c[2],c[3],what.." passive mob")
        Units({player={combat=false},nameplate1={player=false,class="WARRIOR",reaction=2,tapped=true}})
        c=S.tapped.color;ExpectColor(BarColor(),c[1],c[2],c[3],what.." tapped mob")
        Units({player={combat=true},nameplate1={player=false,class="MAGE",reaction=2,combat=true,tanking=true,status=3,percent=100}})
        c=S.danger.color;ExpectColor(BarColor(),c[1],c[2],c[3],what.." mob attacking the player")
        DB(on,false)
        c=S.neutral.color;ExpectColor(BarColor(),c[1],c[2],c[3],what.." same mob with threat colors off")
    end
end)
ns.db=nil

print(string.format("%d/%d passed",count-failures,count))
if failures>0 then os.exit(1) end
