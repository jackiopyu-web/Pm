-- Project Mommy UI migration
-- New UI library: ProjectMommy_Rebuilt_UI.lua
-- Existing feature code and callbacks retained from v5_clean.lua.txt
local v, tbl

do

local a=cloneref or(function(...)return...end)
local b=delfolder or deletefolder
local c=delfile or deletefile
local d=makefolder
local e=writefile
local f=readfile
local g=setmetatable({},{
__index=function(g,h)
rawset(g,h,a(game:GetService(h)))
return rawget(g,h)
end
})
local h=g.MarketplaceService
local i=g.UserInputService
local j=g.TweenService
local k=g.HttpService
local l=g.RunService
local m=g.Players
local n=l.Heartbeat
local o=m.LocalPlayer
local p=o:GetMouse()
local q=(gethui or function()return g.CoreGui end)()
local r={
Darker={
Colors={
Background=ColorSequence.new{
ColorSequenceKeypoint.new(0.00,Color3.fromRGB(0,0,0)),
ColorSequenceKeypoint.new(0.50,Color3.fromRGB(32.5,32.5,32.5)),
ColorSequenceKeypoint.new(1.00,Color3.fromRGB(0,0,0))
},
Primary=Color3.fromRGB(88,101,242),
OnPrimary=Color3.fromRGB(61,67,135),
ScrollBar=Color3.fromRGB(1,76,105),
Stroke=Color3.fromRGB(45,45,45),
Error=Color3.fromRGB(255,102,102),
Icons=Color3.fromRGB(232,233,235),
JoinButton=Color3.fromRGB(37,128,69),
Link=Color3.fromRGB(40,150,255),
Dialog={Background=Color3.fromRGB(28,28,28)},
Buttons={Holding=Color3.fromRGB(34,34,34),Default=Color3.fromRGB(28,28,30)},
Border={Holding=Color3.fromRGB(60,60,60),Default=Color3.fromRGB(38,38,38)},
Text={Default=Color3.fromRGB(255,255,255),Dark=Color3.fromRGB(200,200,200),Darker=Color3.fromRGB(175,175,175)},
Slider={SliderBar=Color3.fromRGB(1,76,105),SliderNumber=Color3.fromRGB(232,233,235)},
Dropdown={Holder=Color3.fromRGB(30,30,30)}
},
Icons={
Error="rbxassetid://10709752996",
Button="rbxassetid://10709791437",
Close="rbxassetid://10747384394",
TextBox="rbxassetid://15637081879",
Search="rbxassetid://10734943674",
Keybind="rbxassetid://10734982144",
Dropdown={Open="rbxassetid://10709791523",Close="rbxassetid://10709790948"}
},
Font={
Normal=Enum.Font.BuilderSans,
Medium=Enum.Font.BuilderSansMedium,
Bold=Enum.Font.BuilderSansBold,
ExtraBold=Enum.Font.BuilderSansExtraBold,
SliderValue=Enum.Font.FredokaOne
},
BackgroundTransparency=0.03
},
Midnight={
Colors={
Background=ColorSequence.new{
ColorSequenceKeypoint.new(0.00,Color3.fromRGB(2,5,15)),
ColorSequenceKeypoint.new(0.50,Color3.fromRGB(4,10,28)),
ColorSequenceKeypoint.new(1.00,Color3.fromRGB(2,5,15))
},
Primary=Color3.fromRGB(0,70,255),
OnPrimary=Color3.fromRGB(0,40,170),
ScrollBar=Color3.fromRGB(0,55,230),
Stroke=Color3.fromRGB(10,25,65),
Error=Color3.fromRGB(255,65,75),
Icons=Color3.fromRGB(190,215,255),
JoinButton=Color3.fromRGB(40,190,80),
Link=Color3.fromRGB(40,110,255),
Dialog={Background=Color3.fromRGB(3,7,20)},
Buttons={Holding=Color3.fromRGB(5,15,45),Default=Color3.fromRGB(3,9,30)},
Border={Holding=Color3.fromRGB(0,60,210),Default=Color3.fromRGB(10,25,65)},
Text={Default=Color3.fromRGB(235,242,255),Dark=Color3.fromRGB(175,200,240),Darker=Color3.fromRGB(125,155,205)},
Slider={SliderBar=Color3.fromRGB(0,55,230),SliderNumber=Color3.fromRGB(190,215,255)},
Dropdown={Holder=Color3.fromRGB(3,8,25)}
},
Icons={
Error="rbxassetid://10709752996",
Button="rbxassetid://10709791437",
Close="rbxassetid://10747384394",
TextBox="rbxassetid://15637081879",
Search="rbxassetid://10734943674",
Keybind="rbxassetid://10734982144",
Dropdown={Open="rbxassetid://10709791523",Close="rbxassetid://10709790948"}
},
Font={
Normal=Enum.Font.BuilderSans,
Medium=Enum.Font.BuilderSansMedium,
Bold=Enum.Font.BuilderSansBold,
ExtraBold=Enum.Font.BuilderSansExtraBold,
SliderValue=Enum.Font.FredokaOne
},
BackgroundTransparency=0.03
},
Ocean={
Colors={
Background=ColorSequence.new{
ColorSequenceKeypoint.new(0.00,Color3.fromRGB(4,10,26)),
ColorSequenceKeypoint.new(0.50,Color3.fromRGB(6,18,44)),
ColorSequenceKeypoint.new(1.00,Color3.fromRGB(4,10,26))
},
Primary=Color3.fromRGB(0,222,255),
OnPrimary=Color3.fromRGB(0,135,178),
ScrollBar=Color3.fromRGB(0,188,225),
Stroke=Color3.fromRGB(8,48,80),
Error=Color3.fromRGB(255,65,75),
Icons=Color3.fromRGB(185,248,255),
JoinButton=Color3.fromRGB(40,190,80),
Link=Color3.fromRGB(55,228,255),
Dialog={Background=Color3.fromRGB(4,12,32)},
Buttons={Holding=Color3.fromRGB(8,34,65),Default=Color3.fromRGB(5,22,46)},
Border={Holding=Color3.fromRGB(0,175,218),Default=Color3.fromRGB(8,50,88)},
Text={Default=Color3.fromRGB(188,248,255),Dark=Color3.fromRGB(142,215,238),Darker=Color3.fromRGB(102,180,212)},
Slider={SliderBar=Color3.fromRGB(0,188,225),SliderNumber=Color3.fromRGB(185,248,255)},
Dropdown={Holder=Color3.fromRGB(4,14,38)}
},
Icons={
Error="rbxassetid://10709752996",
Button="rbxassetid://10709791437",
Close="rbxassetid://10747384394",
TextBox="rbxassetid://15637081879",
Search="rbxassetid://10734943674",
Keybind="rbxassetid://10734982144",
Dropdown={Open="rbxassetid://10709791523",Close="rbxassetid://10709790948"}
},
Font={
Normal=Enum.Font.BuilderSans,
Medium=Enum.Font.BuilderSansMedium,
Bold=Enum.Font.BuilderSansBold,
ExtraBold=Enum.Font.BuilderSansExtraBold,
SliderValue=Enum.Font.FredokaOne
},
BackgroundTransparency=0.03
},
Rose={
Colors={
Background=ColorSequence.new{
ColorSequenceKeypoint.new(0.00,Color3.fromRGB(18,4,6)),
ColorSequenceKeypoint.new(0.50,Color3.fromRGB(32,8,12)),
ColorSequenceKeypoint.new(1.00,Color3.fromRGB(18,4,6))
},
Primary=Color3.fromRGB(255,55,82),
OnPrimary=Color3.fromRGB(168,28,48),
ScrollBar=Color3.fromRGB(218,42,68),
Stroke=Color3.fromRGB(75,12,20),
Error=Color3.fromRGB(255,65,75),
Icons=Color3.fromRGB(255,205,215),
JoinButton=Color3.fromRGB(40,190,80),
Link=Color3.fromRGB(255,95,115),
Dialog={Background=Color3.fromRGB(14,3,6)},
Buttons={Holding=Color3.fromRGB(45,10,16),Default=Color3.fromRGB(28,6,10)},
Border={Holding=Color3.fromRGB(215,38,62),Default=Color3.fromRGB(80,14,24)},
Text={Default=Color3.fromRGB(255,222,228),Dark=Color3.fromRGB(228,178,190),Darker=Color3.fromRGB(192,138,152)},
Slider={SliderBar=Color3.fromRGB(218,42,68),SliderNumber=Color3.fromRGB(255,205,215)},
Dropdown={Holder=Color3.fromRGB(16,4,8)}
},
Icons={
Error="rbxassetid://10709752996",
Button="rbxassetid://10709791437",
Close="rbxassetid://10747384394",
TextBox="rbxassetid://15637081879",
Search="rbxassetid://10734943674",
Keybind="rbxassetid://10734982144",
Dropdown={Open="rbxassetid://10709791523",Close="rbxassetid://10709790948"}
},
Font={
Normal=Enum.Font.BuilderSans,
Medium=Enum.Font.BuilderSansMedium,
Bold=Enum.Font.BuilderSansBold,
ExtraBold=Enum.Font.BuilderSansExtraBold,
SliderValue=Enum.Font.FredokaOne
},
BackgroundTransparency=0.03
},
Emerald={
Colors={
Background=ColorSequence.new{
ColorSequenceKeypoint.new(0.00,Color3.fromRGB(4,12,6)),
ColorSequenceKeypoint.new(0.50,Color3.fromRGB(6,20,10)),
ColorSequenceKeypoint.new(1.00,Color3.fromRGB(4,12,6))
},
Primary=Color3.fromRGB(0,255,105),
OnPrimary=Color3.fromRGB(0,158,60),
ScrollBar=Color3.fromRGB(0,218,88),
Stroke=Color3.fromRGB(0,55,24),
Error=Color3.fromRGB(255,65,75),
Icons=Color3.fromRGB(185,255,215),
JoinButton=Color3.fromRGB(40,190,80),
Link=Color3.fromRGB(55,255,135),
Dialog={Background=Color3.fromRGB(4,14,7)},
Buttons={Holding=Color3.fromRGB(8,32,15),Default=Color3.fromRGB(5,20,9)},
Border={Holding=Color3.fromRGB(0,215,85),Default=Color3.fromRGB(0,58,26)},
Text={Default=Color3.fromRGB(198,255,225),Dark=Color3.fromRGB(152,232,192),Darker=Color3.fromRGB(112,200,158)},
Slider={SliderBar=Color3.fromRGB(0,218,88),SliderNumber=Color3.fromRGB(185,255,215)},
Dropdown={Holder=Color3.fromRGB(4,16,8)}
},
Icons={
Error="rbxassetid://10709752996",
Button="rbxassetid://10709791437",
Close="rbxassetid://10747384394",
TextBox="rbxassetid://15637081879",
Search="rbxassetid://10734943674",
Keybind="rbxassetid://10734982144",
Dropdown={Open="rbxassetid://10709791523",Close="rbxassetid://10709790948"}
},
Font={
Normal=Enum.Font.BuilderSans,
Medium=Enum.Font.BuilderSansMedium,
Bold=Enum.Font.BuilderSansBold,
ExtraBold=Enum.Font.BuilderSansExtraBold,
SliderValue=Enum.Font.FredokaOne
},
BackgroundTransparency=0.03
},
Sunset={
Colors={
Background=ColorSequence.new{
ColorSequenceKeypoint.new(0.00,Color3.fromRGB(8,2,7)),
ColorSequenceKeypoint.new(0.50,Color3.fromRGB(35,8,24)),
ColorSequenceKeypoint.new(1.00,Color3.fromRGB(8,2,7))
},
Primary=Color3.fromRGB(255,105,180),
OnPrimary=Color3.fromRGB(120,20,75),
ScrollBar=Color3.fromRGB(255,105,180),
Stroke=Color3.fromRGB(90,20,55),
Error=Color3.fromRGB(255,65,75),
Icons=Color3.fromRGB(255,205,242),
JoinButton=Color3.fromRGB(40,190,80),
Link=Color3.fromRGB(255,105,215),
Dialog={Background=Color3.fromRGB(12,4,16)},
Buttons={Holding=Color3.fromRGB(40,10,52),Default=Color3.fromRGB(26,6,36)},
Border={Holding=Color3.fromRGB(225,38,162),Default=Color3.fromRGB(82,16,70)},
Text={Default=Color3.fromRGB(255,235,245),Dark=Color3.fromRGB(235,175,205),Darker=Color3.fromRGB(195,125,160)},
Slider={SliderBar=Color3.fromRGB(255,105,180),SliderNumber=Color3.fromRGB(255,205,242)},
Dropdown={Holder=Color3.fromRGB(14,5,20)}
},
Icons={
Error="rbxassetid://10709752996",
Button="rbxassetid://10709791437",
Close="rbxassetid://10747384394",
TextBox="rbxassetid://15637081879",
Search="rbxassetid://10734943674",
Keybind="rbxassetid://10734982144",
Dropdown={Open="rbxassetid://10709791523",Close="rbxassetid://10709790948"}
},
Font={
Normal=Enum.Font.BuilderSans,
Medium=Enum.Font.BuilderSansMedium,
Bold=Enum.Font.BuilderSansBold,
ExtraBold=Enum.Font.BuilderSansExtraBold,
SliderValue=Enum.Font.FredokaOne
},
BackgroundTransparency=0.03
}
}for s,t in r do
t.Name=s
table.freeze(t)
end
local s={
Information={
Version="v1.1.0",
GitHubOwner="von63rd"
},
Default={
Theme="Sunset",
UISize=UDim2.fromOffset(500,360),
TabSize=132
},
Themes=r,
Connections={},
Options={},
Tabs={}
}
s.Info=s.Information
s.Save=s.Default
local t=workspace.CurrentCamera.ViewportSize local u=function(
u, v, w)
table.insert(s.Connections,u[w or"Connect"](u,v))end
local v={}
v.__index=v local w=function(
w, x)
for y in x:gmatch"[^%.]+"do
w=w[y]
end
return w end local x=function(
x, y, z, A)
if not A then
A=s.CurrentTheme
end
x[y]=w(A,if type(z)=="function"then z()else z)end local y=function(
y, z, A)
for B,C in A do
x(z,B,C,y)
end end local z=function(
z, A)
if d then
local B=z:split"/"
B[#B]=nil
local C=table.concat(B,"/")
if C~=""and(isfolder==nil or not isfolder(C))then
d(C)
end
end
e(z,A)end
local A=false
local B={
MAX_SCALE=1.6,
MIN_SCALE=0.6,
TEXTBOX={
PLACEHOLDER_TEXT="Input"
}
}
function v:add(C,D)
self.Descendants[D]=C
if self.IS_RENDERING then
y(s.CurrentTheme,C,D)
end
end
function v:update()
if self.IS_RENDERING and not self.UPDATED_OBJECTS then
local C=s.CurrentTheme
self.UPDATED_OBJECTS=true
for D,E in self.Descendants do
local F=typeof(E)
if F=="table"then E:update()continue end
y(C,E,D)
end
end
end
function v:destroy()
local C=self.Parent and table.find(self.Parent.Descendants)
if C then
table.remove(self.Parent.Descendants,C)
end
table.clear(self.Descendants)
setmetatable(self,nil)
end
function v:changeRendering(C)
if self.IS_RENDERING~=C then
self.IS_RENDERING=C
self.UPDATED_OBJECTS=false
end
end
function v:new()
local C=setmetatable({
IS_RENDERING=true,
UPDATED_OBJECTS=false,
Descendants={},
Parent=self.Descendants~=nil and self or nil
},v)
if self.Descendants then
table.insert(self.Descendants,C)
end
return C
end
local C=v:new()
local D,E={}do
local F={}
local G={}do
G.ElementsTable={
Corner=function(H)
return E("UICorner",{
CornerRadius=H or UDim.new(0,8)
})
end,
Stroke=function(H,I)
return E("UIStroke",{
Color=H or Color3.fromRGB(60,60,60),
Thickness=I or 1
})
end,
Image=function(H)
return E("ImageLabel",{
Image=H or"",
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1)
})
end,
Button=function()
return E("TextButton",{
Text="",
Size=UDim2.fromScale(1,1),
AutoButtonColor=false
})
end,
Padding=function(H,I,J,K)
return E("UIPadding",{
PaddingLeft=H or UDim.new(0,10),
PaddingRight=I or UDim.new(0,10),
PaddingTop=J or UDim.new(0,10),
PaddingBottom=K or UDim.new(0,10)
})
end,
ListLayout=function(H)
return E("UIListLayout",{
Padding=H or UDim.new(0,5)
})
end,
Text=function(H)
return E("TextLabel",{
BackgroundTransparency=1,
Text=H or""
})
end,
Gradient=function(H)
return E("UIGradient",{
Color=H
})
end
}
function G:Create(H,I,...)
local J=self.ElementsTable[I]
if J then
local K=J(...)
K.Parent=H
return K
end
end
end
local H={}
function H:Childs(I)
for J=1,#I do
I[J].Parent=self
end
end
function H:Elements(I)
for J,K in pairs(I)do
if type(K)=="table"then
D.SetProperties(G:Create(self,J),K)
else
G:Create(self,J,K)
end
end
end
function H:ThemeTag(I)
local J=I.OBJECTS
I.OBJECTS=nil
return(J or C):add(self,I)
end
function D:SetProperties(I)
for J,K in pairs(I)do
if H[J]then
H[J](self,K)
else
self[J]=K
end
end
end
function D:SetValues(...)
local I=self
for J,K in{...}do
local L=typeof(K)
if L=="table"then
D.SetProperties(I,K)
else
I[if L=="string"then"Name"else"Parent"]=K
end
end
return I
end
local I
function D:Draggable(J,K,L)
local M,N,O,P
local Q=K or 0.28
local R=0
local S local T=function(
T)
local U=T.Position-N
local V
R=tick()
if L then
V=L(
O.X.Scale,O.X.Offset+U.X/J.Scale,
O.Y.Scale,O.Y.Offset+U.Y/J.Scale
)
else
V=UDim2.new(
O.X.Scale,O.X.Offset+U.X/J.Scale,
O.Y.Scale,O.Y.Offset+U.Y/J.Scale
)
end
self.Position=self.Position:Lerp(V,Q)end local U=function()
while I==self do
if(tick()-R)>=1 then
S()
break
end
task.wait()
end end
local V={
[Enum.UserInputType.MouseButton1]=true,
[Enum.UserInputType.Touch]=true
}
local W={
[Enum.UserInputType.MouseMovement]=true,
[Enum.UserInputType.Touch]=true
}
u(self.InputBegan,function(X)
if A==false and I==nil and V[X.UserInputType]then
N=X.Position
O=self.Position
I=self
R=tick()
A=true
local Y;
function S()
A=false
I=nil
Y:Disconnect()
end
task.spawn(U)
Y=X.Changed:Connect(function()
if X.UserInputState==Enum.UserInputState.End then
S()
end
end)
end
end)
u(i.InputChanged,function(X)
if I==self and W[X.UserInputType]then
T(X)
end
end)
end
function D:CreateNewTemplate(J)
return D.CloneObject(F[self],J)
end
function D.new(J,...)
return D.SetValues(Instance.new(J),...)
end
E=D.new
end local F=function(
F)
if F==nil then
return{}
end
if type(F)~="function"and type(F)~="table"then
error(`Failed to get Callback: 'function', or 'table' expected, got {typeof(F)}`,2)
end
if type(F)~="function"then
local G=F[1]
local H=F[2]
F=function(I)
G[H]=I
end
end
return table.pack(F)end local G=function(
G, ...)
for H=1,#G do
task.spawn(G[H],...)
end end
local H="vonlib"
local I=q:FindFirstChild(H)
if not I then
I=E("ScreenGui",H,q,{
IgnoreGuiInset=true
})
end local J=function(
J, K, L, M, ...)
local N=TweenInfo.new(M,EasingStyle or Enum.EasingStyle.Quint,...)
return j:Create(J,N,{
[K]=L
})end local K=function(
K)
local L={}
for M=1,#K do
rawset(L,K[M],true)
end
return L end
local L=K(string.split"\n\t,_:;()[]#&=!. \"'*^<>$")local M=function(
M)
return string.gsub(M:lower(),".",function(N)
return L[N]and""or N
end)end local N=function(
N)
local O,P,Q=tostring(N),"",0
for R=#O,1,-1 do
P=O:sub(R,R)..P
Q+=1
if R>1 and Q%3==0 then
P=","..P
end
end
return P end local O=function(
O)
local P="rbxassetid://"
return O:sub(1,#P)==P end local P=function(
P)
return math.clamp((workspace.CurrentCamera.ViewportSize.Y/450)*P,0.55,2.0) end local Q=function(
Q)
local R=math.floor(Q/60)
local S=math.floor(Q/60/60)
Q=math.floor((Q-(R*60))*10)/10
R=R-(S*60)
if S>0 then
return`{S}h {R}m {math.floor(Q)}s`
elseif R>0 then
return`{R}m {math.floor(Q)}s`
else
return tostring(Q)
end end
local R={}do
local S={}
local T={}
local U={}
local V={}
local W
local X
local Y
local Z
local _
local aa
local ab
local ac
local ad
local ae
local af=""
local ag={SelectedTab=1,Minimized=false}
ag.__index=ag
local ah={}
ah.__index=ah
local ai={}
ai.__index=ai
local aj={}
aj.__index=aj
local ak={}do local al=function()
local al={}
al.__index=function(am,an)
return al[an]or rawget(ai,an)
end
return al end
local am=al()
ak.TextBox=am
local an=al()
ak.Toggle=an
local ao=al()
ak.Slider=ao
local ap=al()
ak.Dropdown=ap
local aq=al()
ak.Keybind=aq
local ar=al()
ak.Dialog=ar local as=function()
Z.Closed=true
Z.Closing=false
setmetatable(Z,nil)
Z=nil
aa.Parent=nil end local at=function()
if Z~=nil then
Z:Close()
end end
function ar:NewOption(au)
local av=au[1]or au.Name or au.Title
local aw=F(au[2]or au.Callback)
table.insert(aw,at)
assert(type(av)=="string",`"Dialog.NewOption.Name". 'string' expected, got {typeof(av)}`)
local ax=E("TextButton",{
AutoButtonColor=false,
Size=UDim2.fromScale(0.2,1),
BackgroundTransparency=1,
TextSize=10,
Text=av,
Elements={
Corner=UDim.new(1,0)
},
ThemeTag={
BackgroundColor3="Colors.Buttons.Default",
TextColor3="Colors.Text.Dark",
Font="Font.Normal"
}
})
local ay=J(ax,"BackgroundTransparency",0,0.3)
local az=J(ax,"BackgroundTransparency",1,0.3)
u(ax.MouseLeave,function()az:Play()end)
u(ax.MouseEnter,function()ay:Play()end)
u(ax.Activated,function()G(aw)end)
ax.Parent=aa.Template.Options
end
function ar:Close(au)
if self.Closed or self.Closing or Z~=self then
return nil
end
self.Closing=true
local av=J(self.TEMPLATE,"Size",self.NEW_SIZE,0.1)
av:Play()
if au then
av.Completed:Wait()
as()
else
u(av.Completed,as)
end
end
function ar.new(au,av)
return setmetatable({
TITLE_LABEL=au,
DESCRIPTION_LABEL=au,
Content=au.Text,
Title=av.Text,
Closed=false,
Closing=false,
Kind="Dialog"
},ar)
end
function ap:SetEnabled(au)
assert(type(au)=="table",`"Dropdown.SetEnabled[param 1]". 'table' expected, got {typeof(au)}`)
self.SET_ENABLED_OPTIONS(au)
end
function ap:Clear()
self.CLEAR_DROPDOWN()
end
function ap:NewOptions(...)
self:Clear()
self:Add(...)
end
function ap:GetOptionsCount()
return#self.DROPDOWN_OPTIONS
end
function ap:Remove(...)
local au={...}
assert(#au>0,"'Dropdown.Remove' requires one or more options.")
for av,aw in au do
self.REMOVE_DROPDOWN_OPTION(aw)
end
end
function ap:Add(...)
local au={...}
assert(#au>0,"'Dropdown.Add' requires one or more options.")
for av,aw in au do
self.ADD_DROPDOWN_OPTION(aw)
end
end
function ap.new(au,av,aw,ax,ay)
return setmetatable({
CALLBACKS=ay,
DESTROY_ELEMENT=av,
VISIBLE_ELEMENT=av,
TITLE_LABEL=aw,
DESCRIPTION_LABEL=ax,
Description=ax.Text,
Title=aw.Text,
Parent=au,
Kind="Dropdown"
},ap)
end
function ao:SetValue(au)
assert(type(au)=="number",`"Slider.SetValue". 'number' expected, got {typeof(au)}`)
if self.Value~=au then
self.WHEN_VALUE_CHANGED(au)
end
end
function ao.new(au,av,aw,ax,ay)
return setmetatable({
CALLBACKS=ay,
DESTROY_ELEMENT=av,
VISIBLE_ELEMENT=av,
TITLE_LABEL=aw,
DESCRIPTION_LABEL=ax,
Description=ax.Text,
Title=aw.Text,
Parent=au,
Kind="Slider"
},ao)
end
function an:SetValue(au)
assert(type(au)=="boolean",`"Toggle.SetValue". 'boolean' expected, got {typeof(au)}`)
if self.Value~=au then
self.Value=au
self.WHEN_VALUE_CHANGED(au)
end
end
function an.new(au,av,aw,ax,ay,az)
return setmetatable({
CALLBACKS=az,
WHEN_VALUE_CHANGED=ay,
DESTROY_ELEMENT=av,
VISIBLE_ELEMENT=av,
TITLE_LABEL=aw,
DESCRIPTION_LABEL=ax,
Description=ax.Text,
Title=aw.Text,
Parent=au,
Kind="Toggle"
},an)
end
function am:SetText(au)
assert(type(au)=="string",`"TextBox.SetText". 'string' expected, got {typeof(au)}`)
self.TEXTBOX.Text=au
return self
end
function am:SetPlaceholder(au)
assert(type(au)=="string",`"TextBox.SetPlaceholder". 'string' expected, got {typeof(au)}`)
self.TEXTBOX.PlaceholderText=au
return self
end
function am:CaptureFocus()
self.TEXTBOX:CaptureFocus()
return self
end
function am:Clear()
self.TEXTBOX.Text=""
return self
end
function am:SetTextFilter(au)
if au~=nil then
assert(type(au)=="function",`"TextBox.SetTextFilter[param 1]". 'function', or 'nil' expected, got {typeof(au)}`)
end
self.TEXTBOX_TEXT_FILTER=au
return self
end
function am.new(au,av,aw,ax,ay,az)
return setmetatable({
Title=av.Text,
Description=aw.Text,
DESCRIPTION_LABEL=aw,
TITLE_LABEL=av,
CALLBACKS=az,
DESTROY_ELEMENT=ax,
VISIBLE_ELEMENT=ax,
TEXTBOX=ay,
BUTTON=ax,
Parent=au,
Kind="TextBox"
},am)
end
am.Set=am.SetText
an.Set=an.SetValue
ao.Set=ao.SetValue
end local al=function(
al, am, an)
local ao=E("TextButton","Button",an,{
Size=UDim2.new(1,0,0,24),
AutoButtonColor=false,
Text="",
Elements={
Corner=UDim.new(0,6)
},
ThemeTag={
BackgroundColor3="Colors.Buttons.Default"
},
Childs={
E("TextLabel","Title",{
BackgroundTransparency=1,
Font=Enum.Font.GothamMedium,
Text=am.Title,
TextSize=10,
TextXAlignment=Enum.TextXAlignment.Left,
TextTransparency=(FirstTab and 0.3)or 0,
TextTruncate=Enum.TextTruncate.AtEnd,
ThemeTag={
TextColor3="Colors.Text.Default"
}
})
}
})
local ap=E("Frame",ao,{
Position=UDim2.new(0,1,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
Size=UDim2.fromOffset(4,4),
BackgroundTransparency=1,
ThemeTag={
BackgroundColor3="Colors.Primary"
},
Elements={
Corner=UDim.new(0.5,0)
}
})
local aq=E("ScrollingFrame","Container",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,1),
AnchorPoint=Vector2.new(0,1),
ScrollBarThickness=1.5,
BackgroundTransparency=1,
ScrollBarImageTransparency=0.2,
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y,
BorderSizePixel=0,
CanvasSize=UDim2.new(),
ThemeTag={
ScrollBarImageColor3="Colors.ScrollBar"
},
Elements={
Padding={
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingTop=UDim.new(0,10),
PaddingBottom=UDim.new(0,10)
},
ListLayout={
Padding=UDim.new(0,5)
}
}
})
local ar=E("ImageLabel",ao,{
Position=UDim2.new(0,8,0.5),
Size=UDim2.new(0,13,0,13),
AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,
ImageTransparency=0.3,
Image=am.Icon or""
})local as=function()
local as=string.sub(ar.Image,1,13)=="rbxassetid://"
local at=ao.Title
ar.Visible=as
at.Size=UDim2.new(1,as and-25 or-15,1)
at.Position=UDim2.fromOffset(as and 25 or 15)end
u(ar:GetPropertyChangedSignal"Image",as)
as()
return ao,aq,ap,ar end local am=function(
am, an, ao, ap)
local aq=E("TextLabel",{
TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.new(1,-20),
Position=UDim2.fromScale(0,0.5),
AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,
TextSize=11,
ThemeTag={
OBJECTS=C,
TextColor3="Colors.Text.Default",
Font="Font.Medium"
}
})
local ar=V[am]
local as=T[am].Container
local at=E("TextLabel",{
TextXAlignment=Enum.TextXAlignment.Left,
AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.new(1,-20),
Position=UDim2.new(0,12,0,15),
BackgroundTransparency=1,
TextWrapped=true,
TextSize=8,
RichText=true,
ThemeTag={
OBJECTS=ar,
TextColor3="Colors.Text.Dark",
Font="Font.Normal"
}
})
local au={
OBJECTS=ar,
BackgroundColor3="Colors.Buttons.Default"
}
local av=E("TextButton","Option",{
AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.new(1,0,0,25),
AutoButtonColor=false,
Text="",
ThemeTag=au,
Elements={
Corner=UDim.new(0,6)
},
Childs={
E("Frame","Holder",{
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
Size=ap,
Elements={
ListLayout={
SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Center,
Padding=UDim.new(0,2)
},
Padding={
PaddingBottom=UDim.new(0,5),
PaddingTop=UDim.new(0,5)
}
},
Childs={aq,at}
})
}
})
local aw=av.Holder local ax=function(
ax, ay)
if ay then
if _ then
local az=w(s.CurrentTheme,"Colors.Buttons.Default")
_.Theme.BackgroundColor3="Colors.Buttons.Default"
J(_.Button,"BackgroundColor3",az,0.2):Play()
end
_={
Button=av,
Theme=au
}
end
au.BackgroundColor3=ax
J(av,"BackgroundColor3",w(s.CurrentTheme,ax),0.2):Play()end
u(av.MouseLeave,function()ax("Colors.Buttons.Default",false)end)
u(av.MouseEnter,function()ax("Colors.Buttons.Holding",true)end)
u(at:GetPropertyChangedSignal"Text",function()
local ay=#at.Text>0
if at.Visible~=ay then
local az=ay and 0 or 0.5
at.Visible=ay
aw.Position=UDim2.fromScale(0,az)
aw.AnchorPoint=Vector2.new(0,az)
end
end)
aq.Text=an
at.Text=ao or""
av.Parent=as
return av,aq,at end local an=function(
an, ao)
if type(ao)~="table"then
error(`"Tab.Add{an}[Configs]". 'table' expected, got {typeof(ao)}`,2)
end
local ap=ao[1]or ao.Name or ao.Title
local aq=ao.Desc or ao.Description
assert(type(ap)=="string",`"Tab.Add{an}.Title". 'string' expected, got {typeof(ap)}`)
if aq~=nil and type(aq)~="string"then
error(`"Tab.Add{an}.Description". 'string', or 'nil' expected, got {typeof(aq)}`,2)
end
return ap,aq or""end local ao=function(
ao, ap)
if ap~=nil and type(ap)~="string"then
error(`"Tab.Add{ao}.Flag". 'nil', or 'string' expected, got {typeof(ap)}`)
end
return ap end local ap=function()
local ap=160
local aq={
Corner=UDim.new(0,6),
Stroke={
ThemeTag={
Color="Colors.Stroke"
}
},
Gradient={
Rotation=45,
ThemeTag={
Color="Colors.Background"
}
}
}
local ar=E("TextButton",OutBox,{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
Active=true,
Text=""
})
local as=E("Frame","Dropdown",ar,{
Size=UDim2.fromOffset(ap,100),
Position=UDim2.fromOffset(50,50),
Elements=aq,
Active=true,
ThemeTag={
BackgroundTransparency="BackgroundTransparency"
}
})
local at=E("TextButton","Search",as,{
Position=UDim2.new(1,5,0,5),
Size=UDim2.new(0,25,0,25),
AutomaticSize=Enum.AutomaticSize.X,
Active=true,
Elements=aq,
Text="",
ThemeTag={
BackgroundTransparency="BackgroundTransparency"
},
Childs={
E("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
PaddingTop=UDim.new(0,5)
}),
E("UIListLayout",{
Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Horizontal
}),
E("TextBox","SearchBox",{
Size=UDim2.fromScale(0,1),
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,
PlaceholderText="Search...",
ClearTextOnFocus=false,
Text="",
Elements={
Corner=UDim.new(0,6)
},
ThemeTag={
BackgroundColor3="Colors.Stroke",
TextColor3="Colors.Text.Default",
Font="Font.ExtraBold"
}
}),
E("ImageLabel","SearchIcon",{
Size=UDim2.fromScale(1,1),
SizeConstraint=Enum.SizeConstraint.RelativeYY,
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ThemeTag={
BackgroundColor3="Colors.Stroke",
ImageColor3="Colors.Icons",
Image="Icons.Search"
}
})
}
})
local au=E("ScrollingFrame",as,{
Size=UDim2.new(1,-6,1,-6),
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
ScrollBarThickness=3,
BackgroundTransparency=1,
BorderSizePixel=0,
CanvasSize=UDim2.new(),
ScrollingDirection=Enum.ScrollingDirection.Y,
AutomaticCanvasSize=Enum.AutomaticSize.Y,
Active=true,
ThemeTag={
OBJECTS=C,
ScrollBarImageColor3="Colors.ScrollBar"
},
Elements={
Padding={
PaddingLeft=UDim.new(0,8),
PaddingRight=UDim.new(0,8),
PaddingTop=UDim.new(0,5),
PaddingBottom=UDim.new(0,5)
},
ListLayout={
Padding=UDim.new(0,4)
}
}
})
local av=at.SearchIcon
local aw=at.SearchBox
local ax=130
local ay=J(as,"Size",UDim2.fromOffset(ap,0),0.2)
local az=J(aw,"Size",UDim2.new(0,ax-30,1,0),0.3)
local aA=J(aw,"Size",UDim2.new(0,0,1,0),0.2)
local aB={}
local aC=false
local aD=false
local aE
local aF
local aG
local aH
local aI
local aJ=0
local aK=25
local aL=(aK*12)+10
local aM=5 local aN=function(
aN)
local aO=I.AbsoluteSize.Y/ad.Scale
return math.min((aK*math.max(aN,0.5))+10,aL,aO/1.75)end local aO=function()
local aO=as.AbsolutePosition
local aP=as.AbsoluteSize
local aQ=Vector2.new(p.X,p.Y)
local aR=aQ.X>=aO.X and aQ.X<=(aO.X+aP.X)
local aS=aQ.Y>=aO.Y and aQ.Y<=(aO.Y+aP.Y)
return aR and aS end local aP=function(
aP, aQ)
local aR=aI.AbsolutePosition
local aS=aI.AbsoluteSize
local aT=I.AbsoluteSize
local aU=ad.Scale
local aV=aN(aP)
local aW=aT.X/aU
local aX=aT.Y/aU
local aY=aR.X/aU
local aZ=aR.Y/aU
local a_=aS.X/aU
local a0=aS.Y/aU
local a1=aZ+(a0/2)
local a2=a1-(aV/2)
local a3=aM
local a4=aX-aV-aM
local a5=math.clamp(a2,a3,a4)
local a6=Vector2.new(0,0)
if a5>(aX*0.7)then
a6=Vector2.new(0,1)
a5=math.min(a1+(aV/2),aX-aM)
end
local a7=math.clamp(
aY,
aM,
aW-as.Size.X.Offset-(aM*2)-(at.AbsoluteSize.X/aU)
)
return Vector2.new(a7,a5),a6 end local aQ=function(...)
local aQ,aR=aP(...)
as.AnchorPoint=aR
as.Position=UDim2.fromOffset(aQ.X,aQ.Y)end local aR=function()
if not aD then return end
aD=false
aw.Text=""
aA:Play()
aA.Completed:Wait()
aw.Visible=false end local aS=function()
if aD then return end
aD=true
aw.Visible=true
az:Play()
aw:CaptureFocus()
local aS=as.AbsoluteSize
local aT=I.AbsoluteSize
local aU=ad.Scale
local aV=as.AnchorPoint
local aW=ax*aU
local aX=as.AbsolutePosition.X
local aY=aX+aS.X+5+aW
if aY>aT.X-(aM*aU)then
local aZ=(aT.X-aS.X-aW-5-(aM*aU))/aU
aZ=math.max(aZ,aM)
J(as,"Position",UDim2.fromOffset(aZ,as.Position.Y.Offset),0.3):Play()
end end local aT=function(
aT)
if not aC then
aE=aT
ar.Parent=Y
return true
end end local aU=function()
if aC then return end
if aE then
aE()
aE=nil
end
task.spawn(aR)
aC=true
ay:Play()
ay.Completed:Wait()
ar.Parent=nil
aC=false end local aV=function()
if aw:IsFocused()then
aJ=tick()
return nil
end
if(tick()-aJ)>=0.3 and not aO()then
aU()
end end local aW=function()
for aW,aX in aB do
aW.Parent=nil
aB[aW]=nil
end end local aX=function(
aX, aY)
aX.Selected=aY
if aX.Instance then
local aZ=aX.Instance
local a_=aZ.TextLabel
local a0=aZ.Frame
local a1=aY and 0 or(aH and 0.8 or 1)
local a2=aY and 0 or 0.4
local a3=UDim2.fromOffset(4,aY and 14 or 4)
if aZ.Parent then
J(a0,"BackgroundTransparency",a1,0.35):Play()
J(a_,"TextTransparency",a2,0.35):Play()
J(a0,"Size",a3,0.35):Play()
else
a_.TextTransparency=a2
a0.BackgroundTransparency=a1
a0.Size=a3
end
end end local aY=function(
aY)
if aw.Visible==false or not aY then
local aZ=aG and#aG or 0
as.Size=UDim2.fromOffset(ap,aN(aZ))
return nil
end
if aY then
local aZ=aY.Instance
local a_=M(aw.Text)
aZ.Visible=#a_==0 or aY.SearchText:find(a_)~=nil
if aZ.Visible~=false then
SEARCH_RESULT_COUNT+=1
as.Size=UDim2.fromOffset(ap,aN(SEARCH_RESULT_COUNT))
end
end end local aZ=function(
aZ, a_, a0, a1)
local a2=true
if a_=="+"or a_=="-"then
a2=aZ.Selected==(a_=="+")
a0=a0:sub(2,-1)
end
return a2 and a1:find(a0,1,true)~=nil end local a_=function(
a_, a0)
local a1=E("TextButton",{
Size=UDim2.new(1,0,0,21),
AutoButtonColor=false,
Text="",
Elements={
Corner=UDim.new(0,4)
},
ThemeTag={
BackgroundColor3="Colors.Buttons.Default"
},
Childs={
E("Frame",{
Position=UDim2.new(0,1,0.5),
Size=UDim2.new(0,4,0,4),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Elements={
Corner=UDim.new(0.5,0)
},
ThemeTag={
BackgroundColor3="Colors.Primary"
}
}),
E("TextLabel",{
Size=UDim2.fromScale(1,1),
Position=UDim2.fromOffset(10,0),
TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,
TextTransparency=0.4,
Text=a_.DisplayName,
TextSize=9,
ThemeTag={
Font="Font.Bold",
TextColor3="Colors.Text.Default"
}
})
}
})
local a2=0
u(a1.Activated,function()
if(tick()-a2)<0 then return end
if ar.Parent and not aC then
a2=tick()+0.2
aF(a_)
end
end)
a_.SearchText=M(a_.DisplayName)
a_.Instance=a1
if a0 then
local a3=aw.Text
if#a3>0 then
local a4=string.sub(a3,1,1)
local a5=M(aw.Text)
a1.Visible=aZ(a_,a4,a5,a_.SearchText)
end
a1.Parent=au
aY(a_)
end
aX(a_,a_.Selected)end local a0=function(
a0)
aW()
aG=a0
for a1=1,#a0 do
local a2=a0[a1]
local a3=a2.Instance
if a3==nil then
a_(a2)
a3=a2.Instance
end
a3.Parent=au
aB[a3]=true
end
aQ(#a0)
J(as,"Size",UDim2.fromOffset(ap,aN(#a0)),0.3):Play()end local a1=function()
local a1=aw.Text
local a2=string.sub(a1,1,1)
local a3=M(a1)
local a4=#a3==0
local a5=0
for a6=1,#aG do
local a7=aG[a6]
local a8=a4 or aZ(a7,a2,a3,a7.SearchText)
a7.Instance.Visible=a8
if a8 then
a5+=1
end
end
SEARCH_RESULT_COUNT=a5
as.Size=UDim2.fromOffset(ap,aN(a5))end
u(ab:GetPropertyChangedSignal"Visible",aV)
u(ab:GetPropertyChangedSignal"Size",aV)
u(ar.MouseButton1Down,aV)
u(ar.Activated,aV)
u(at.Activated,aS)
u(aw:GetPropertyChangedSignal"Text",a1)
return table.freeze{
CreateOptionTemplate=a_,
SetOptionValue=aX,
CloseDropdown=aU,
OpenDropdown=aT,
SetOptions=a0,
Clear=aW,
SetOnClicked=function(...)
aF=...
end,
SetMultiSelect=function(...)
aH=...
end,
SetHolder=function(...)
aI=...
end
}end
local aq
local ar={"W","A","S","D","Tab","Slash","Backspace","Escape","Unknown"}
local as={"MouseButton1","MouseButton2","MouseButton3"}
local at=K({"number","string","nil","boolean","table"},true)local au=function(
au)
if aq==nil then
aq=K(Enum.KeyCode:GetEnumItems())
end
return typeof(au)=="EnumItem"and aq[au]end

function ai:ApplyBadge(label)
if label and label~="" then
local titleLabel=self.TITLE_LABEL
if titleLabel then
makeBadge(titleLabel.Parent,label)
end
end
end

function ah:GetNoSelfCall(av)
assert(type(av)=="string",`"Tab.GetNoSelfCall". 'string' expected, got {typeof(av)}`)
local aw=self[av]
assert(type(aw)=="function",`"Tab.GetNoSelfCall". '{aw}' is not a 'function'-{av}`)
return function(...)
return aw(self,...)
end
end

-- Badge colour lookup
local BADGE_COLORS={
Bug=Color3.fromRGB(220,60,60),
New=Color3.fromRGB(60,180,100),
Warning=Color3.fromRGB(220,170,30),
Fixed=Color3.fromRGB(60,150,220),
Beta=Color3.fromRGB(160,80,220),
Hot=Color3.fromRGB(230,90,30),
Soon=Color3.fromRGB(130,130,140)
}
local function makeBadge(parent,label)
local bc=BADGE_COLORS[label]
if not bc then return end
local holder=E("Frame",parent,{
Size=UDim2.new(0,0,0,14),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundColor3=bc,
BackgroundTransparency=0.25,
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-4,0.5,0),
ZIndex=5,
Elements={Corner=UDim.new(1,0),Padding={
PaddingLeft=UDim.new(0,5),PaddingRight=UDim.new(0,5),
PaddingTop=UDim.new(0,0),PaddingBottom=UDim.new(0,0)
}}
})
E("TextLabel",holder,{
Text=label,
TextSize=9,
BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.XY,
TextColor3=Color3.fromRGB(255,255,255),
Font=Enum.Font.BuilderSansBold,
ZIndex=6
})
return holder
end

-- Gradient text helper: apply UIGradient to a TextLabel
local function applyTextGradient(lbl,colors,rotation)
-- Remove any previously applied gradient
local existing=lbl:FindFirstChildWhichIsA("UIGradient")
if existing then existing:Destroy() end
if not colors or #colors<2 then return end
local kps={}
local step=1/(#colors-1)
for i,c in ipairs(colors)do
table.insert(kps,ColorSequenceKeypoint.new((i-1)*step,c))
end
-- UIGradient on a TextLabel requires white TextColor3 to show colour
lbl.TextColor3=Color3.fromRGB(255,255,255)
local grad=E("UIGradient",lbl,{
Color=ColorSequence.new(kps),
Rotation=rotation or 0
})
return grad
end

function ah:AddSection(av)
assert(av==nil or type(av)=="string",`"Tab.AddSection[param 1]". 'string', or 'nil' expected, got {typeof(av)}`)
av=av or""
local aw=V[self]
local ax=E("Frame","Option",T[self].Container,{
Size=UDim2.new(1,0,0,20),
BackgroundTransparency=1
})
local ay=E("TextLabel",ax,{
TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
Size=UDim2.new(1,-25,1,0),
Position=UDim2.new(0,5),
BackgroundTransparency=1,
TextSize=17,
Text=av,
ThemeTag={
OBJECTS=aw,
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})
return setmetatable({
Title=av,
DESTROY_ELEMENT=ax,
VISIBLE_ELEMENT=ax,
TITLE_LABEL=ay,
Kind="Section",
Parent=self
},ai)
end
function ah:AddToggle(av)
local aw,ax=an("Toggle",av)
local ay=ao("Toggle",av[4]or av.Flag)
local az=av[2]or av.Default or false
local aA=F(av[3]or av.Callback)
if type(az)~="boolean"then
error(`"Tab.AddToggle.Default". 'boolean' expected, got {typeof(az)}`,2)
end
if ay~=nil and type(ae[ay])=="number"then
az=ae[ay]==0
end
local aB=V[self]
local aC,aD,aE=am(self,aw,ax,UDim2.new(1,-38,0,0))
local aF=E("Frame",aC,{
Size=UDim2.new(0,35,0,18),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
Elements={
Corner=UDim.new(0.5,0)
},
ThemeTag={
OBJECTS=aB,
BackgroundColor3="Colors.Stroke"
}
})
local aG=E("Frame",aF,{
BackgroundTransparency=1,
Size=UDim2.new(0.8,0,0.8,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5)
})
local aH={
OBJECTS=aB,
BackgroundColor3="Colors.OnPrimary"
}
local aI=E("Frame",aG,{
Size=UDim2.new(0,12,0,12),
Position=UDim2.new(0,0,0.5),
AnchorPoint=Vector2.new(0,0.5),
Elements={
Corner=UDim.new(0.5,0)
},
ThemeTag=aH
})
local aJ=tick()
local aK=0.2
local aL={}local aM=function(
aM)
aL={}
for aN=1,#aM do
aM[aN]:Play()
aL[aN]=aM[aN]
end end local aN=function()
for aN=#aL,1,-1 do
local aO=aL[aN]
if aO.PlaybackState==Enum.PlaybackState.Playing then
aO:Cancel()
end
aL[aN]=nil
end end local aO=function(
aO)
if ay~=nil then ae[ay]=aO and 0 or 1 end
G(aA,aO)
local aP=UDim2.new(aO and 1 or 0,0,0.5,0)
local aQ=Vector2.new(aO and 1 or 0,0.5)
local aR=aO and"Colors.Primary"or"Colors.OnPrimary"
local aS=w(s.CurrentTheme,aR)
aH.BackgroundColor3=aR
if self.Selected and(tick()-aJ)>=aK then
aM{
J(aI,"Position",aP,0.25),
J(aI,"AnchorPoint",aQ,0.25),
J(aI,"BackgroundColor3",aS,0.25)
}
else
aN()
aI.Position=aP
aI.AnchorPoint=aQ
aI.BackgroundColor3=aS
end
aJ=tick()end
local aP=ak.Toggle.new(self,aC,aD,aE,aO,aA)
aP:SetValue(az)
local aQ=0
u(aC.Activated,function()
if(tick()-aQ)>=aK then
aQ=tick()
aP:SetValue(not aP.Value)
end
end)
return aP
end
function ah:AddButton(av)
local aw,ax=an("Button",av)
local ay=F(av[2]or av.Callback)
local az=av.Debounce or av.Cooldown
local aA=V[self]
local aB,aC,aD=am(self,aw,ax,UDim2.new(1,-20,0,0))
local aE=E("ImageLabel",aB,{
Size=UDim2.new(0,14,0,14),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
ThemeTag={
OBJECTS=aA,
Image="Icons.Button"
}
})
local aF=0
u(aB.Activated,function()
if az~=nil and(tick()-aF)<0 then return end
if az~=nil then
aF=tick()+az
end
G(ay)
end)
return setmetatable({
CALLBACKS=ay,
DESTROY_ELEMENT=aB,
VISIBLE_ELEMENT=aB,
TITLE_LABEL=aC,
DESCRIPTION_LABEL=aD,
Title=aw,
Description=ax,
Parent=self,
Kind="Button"
},ai)
end
function ah:AddTextBox(av)
local aw,ax=an("TextBox",av)
local ay=ao("TextBox",av[4]or av.Flag)
local az=av[2]or av.Default
local aA=F(av[3]or av.Callback)
local aB=av.Placeholder or av.PlaceholderText
local aC=av.ClearOnFocus or av.ClearTextOnFocus
if az~=nil and type(az)~="string"then
error(`"Tab.AddTextBox.Default". 'string', or 'nil' expected, got {typeof(az)}`,2)
end
if ay and type(ae[ay])=="string"then
az=ae[ay]
end
local aD=V[self]
local aE,aF,aG=am(self,aw,ax,UDim2.new(1,-150,0,0))
local aH=E("Frame",aE,{
Size=UDim2.new(0,150,0,18),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Stroke"
},
Elements={
Corner=UDim.new(0,4)
}
})
local aI=E("TextBox",aH,{
Size=UDim2.new(0.85,0,0.85,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
BackgroundTransparency=1,
TextScaled=true,
Active=true,
Text="",
PlaceholderText=B.TEXTBOX.PLACEHOLDER_TEXT,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})
local aJ={
OBJECTS=aD,
Image="Icons.TextBox",
ImageColor3="Colors.Icons"
}
local aK=E("ImageLabel",aH,{
Size=UDim2.new(0,12,0,12),
Position=UDim2.new(0,-5,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
ThemeTag=aJ
})
if az~=nil then
aI.Text=az
end
if aC~=nil then
aI.ClearTextOnFocus=aC
end
if aB~=nil then
aI.PlaceholderText=aB
end
local aL=ak.TextBox.new(self,aF,aG,aE,aI,aA)local aM=function(
aM)
aJ.ImageColor3=aM
J(aK,"ImageColor3",w(s.CurrentTheme,aM),0.5):Play()end
if ay~=nil then
u(aI:GetPropertyChangedSignal"Text",function()
ae[ay]=aI.Text
end)
end
u(aI.Focused,function()
aM"Colors.Primary"
end)
u(aI.FocusLost,function()
aM"Colors.Icons"
local aN=aL.TEXTBOX_TEXT_FILTER
if aN then
local aO=aN(aI.Text)
if type(aO)=="string"then
aI.Text=aO
end
end
G(aA,aI.Text)
end)
u(aE.Activated,function()
aI:CaptureFocus()
end)
return aL
end
function ah:AddKeybind(av)
  local aw,ax=an("Keybind",av)
  local ay=ao("Keybind",av[4]or av.Flag)
  local az=av[2]or av.Default or Enum.KeyCode.Unknown
  local aA=F(av[3]or av.Callback)
  if ay~=nil and type(ae[ay])=="number" then
    local ok,kc=pcall(function() return Enum.KeyCode:FromValue(ae[ay]) end)
    if ok and kc then az=kc end
  end
  local aB=V[self]
  local aC,aD,aE=am(self,aw,ax,UDim2.new(1,-130,0,0))
  local aF=E("TextButton",aC,{
    Size=UDim2.new(0,130,0,18),
    Position=UDim2.new(1,-10,0.5),
    AnchorPoint=Vector2.new(1,0.5),
    AutoButtonColor=false,
    Text=tostring(az.Name),
    TextSize=9,
    ThemeTag={
      OBJECTS=aB,
      BackgroundColor3="Colors.Stroke",
      TextColor3="Colors.Text.Default",
      Font="Font.Bold"
    },
    Elements={
      Corner=UDim.new(0,4)
    }
  })
  local aG=setmetatable({
    Value=az,
    CALLBACKS=aA,
    DESTROY_ELEMENT=aC,
    VISIBLE_ELEMENT=aC,
    TITLE_LABEL=aD,
    DESCRIPTION_LABEL=aE,
    Parent=self,
    Kind="Keybind"
  },ai)
  function aG:SetValue(aH)
    assert(typeof(aH)=="EnumItem","Keybind.SetValue expects EnumItem")
    az=aH
    self.Value=aH
    aF.Text=tostring(aH.Name)
    if ay~=nil then ae[ay]=aH.Value end
    G(aA,aH)
  end
  local aH=false
  u(aF.Activated,function()
    if aH then return end
    aH=true
    local prev=aF.Text
    aF.Text="[ press key ]"
    local conn
    conn=i.InputBegan:Connect(function(inp)
      if inp.UserInputType==Enum.UserInputType.Keyboard then
        conn:Disconnect()
        aG:SetValue(inp.KeyCode)
        aH=false
      end
    end)
  end)
  return aG
end
function ah:AddSlider(av)
local aw,ax=an("Slider",av)
local ay=ao("Slider",av[7]or av.Flag)
local az=av[2]or av.Min
local aA=av[3]or av.Max
local aB=av[4]or av.Increment
local aC=av[5]or av.Default
local aD=F(av[6]or av.Callback)
if aB~=nil and type(aB)~="number"then
error(`"Tab.AddSlider.Increment". 'number', or 'nil' expected, got {typeof(aB)}`,2)
end
if aC~=nil and type(aC)~="number"then
error(`"Tab.AddSlider.Default". 'number', or 'nil' expected, got {typeof(aC)}`,2)
end
assert(type(az)=="number",`"Tab.AddSlider.Min", 'number' expected, got {typeof(az)}`)
assert(type(aA)=="number",`"Tab.AddSlider.Max", 'number' expected, got {typeof(aA)}`)
local aE=V[self]
local aF=T[self].Container
local aG,aH,aI=am(self,aw,ax,UDim2.new(0.55,0,0,0))
if aC==nil then
aC=az
end
if aB==nil then
aB=1
end
if ay~=nil and type(ae[ay])=="number"then
aC=ae[ay]
end
local aJ=E("TextButton",aG,{
Size=UDim2.new(0.45,0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
AutoButtonColor=false,
BackgroundTransparency=1,
Text=""
})
local aK=E("Frame",aJ,{
Size=UDim2.new(1,-20,0,6),
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
OBJECTS=aE,
BackgroundColor3="Colors.Stroke"
},
Elements={
Corner=UDim.new(0.5,0)
}
})
local aL=E("Frame",aK,{
Size=UDim2.fromScale(0,1),
BorderSizePixel=0,
ThemeTag={
OBJECTS=aE,
BackgroundColor3="Colors.Primary"
},
Elements={
Corner=UDim.new(0.5,0)
}
})
local aM=E("Frame",aK,{
Size=UDim2.new(0,6,0,12),
BackgroundColor3=Color3.fromRGB(220,220,220),
Position=UDim2.fromScale(0,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=0.2,
Elements={
Corner=UDim.new(0,6)
}
})
local aN=E("TextLabel",aJ,{
Size=UDim2.new(0,50,0,14),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(0,-1,0.5,0),
BackgroundTransparency=1,
TextSize=12,
TextXAlignment=Enum.TextXAlignment.Right,
ThemeTag={
OBJECTS=aE,
TextColor3="Colors.Text.Default",
Font="Font.SliderValue"
}
})
local aO=E("UIScale",aN)
local aP=ak.Slider.new(self,aG,aH,aI,aD)
aP.Min=az
aP.Max=aA
aP.Increment=aB local aQ=function(
aQ)
return(aQ-az)/(aA-az)end local aR=function(
aR)
return(aR*(aA-az))+az end local aS=function(
aS)
return math.round(aS/aB)*aB end local aT=function(
aT, aU)
if aT==aP.Value then return end
if ay~=nil then
ae[ay]=aT
end
task.defer(G,aD,aT)
aP.Value=aT
local aV=UDim2.fromScale(aU,0.5)
local aW=UDim2.fromScale(aU,1)
aN.Text=tostring(math.floor(aT*1000)/1000)
if self.Selected then
J(aM,"Position",aV,0.3):Play()
J(aL,"Size",aW,0.3):Play()
else
aM.Position=aV
aL.Size=aW
end end local aU=function(
aU)
local aV=math.clamp(aS(aU),az,aA)
aT(aV,aQ(aV))end
aP.WHEN_VALUE_CHANGED=aU local aV=function(
aV, aW)
local aX=(p.X-aV.X)/aW.X
local aY=math.clamp(aX,0,1)
local aZ=aR(aY)
local a_=aS(aZ)
local a0=math.clamp(a_,az,aA)
aT(a0,aQ(a0))end
local aW=Random.new()
aU(aC)
u(aJ.MouseButton1Down,function()
if A~=false then return end
J(aM,"BackgroundTransparency",0,0.3):Play()
aF.ScrollingEnabled=false
A=true
local aX=aK.AbsolutePosition
local aY=aK.AbsoluteSize
while i:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do
aV(aX,aY)
task.wait()
end
A=false
J(aM,"BackgroundTransparency",0.2,0.3):Play()
aF.ScrollingEnabled=true
end)
u(aN:GetPropertyChangedSignal"Text",function()
if not self.Selected then return end
aO.Scale=0.3
J(aO,"Scale",1.2,0.1):Play()
local aX=J(aN,"Rotation",aW:NextNumber(-7.5,7.5),0.15)
aX:Play()
aX.Completed:Wait()
J(aO,"Scale",1,0.2):Play()
J(aN,"Rotation",0,0.1):Play()
end)
return aP
end
function ah:AddDiscordInvite(av)
local aw,ax=an("DiscordInvite",av)
local ay=av.Icon or av.Image or av.Logo
local az=av.Banner or av.BannerColor
local aA=av.Online or av.MembersOnline
local aB=av.Members or av.TotalMembers
local aC=av.Invite or av.Link
assert(type(aC)=="string",`"Tab.AddDiscordInvite.Invite". 'string' expected, got {typeof(aC)}`)
if az~=nil and typeof(az)~="Color3"and type(az)~="string"then
error(`"Tab.AddDiscordInvite.Banner". 'nil', 'Color3', or 'string' expected, got {typeof(az)}`,2)
end
if aA~=nil and type(aA)~="number"then
error(`"Tab.AddDiscordInvite.Online". 'number' expected, got {typeof(aA)}`,2)
end
if aB~=nil and type(aB)~="number"then
error(`"Tab.AddDiscordInvite.Members". 'nil', or 'number' expected, got {typeof(aB)}`,2)
end
if I.ZIndexBehavior~=Enum.ZIndexBehavior.Sibling then
I.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
end
local aD=V[self]
local aE=T[self].Container
local aF=E("Frame","Option",aE,{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,148)
})
local aG=E("CanvasGroup",aF,{
Size=UDim2.new(0,178,1,-15),
Position=UDim2.new(0,5,1,0),
AnchorPoint=Vector2.new(0,1),
ClipsDescendants=true,
Elements={
Corner=UDim.new(0,9),
Stroke={
ThemeTag={
Color="Colors.Border.Default"
}
}
},
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Buttons.Default"
}
})
local aH=E("ImageLabel",aG,{
BackgroundColor3=Color3.new(1,1,1),
Size=UDim2.fromScale(1,0.28),
BackgroundTransparency=1
})
local aI=E("TextLabel",aF,{
Position=UDim2.fromOffset(5,0),
Size=UDim2.new(1,0,0,15),
TextColor3=Color3.fromRGB(40,150,255),
TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,
TextSize=9,
Text=aC,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Link",
Font="Font.Medium"
}
})
local aJ=E("ImageLabel",aG,{
Size=UDim2.fromOffset(33,33),
Position=UDim2.new(0,10,0.28,0),
AnchorPoint=Vector2.new(0,0.5),
Image=ay,
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Buttons.Default"
},
Elements={
Corner=UDim.new(0,8),
Stroke={
Thickness=2.2,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
ThemeTag={
OBJECTS=aD,
Color="Colors.Buttons.Default"
}
}
}
})
local aK=E("TextLabel",aG,{
Size=UDim2.new(1,-10,0,10),
Position=UDim2.new(0,10,0.44,0),
TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,
TextSize=11,
Text=aw,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})
local aL
if aA or aB then
aL=E("Frame",aG,{
Size=UDim2.new(1,-10,0,9),
Position=UDim2.new(0,0,0.52,0),
BackgroundTransparency=1,
Elements={
Padding={
PaddingLeft=UDim.new(0,7),
PaddingRight=UDim.new(0,10)
},
ListLayout={
HorizontalAlignment=Enum.HorizontalAlignment.Left,
VerticalAlignment=Enum.VerticalAlignment.Center,
FillDirection=Enum.FillDirection.Horizontal,
Padding=UDim.new(0,4),
}
}
})local aM=function(
aM, aN)
return E("Frame",aL,{
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,
Childs={
E("Frame",{
Size=UDim2.fromOffset(3,3),
Position=UDim2.new(0,5,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=aM,
Elements={
Corner=UDim.new(1,0)
}
}),
E("TextLabel",{
Size=UDim2.new(0,0,1,0),
Position=UDim2.new(0,12,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,
TextSize=7,
Text=aN,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Darker",
Font="Font.Normal"
}
})
}
})end
if aA~=nil then
aM(Color3.fromRGB(67,181,129),N(aA).." Online")
end
if aB~=nil then
aM(Color3.fromRGB(86,101,105),N(aB).." Members")
end
end
local aM=E("TextLabel",aG,{
Size=UDim2.new(1,-50,0,8),
Position=UDim2.new(0,10,aL and 0.6 or 0.56,0),
TextXAlignment=Enum.TextXAlignment.Left,
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
TextSize=8,
Text=ax or"",
TextWrapped=true,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Darker",
Font="Font.Medium"
}
})
local aN=E("Frame",aG,{
Size=UDim2.new(1,0,0.28,0),
Position=UDim2.fromScale(0,1),
AnchorPoint=Vector2.new(0,1),
BorderSizePixel=0,
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Buttons.Default"
}
})
if#aM.Text>0 then
aN.Size=UDim2.new(1,0,0.42,0)
E("UIGradient",aN,{
Rotation=-90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.00,0.00),
NumberSequenceKeypoint.new(0.60,0.00),
NumberSequenceKeypoint.new(1.00,1.00)
}
})
end
local aO=E("TextButton",aN,{
Position=UDim2.new(0.5,0,1,-9),
Size=UDim2.new(1,-18,0,18),
AnchorPoint=Vector2.new(0.5,1),
Text="Go to Server",
Elements={
Corner=UDim.new(0.5,0)
},
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.JoinButton",
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})
local aP=0
u(aO.Activated,function()
if(tick()-aP)<0 then return end
aP=tick()+5
local aQ=aO.Text
aO.Text="Copied to Clipboard!"
setclipboard(aC)
task.wait(4)
aO.Text=aQ
end)
if type(az)=="string"then
aH.ScaleType=Enum.ScaleType.Crop
aH.Image=az
elseif typeof(az)=="Color3"then
aH.BackgroundTransparency=0
E("UIGradient",aH,{
Rotation=-15,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,az),
ColorSequenceKeypoint.new(1,az:Lerp(Color3.new(1,1,1),0.2))
}
})
end
return setmetatable({
DESTROY_ELEMENT=aF,
VISIBLE_ELEMENT=aF,
Title=aw,
Description=ax,
DESCRIPTION_LABEL=aM,
TITLE_LABEL=aK,
Kind="DiscordInvite",
Parent=self
},ai)
end
function ah:AddLabel(av)
  assert(type(av)=="string" or type(av)=="table","AddLabel expects string or table")
  local text = type(av)=="string" and av or (av[1] or av.Text or av.Name or "")
  local color = (type(av)=="table") and av.Color or nil
  local aB=V[self]
  local holder=E("Frame","Option",T[self].Container,{
    Size=UDim2.new(1,0,0,20),
    BackgroundTransparency=1
  })
  local lbl=E("TextLabel",holder,{
    TextXAlignment=Enum.TextXAlignment.Left,
    Size=UDim2.new(1,-10,1,0),
    Position=UDim2.fromOffset(10,0),
    BackgroundTransparency=1,
    TextSize=10,
    Text=text,
    TextColor3=color or Color3.fromRGB(255,255,255),
    ThemeTag=color==nil and {OBJECTS=aB,TextColor3="Colors.Text.Dark",Font="Font.Medium"} or {OBJECTS=aB,Font="Font.Medium"}
  })
  local obj=setmetatable({
    DESTROY_ELEMENT=holder,
    VISIBLE_ELEMENT=holder,
    TITLE_LABEL=lbl,
    Title=text,
    Kind="Label",
    Parent=self
  },ai)
  function obj:SetText(t)
    self.Title=t
    lbl.Text=t
    return self
  end
  function obj:SetColor(c)
    lbl.TextColor3=c
    return self
  end
  return obj
end

function ah:AddGradientLabel(av)
local text,colors,rotation
if type(av)=="string" then
text=av
colors={Color3.fromRGB(120,80,255),Color3.fromRGB(80,200,255)}
rotation=0
else
text=av[1]or av.Text or av.Name or ""
colors=av[2]or av.Colors or {Color3.fromRGB(120,80,255),Color3.fromRGB(80,200,255)}
rotation=av.Rotation or 0
end
local aB=V[self]
local holder=E("Frame","Option",T[self].Container,{
Size=UDim2.new(1,0,0,20),
BackgroundTransparency=1
})
local lbl=E("TextLabel",holder,{
TextXAlignment=Enum.TextXAlignment.Left,
Size=UDim2.new(1,-10,1,0),
Position=UDim2.fromOffset(10,0),
BackgroundTransparency=1,
TextSize=13,
Text=text,
TextColor3=Color3.fromRGB(255,255,255),
ThemeTag={OBJECTS=aB,Font="Font.Medium"}
})
applyTextGradient(lbl,colors,rotation)
local obj=setmetatable({
DESTROY_ELEMENT=holder,
VISIBLE_ELEMENT=holder,
TITLE_LABEL=lbl,
Title=text,
Kind="GradientLabel",
Parent=self
},ai)
function obj:SetText(t) self.Title=t lbl.Text=t return self end
function obj:SetGradient(c,r) applyTextGradient(lbl,c,r) return self end
return obj
end

function ah:AddParagraph(av,aw)
assert(type(av)=="string",`"Tab.AddParagraph[param 1]". 'string' expected, got {typeof(av)}`)
if aw~=nil and type(aw)~="string"then
error(`"Tab.AddParagraph[param 2]". 'string', or 'nil' expected, got {typeof(aw)}`,2)
end
local ax=V[self]
local ay,az,aA=am(self,av,aw,UDim2.new(1,0,0,0))
return setmetatable({
DESTROY_ELEMENT=ay,
VISIBLE_ELEMENT=ay,
TITLE_LABEL=az,
DESCRIPTION_LABEL=aA,
Title=av,
Description=aw,
Parent=self,
Kind="Paragraph"
},ai)
end
function ah:AddColorPicker(av)
  local aw,ax=an("ColorPicker",av)
  local ay=ao("ColorPicker",av[4]or av.Flag)
  local az=av[2]or av.Default or Color3.fromRGB(255,0,0)
  local aA=F(av[3]or av.Callback)
  if ay~=nil and type(ae[ay])=="table" then
    local t=ae[ay]
    if type(t.R)=="number" and type(t.G)=="number" and type(t.B)=="number" then
      az=Color3.fromRGB(t.R,t.G,t.B)
    end
  end
  local aB=V[self]
  local aC,aD,aE=am(self,aw,ax,UDim2.new(1,-140,0,0))
  local aF=E("Frame",aC,{
    Size=UDim2.new(0,140,0,18),
    Position=UDim2.new(1,-10,0.5),
    AnchorPoint=Vector2.new(1,0.5),
    ThemeTag={OBJECTS=aB,BackgroundColor3="Colors.Stroke"},
    Elements={Corner=UDim.new(0,4)},
    Childs={
      E("Frame","Preview",{
        Size=UDim2.new(0,16,0,12),
        Position=UDim2.new(0,4,0.5),
        AnchorPoint=Vector2.new(0,0.5),
        BackgroundColor3=az,
        Elements={Corner=UDim.new(0,3)}
      }),
      E("TextLabel","HexLabel",{
        Size=UDim2.new(1,-26,1,0),
        Position=UDim2.fromOffset(24,0),
        BackgroundTransparency=1,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextSize=9,
        Text=string.format("#%02X%02X%02X",az.R*255,az.G*255,az.B*255),
        ThemeTag={OBJECTS=aB,TextColor3="Colors.Text.Default",Font="Font.Bold"}
      })
    }
  })
  local aG=setmetatable({
    Value=az,
    CALLBACKS=aA,
    DESTROY_ELEMENT=aC,
    VISIBLE_ELEMENT=aC,
    TITLE_LABEL=aD,
    DESCRIPTION_LABEL=aE,
    Parent=self,
    Kind="ColorPicker"
  },ai)
  function aG:SetValue(aH)
    assert(typeof(aH)=="Color3","ColorPicker.SetValue expects Color3")
    self.Value=aH
    aF.Preview.BackgroundColor3=aH
    local r,g,b=math.floor(aH.R*255),math.floor(aH.G*255),math.floor(aH.B*255)
    aF.HexLabel.Text=string.format("#%02X%02X%02X",r,g,b)
    if ay~=nil then ae[ay]={R=r,G=g,B=b} end
    G(aA,aH)
  end
  local aH=false
  u(aF.InputBegan,function(inp)
    if inp.UserInputType~=Enum.UserInputType.MouseButton1 then return end
    if aH then return end
    aH=true
    local picker=E("Frame",I,{
      Size=UDim2.fromOffset(160,110),
      Position=UDim2.fromOffset(aF.AbsolutePosition.X,aF.AbsolutePosition.Y+22),
      Active=true,
      ThemeTag={BackgroundTransparency="BackgroundTransparency"},
      Elements={
        Corner=UDim.new(0,8),
        Gradient={Rotation=45,ThemeTag={Color="Colors.Background"}},
        Stroke={ThemeTag={Color="Colors.Stroke"}}
      }
    })
    local function makeChannel(label,yPos,defVal,onChange)
      local fr=E("Frame",picker,{
        Size=UDim2.new(1,-16,0,22),
        Position=UDim2.fromOffset(8,yPos),
        BackgroundTransparency=1
      })
      E("TextLabel",fr,{
        Size=UDim2.fromOffset(10,22),
        BackgroundTransparency=1,
        Text=label,TextSize=9,
        ThemeTag={TextColor3="Colors.Text.Darker",Font="Font.Bold"}
      })
      local bar=E("Frame",fr,{
        Size=UDim2.new(1,-54,0,6),
        Position=UDim2.fromOffset(14,8),
        ThemeTag={BackgroundColor3="Colors.Stroke"},
        Elements={Corner=UDim.new(0.5,0)}
      })
      local fill=E("Frame",bar,{
        Size=UDim2.fromScale(defVal/255,1),
        ThemeTag={BackgroundColor3="Colors.Primary"},
        Elements={Corner=UDim.new(0.5,0)}
      })
      local num=E("TextBox",fr,{
        Size=UDim2.fromOffset(36,18),
        Position=UDim2.new(1,-36,0.5),
        AnchorPoint=Vector2.new(0,0.5),
        BackgroundTransparency=0,
        Text=tostring(defVal),TextSize=9,
        ThemeTag={BackgroundColor3="Colors.Stroke",TextColor3="Colors.Text.Default",Font="Font.Bold"},
        Elements={Corner=UDim.new(0,3)}
      })
      u(bar.InputBegan,function(inp2)
        if inp2.UserInputType~=Enum.UserInputType.MouseButton1 then return end
        while i:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
          local x=math.clamp((p.X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)
          local v=math.floor(x*255)
          fill.Size=UDim2.fromScale(x,1)
          num.Text=tostring(v)
          onChange(v)
          task.wait()
        end
      end)
      u(num.FocusLost,function()
        local v=math.clamp(tonumber(num.Text)or 0,0,255)
        num.Text=tostring(v)
        fill.Size=UDim2.fromScale(v/255,1)
        onChange(v)
      end)
      return fill,num
    end
    local r,g,b=math.floor(az.R*255),math.floor(az.G*255),math.floor(az.B*255)
    local function update() aG:SetValue(Color3.fromRGB(r,g,b)) end
    makeChannel("R",8, r,function(v) r=v update() end)
    makeChannel("G",36,g,function(v) g=v update() end)
    makeChannel("B",64,b,function(v) b=v update() end)
    local closeBtn=E("TextButton",picker,{
      Size=UDim2.new(1,-16,0,18),
      Position=UDim2.fromOffset(8,88),
      AutoButtonColor=false,
      Text="Done",TextSize=9,
      ThemeTag={BackgroundColor3="Colors.Primary",TextColor3="Colors.Text.Default",Font="Font.Bold"},
      Elements={Corner=UDim.new(0,4)}
    })
    u(closeBtn.Activated,function()
      picker:Destroy()
      aH=false
    end)
  end)
  return aG
end
function ah:AddDropdown(av)
local aw,ax=an("Dropdown",av)
local ay=ao("Dropdown",av[5]or av.Flag)
local az=av[2]or av.Options
local aA=av[3]or av.Default
local aB=F(av[4]or av.Callback)
local aC=av.MultiSelect
if aA~=nil and type(aA)~="table"and type(aA)~="string"then
error(`"Tab.AddDropdown.Default". 'string', 'table', or 'nil' expected, got {typeof(aA)}`,2)
end
if az~=nil and type(az)~="table"then
error(`"Tab.AddDropdown.Options". 'table', or 'nil' expected, got {typeof(az)}`,2)
end
if aC~=nil and type(aC)~="boolean"then
error(`"Tab.AddDropdown.MultiSelect". 'boolean', or 'nil' expected, got {typeof(aC)}`,2)
end
if ay and type(ae[ay])==(aC and"table"or"string")then
aA=ae[ay]
end
local aD=V[self]
local aE,aF,aG=am(self,aw,ax,UDim2.new(1,-150,0,0))
local aH=E("Frame",aE,{
Size=UDim2.new(0,150,0,18),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
Elements={
Corner=UDim.new(0,4)
},
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Stroke"
}
})
local aI=E("TextLabel",aH,{
Size=UDim2.new(0.85,0,0.85,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
BackgroundTransparency=1,
TextScaled=true,
Text="...",
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})
local aJ={
OBJECTS=aD,
Image="Icons.Dropdown.Open",
ImageColor3="Colors.Icons"
}
local aK=E("ImageLabel",aH,{
Size=UDim2.new(0,15,0,15),
Position=UDim2.new(0,-5,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
ThemeTag=aJ
})
local aL=ak.Dropdown.new(self,aE,aF,aG,aB)
local aM
local aN=false
local aO=false
local aP={}
local aQ={}
local aR={}
local aS={}
aL.DROPDOWN_OPTIONS=aR
aL.Opened=aO local aT=function(
aT, aU)
aJ.ImageColor3=aT
aJ.Image=aU
J(aK,"ImageColor3",w(s.CurrentTheme,aT),0.35):Play()
aK.Image=w(s.CurrentTheme,aU)end local aU=function(
aU)
aO=aU
aL.Opened=aU
local aV=aU and"Colors.Primary"or"Colors.Icons"
local aW=aU and"Icons.Dropdown.Close"or"Icons.Dropdown.Open"
aT(aV,aW)end local aV=function()
aU(false)end local aW=function()
local aW={}
for aX,aY in aQ do
if not aY then continue end
aW[#aW+1]=aX
end
return aW end local aX=function(
aX)
local aY=type(aX)=="table"and table.concat(aX,", ")or(aX or"")
if#aY>=100 then
aY=aY:sub(1,97).."..."
end
aI.Text=#aY~=0 and aY or"..."end local aY=function()
aN=false
local aY=aC and aW()or aM and aM.Name
G(aB,aC and aQ or aY)
aX(aY)
if ay~=nil then
ae[ay]=aY
end end local aZ=function()
if not aN then
aN=true
task.delay(0.1,aY)
end end local a_=function(
a_)
if aC then
local a0=not a_.Selected
X.SetOptionValue(a_,a0)
aQ[a_.Name]=a0
else
if aM==a_ then
return nil
elseif aM~=nil then
X.SetOptionValue(aM,false)
end
aM=a_
X.SetOptionValue(a_,true)
end
aZ()end local a0=function(
a0)
a0=tostring(a0)
if aS[a0]then return end
local a1={
Name=a0,
DisplayName=a0,
Selected=false
}
if aC and aQ[a0]==nil then
aQ[a0]=false
end
aS[a0]=a1
aR[#aR+1]=a1
return a1 end local a1=function(
a1)
if aO==a1 then return end
if not X then
X=ap()
end
if a1 then
if not X.OpenDropdown(aV)then return end
X.SetHolder(aH)
X.SetMultiSelect(aC)
X.SetOnClicked(a_)
X.SetOptions(aR)
else
X.CloseDropdown()
end
aU(a1)end local a2=function(
a2, a3)
if a3 and type(a2)=="boolean"then
return a2==true and aR[a3]
end
return if type(a2)=="number"then aR[a2]else aS[tostring(a2)]end local a3=function(
a3)
a3.Selected=true
if aC then
aQ[a3.Name]=true
else
aM=a3
end end local a4=function(...)
local a4=a2(...)
if a4 then
a3(a4)
elseif aC and type(...)=="string"then
aP[select(1,...)]=true
end end local a5=function()
if not aA then return end
for a5=1,(aC and#aA or 1)do
a4(aA[a5],a5)
end end local a6=function(
a6)
local a7=table.find(aR,a6)
if a7 then
table.remove(aR,a7)
end
if a6.Instance then
a6.Instance:Destroy()
end
aS[a6.Name]=nil end local a7=function(
a7)
if aC then
local a8=a7.Name
return(aQ[a8]or aP[a8])==true
else
return aM and aM.Name==a7.Name
end end
aL.ADD_DROPDOWN_OPTION=function(a8)
if type(a8)=="table"then
for a9=1,#a8 do
aL:Add(a8[a9])
end
return nil
end
local a9=a0(a8)
if a9 then
if aL.Opened then
X.CreateOptionTemplate(a9,true)
end
if a7(a9)then
a3(a9)
if a9.Instance then
X.SetOptionValue(a9,a9.Selected)
end
end
aZ()
end
end
aL.REMOVE_DROPDOWN_OPTION=function(a8)
local a9=aS[tostring(a8)]
if a9 then
a6(a9)
end
end
aL.CLEAR_DROPDOWN=function()
for a8=#aR,1,-1 do
local a9=aR[a8]
if a9.Instance then
a9.Instance:Destroy()
end
aS[a9.Name]=nil
aR[a8]=nil
end
if aL.Opened then
X.Clear()
end
end
do
if az then
for a8=1,#az do
a0(az[a8])
end
end
if type(aA)=="table"then
a5()
elseif type(aA)=="string"or type(aA)=="number"then
local a8=a2(aA)
if a8 then
a3(a8)
end
end
if aC then
local a8=aW()
task.defer(G,aB,aQ)
aX(a8)
else
local a8=aM
local a9=a8 and a8.Name or""
task.defer(G,aB,a9)
aX(a9)
end
end
u(aE.Activated,function()
a1(not aO)
end)
return aL
end
function ah:Destroy()
assert(type(self)=="table"and self.IS_A_TAB,`"Tab.Destroy". {tostring(self)} is not a tab`)
if self.IS_DESTROYED then return end
local av=table.find(S,self)
assert(av,`"Tab.Destroy". failed to destroy '{self.Title}'`)
table.remove(S,av)
for aw,ax in T[self]do
ax:Destroy()
end
V[self]:destroy()
T[self]=nil
V[self]=nil
setmetatable(self,nil)
end
function ah:SetVisible(av)
assert(type(av)=="boolean",`"Tab.SetVisible[param 1]". 'boolean' extected, got {typeof(av)}`)
for aw,ax in T[self]do
ax.Visible=av
end
end
function ah:Select()
if ac==self then
return nil
end
if ac then
U[ac].Unselect()
end
ac=self
U[ac].Select()
end
function ai:SetTitle(av)
assert(type(av)=="string",`"Option.SetTitle". 'string' expected, got {typeof(av)}`)
assert(self.TITLE_LABEL,`"Option.SetTitle". cannot change this option name {self.KIND}:{self.Title}`)
self.TITLE_LABEL.Text=av
self.Title=av
return self
end
function ai:SetDescription(av)
assert(av==nil or type(av)=="string",`"Option.SetDescription". 'string', or 'nil' expected, got {typeof(av)}`)
assert(self.DESCRIPTION_LABEL,`"Option.SetDescription". cannot change this option description {self.KIND}:{self.Title}`)
self.DESCRIPTION_LABEL.Text=av
self.Description=av
return self
end
function ai:SetVisible(av)
assert(typeof(self.VISIBLE_ELEMENT)=="Instance",`"Option.SetVisible". cannot change this option visibility {self.KIND}:{self.Title}`)
assert(type(av)=="boolean",`"Option.SetVisible". 'boolean' expected, got {typeof(av)}`)
self.VISIBLE_ELEMENT.Visible=av
end
function ai:Destroy()
assert(typeof(self.DESTROY_ELEMENT)=="Instance",`"Option.Destroy". cannot destroy this option {self.KIND}:{self.Title}`)
self.DESTROY_ELEMENT:Destroy()
setmetatable(self,nil)
self.Destroyed=true
end
function ai:AddCallback(av)
assert(self.CALLBACKS,"\"Option.AddCallback\". cannot add callback to this option.")
assert(type(av)=="function",`"Option.AddCallback[param 1]". 'function' expected, got {typeof(av)}`)
table.insert(self.CALLBACKS,av)
return self
end
ai.NewCallback=ai.AddCallback
ai.SetContent=ai.SetDescription
ai.SetDesc=ai.SetDescription
function aj:CreateMobileMinimizer(av)
local aw=E("ImageButton",I,{
Size=UDim2.fromOffset(35,35),
Position=UDim2.fromScale(0.17,0.28),
AnchorPoint=Vector2.new(0.5,0.5),
AutoButtonColor=false,
ThemeTag={
BackgroundColor3="Colors.Buttons.Default"
}
})
u(aw.Activated,function()
ag:Minimize()
end)
av.Elements={}
if av.Corner then
av.Elements.Corner=av.Corner
av.Corner=nil
end
if av.Stroke then
av.Elements.Stroke=av.Stroke
av.Stroke=nil
end
D.Draggable(aw,ad,0.5)
D.SetProperties(aw,av)
return aw
end
function aj:SetKeyCode(av)
assert(au(av),`"Minimizer.SetKeyCode[param 1]". 'KeyCode' expected, got {typeof(av)}`)
self.KeyCode=av
end
function ag:SelectTab(av)
local aw=type(av)=="number"and S[av]
if type(av)=="table"and av.IS_A_TAB then
aw=av
end
if aw then
aw:Select()
elseif not aw then
assert(type(av)=="number",`"Window.SelectTab" number or tab expected, got {typeof(av)}`)
assert(av>0,`"Window.SelectTab" the number must be greater than 0, value: {av}`)
assert(av==math.floor(av),`"Winow.SelectTab" floor number expected, got {av}`)
self.SelectedTab=av
end
end
function ag:Minimize()
ab.Visible=not ab.Visible
end
function ag:MakeTab(av)
local aw=av[1]or av.Name or av.Title
local ax=av[2]or av.Icon or av.Image
assert(type(aw)=="string",`"Tab.Title" 'string' expected, got {typeof(aw)}`)
assert(ax==nil or type(ax)=="string",`"Tab.Icon" 'string' expected, got {typeof(ax)}`)
local ay=setmetatable({
Selected=self.SelectedTab==#S+1,
Icon=s:GetIconByName(ax),
Title=aw,
Parent=self,
IS_A_TAB=true
},ah)
local az=self:GetElements()
local aA=az.TabsContainer
local aB=az.ContainerHolder
local aC,aD,aE=al(self,ay,aA)
local aF=J(aD,"Size",UDim2.new(1,0,1,0),0.3)
local aG=UDim2.new(1,0,1,150)
local aH=0.45
local aI={
J(aE,"BackgroundTransparency",0,aH),
J(aE,"Size",UDim2.fromOffset(4,13),aH)
}
local aJ={
J(aE,"BackgroundTransparency",1,aH),
J(aE,"Size",UDim2.fromOffset(4,4),aH)
}
local aK=C:new()
V[ay]=aK local aL=function(
aL)
for aM=1,#aL do
aL[aM]:Play()
end end local aM=function()
aL(aI)
ay.Selected=true
aK:changeRendering(true)
aK:update()
aD.Parent=aB
aD.Size=aG
aF:Play()end local aN=function()
aL(aJ)
ay.Selected=false
aD.Parent=nil
aK:changeRendering(false)end
U[ay]=table.freeze{
Unselect=aN,
Select=aM
}
T[ay]=table.freeze{
SelectTabButton=aC,
Container=aD
}
table.insert(S,ay)
u(aC.Activated,function()
ay:Select()
end)
if ay.Selected then
ay:Select()
end
return ay
end
function ag:StartWindow(av)
self.MainFrame=av.MainFrame
self.Components=av.MainFrame
local aw=av.MinimizeButton
local ax=av.MainFrame
local ay=av.Resizers
local az=av.TopBar
local aA=av.SubTitle
local aB=av.Title
Y=av.Dropdowns
ab=av.MainFrame
ad=av.UIScale
ae=av.Flags
local aC=ax.Size
local aD=0
function ag:MinimizeButton()
if(tick()-aD)<0 then
return false
end
if self.Minimized then
aw.Image="rbxassetid://10734896206"
J(ax,"Size",aC,0.25):Play()
else
aC=ax.Size
aw.Image="rbxassetid://10734924532"
J(ax,"Size",UDim2.fromOffset(ax.Size.X.Offset,az.Size.Y.Offset),0.25):Play()
end
for aE,aF in ay do
aF.Visible=self.Minimized
end
self.Minimized=not self.Minimized
aD=tick()+0.5
return true
end
function ag:GetTitle()
return aB.Text
end
function ag:GetSubTitle()
return aA.Text
end
function ag:SetTitle(aE)
assert(type(aE)=="string",`"Window.SetTitle". 'string' expected, got {typeof(aE)}`)
assert(#aE>0,"\"Window.SetTitle\". the new 'Title' is too short.")
aB.Text=aE
end
function ag:SetSubTitle(aE)
assert(type(aE)=="string",`"Window.SetSubTitle". 'string' expected, got {typeof(aE)}`)
assert(#aE>0,"\"Window.SetSubTitle\". the new 'SubTitle' is too short.")
aA.Text=aE
end
W=E("Frame",I,{
Size=UDim2.new(0,280,1,0),
Position=UDim2.fromScale(1,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
Elements={
Padding={
PaddingBottom=UDim.new(0,20)
},
ListLayout={
HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Bottom,
SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,20)
}
}
})
aa=E("TextButton","OutBox",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0.3,
AutoButtonColor=false,
Text="",
ThemeTag={
BackgroundColor3="Colors.Buttons.Default"
},
Childs={
ax:FindFirstChildOfClass"UICorner":Clone(),
E("Frame","Template",{
Size=UDim2.new(0.35,60,0.20,80),
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
Elements={
Corner=UDim.new(0,6),
Gradient={
Rotation=45,
ThemeTag={
Color="Colors.Background"
}
}
},
Childs={
E("TextLabel","Title",{
Size=UDim2.new(1,-20,0,20),
TextTruncate=Enum.TextTruncate.AtEnd,
TextSize=15,
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=1,
ThemeTag={
Font="Font.ExtraBold",
TextColor3="Colors.Text.Default"
}
}),
E("TextLabel","Description",{
Position=UDim2.new(0.5,0,0,46),
Size=UDim2.new(1,-20,0,0),
AnchorPoint=Vector2.new(0.5,0),
TextWrapped=true,
TextSize=11,
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
ThemeTag={
TextColor3="Colors.Text.Darker",
Font="Font.Medium"
}
}),
E("Frame","Options",{
Size=UDim2.new(1,-20,0.15,18),
Position=UDim2.new(0.5,0,1,-10),
AnchorPoint=Vector2.new(0.5,1),
BackgroundTransparency=1,
Elements={
Padding={
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,30),
PaddingTop=UDim.new(0,30)
},
ListLayout={
HorizontalAlignment=Enum.HorizontalAlignment.Right,
VerticalAlignment=Enum.VerticalAlignment.Center,
FillDirection=Enum.FillDirection.Horizontal
}
}
})
}
})
}
})
aa.Template:SetAttribute("OriginalSize",aa.Template.Size)
u(aa.Activated,function()
if Z~=nil and not Z.Closing and not Z.Closed then
Z:Close()
end
end)
ag.StartWindow=nil
end
function ag:DeleteFlags()
return ae()
end
function ag:SetFlag(av,aw)
assert(type(av)=="string",`"Window.SetFlag[param 1]". 'string' expected, got {typeof(av)}`)
if at[typeof(aw)]~=true then
local ax={}
for ay,az in at do
table.insert(ax,ay)
end
return error(`"Window.SetFlag[param 2]". '{table.concat(ax,"', '")}' expected, got {typeof(aw)}`,2)
end
ae[av]=aw
end
function ag:GetFlag(av)
return ae[av]
end
function ag:ReadFile(av)
assert(type(av)=="string",`"Window.ReadFile[param 1]". 'string' expected, got {typeof(av)}`)
av=`{self.ScriptFolder}/{av}`
if f~=nil and(isfile==nil or not isfile(av))then
return f(av)
end
end
function ag:WriteFile(av,aw)
assert(type(av)=="string",`"Window.WriteFile[param 1]". 'string' expected, got {typeof(av)}`)
av=`{self.ScriptFolder}/{av}`
if aw~=nil and type(aw)~="string"then
error(`"Window.WriteFile[param 2]". 'string', or 'nil' expected, got {typeof(aw)}`,2)
end
if aw==nil then
if c~=nil then
c(`{self.ScriptFolder}/{av}`)
return true
end
else
if e~=nil then
z(`{self.ScriptFolder}/{av}`)
return true
end
end
return false
end

-- Internal registry for flagged elements {flag -> element}
local _flagRegistry={}
local function _registerFlag(flag,elem)
_flagRegistry[flag]=elem
end
local function _serializeValue(v)
local t=typeof(v)
if t=="boolean" then return v and"true"or"false"
elseif t=="number" then return tostring(v)
elseif t=="string" then return'"'..v:gsub('"','\\"')..'"'
elseif t=="Color3" then return string.format("[%d,%d,%d]",v.R*255,v.G*255,v.B*255)
elseif t=="EnumItem" then return'"'..tostring(v.Name)..'"'
else return'"'..tostring(v)..'"'
end
end
local function _buildJson(data)
local parts={}
for k,v in data do
table.insert(parts,'"'..k..'"'..": "..v)
end
return"{"..table.concat(parts,", ").."}"
end
local function _parseJson(str)
local result={}
for k,v in str:gmatch('"([^"]+)"%s*:%s*([^,\n}]+)') do
v=v:match("^%s*(.-)%s*$")
if v=="true" then result[k]=true
elseif v=="false" then result[k]=false
elseif tonumber(v) then result[k]=tonumber(v)
elseif v:match("^%[(.+)%]$") then
local inner=v:match("^%[(.+)%]$")
local r,g,b=inner:match("(%d+),(%d+),(%d+)")
if r then result[k]=Color3.fromRGB(tonumber(r),tonumber(g),tonumber(b)) end
else result[k]=v:match('^"?(.-)"?$') end
end
return result
end
function ag:SaveConfig(name)
name=name or"Default"
local folder=self.ScriptFolder and(self.ScriptFolder.."/configs")or"vonlib/configs"
local path=folder.."/"..name..".json"
local data={}
for flag,elem in _flagRegistry do
local val=nil
if elem.Value~=nil then val=elem.Value
elseif elem.GetValue then pcall(function()val=elem:GetValue()end)
end
if val~=nil then data[flag]=_serializeValue(val) end
end
local ok=pcall(z,path,_buildJson(data))
return ok
end
function ag:LoadConfig(name)
name=name or"Default"
local folder=self.ScriptFolder and(self.ScriptFolder.."/configs")or"vonlib/configs"
local path=folder.."/"..name..".json"
if f==nil then return false end
local ok,raw=pcall(f,path)
if not ok or type(raw)~="string" then return false end
local data=_parseJson(raw)
for flag,val in data do
local elem=_flagRegistry[flag]
if elem then
pcall(function()
if elem.SetValue then elem:SetValue(val)
elseif elem.Set then elem:Set(val)
end
end)
end
end
return true
end
function ag:ListConfigs()
local folder=self.ScriptFolder and(self.ScriptFolder.."/configs")or"vonlib/configs"
local result={}
local ok,files=pcall(function()
if listfiles then return listfiles(folder) end
return{}
end)
if ok and files then
for _,fp in files do
local name=fp:match("([^/\\]+)%.json$")
if name then table.insert(result,name) end
end
end
return result
end
function ag:DeleteConfig(name)
name=name or"Default"
local folder=self.ScriptFolder and(self.ScriptFolder.."/configs")or"vonlib/configs"
local path=folder.."/"..name..".json"
if c then pcall(c,path) end
return true
end
function ag:ResetConfig(name)
for flag,elem in _flagRegistry do
pcall(function()
if elem.Default~=nil then
if elem.SetValue then elem:SetValue(elem.Default)
elseif elem.Set then elem:Set(elem.Default)
end
end
end)
end
if name then self:DeleteConfig(name) end
end

function ag:NewMinimizer(av)
local aw=type(av)=="table"and(av[1]or av.KeyCode)or av
if not au(aw)then
error(`"Window.NewMinimizer.KeyCode". 'KeyCode' expected, got {typeof(aw)}`,2)
end
local ax=setmetatable({
KeyCode=aw
},aj)
u(i.InputBegan,function(ay)
if ay.KeyCode==ax.KeyCode then
ag:Minimize()
end
end)
return ax
end

function ag:SetBackgroundVideo(url,overlay)
if not url or url=="" then return end
overlay=overlay or 0.4
local mainFrame=self.MainFrame
if not mainFrame then return end
local function applyVideo(assetId)
local existing=mainFrame:FindFirstChild("_BgVideo")
if existing then existing:Destroy() end
local vidFrame=E("Frame","_BgVideo",mainFrame,{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ZIndex=0,
ClipsDescendants=true,
Elements={Corner=UDim.new(0,8)}
})
local vid=E("VideoFrame","Video",vidFrame,{
Video=assetId,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ZIndex=0
})
vid.Looped=true
vid:Play()
E("Frame","Overlay",vidFrame,{
Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.fromRGB(0,0,0),
BackgroundTransparency=overlay,
ZIndex=1
})
self._bgVideoFrame=vidFrame
self._bgVideo=vid
end
local prefix="rbxassetid://"
if url:sub(1,#prefix)==prefix or tonumber(url) then
local id=tonumber(url) and url or url:sub(#prefix+1)
applyVideo(prefix..id)
elseif url:sub(1,4)=="http" then
task.spawn(function()
local cacheFile="vonlib_bgvideo.webm"
local localPath
if isfile and isfile(cacheFile) then
localPath=getcustomasset(cacheFile)
else
local ok,data=pcall(function()return game:HttpGet(url)end)
if ok and data then
pcall(e,cacheFile,data)
if getcustomasset then
localPath=getcustomasset(cacheFile)
end
end
end
if localPath then applyVideo(localPath) end
end)
end
end
function ag:PauseBackgroundVideo()
if self._bgVideo then self._bgVideo:Pause() end
end
function ag:PlayBackgroundVideo()
if self._bgVideo then self._bgVideo:Play() end
end
function ag:SetBackgroundVideoOverlay(t)
if self._bgVideoFrame then
local ov=self._bgVideoFrame:FindFirstChild("Overlay")
if ov then ov.BackgroundTransparency=t end
end
end

function ag:Dialog(av)
if self.Minimized then
while not self:MinimizeButton()do task.wait()end
end
if Z then
Z:Close(true)
end
local aw=av.Title or av.Name
local ax=av.Content or av.Description
local ay=av.Options
assert(type(aw)=="string",`"Window.Dialog.Title". 'string' expected, got {typeof(aw)}`)
assert(type(ax)=="string",`"Window.Dialog.Content". 'string' expected, got {typeof(ax)}`)
assert(type(ay)=="table",`"Window.Dialog.Options". 'table' expected, got {typeof(ay)}`)
assert(#ay>0,"\"Window.Dialog.Options\". requires one or more options.")local az=function()
local az=aa.Template
local aA=az.Description
local aB=az.Title
local aC=az:GetAttribute"OriginalSize"
local aD=UDim2.new(aC.X.Scale*1.2,aC.X.Offset,aC.Y.Scale*1.2,aC.Y.Offset)
az.Size=aD
aa.Parent=ab
aA.Text=ax
aB.Text=aw
J(az,"Size",aC,0.3):Play()
local aE=ak.Dialog.new(aA,aB)
aE.NEW_SIZE=aD
aE.TEMPLATE=az
for aF,aG in az.Options:GetChildren()do
if aG:IsA"GuiObject"then
aG:Destroy()
end
end
for aF=#ay,1,-1 do
aE:NewOption(ay[aF])
end
return aE end
Z=az()
return Z
end
function ag:SetNotifyDefaultIcon(av)
assert(type(av)=="string",`"Window.SetNotifyDefaultIcon[param 1]". 'string' expected, got {typeof(av)}`)
af=av
end
function ag:Notify(av)
if type(av)~="table"then
av={}
end
local aw=av[1]or av.Name or av.Title
local ax=av[2]or av.Content
local ay=av[3]or av.Icon or av.Image
local az=av[4]or av.Duration or av.Countdown or av.Time
if self.NOTIFICATION_GROUP then
if az==nil then az=self.Duration end
if ax==nil then ax=self.Content end
if aw==nil then aw=self.Title end
if ay==nil then ay=self.Icon end
end
assert(type(aw)=="string",`"Window.Notify.Title". 'string' expected, got {typeof(aw)}`)
assert(type(ax)=="string",`"Window.Notify.Content". 'string' expected, got {typeof(aw)}`)
assert(ay==nil or type(ay)=="string",`"Window.Notify.Icon". 'nil' or 'string' expected, got {typeof(ay)}`)
if az~=nil and type(az)~="number"then
error(`"Window.Notify.Time". 'number', or 'nil' expected, got {typeof(az)}`,2)
elseif az==nil then
az=5
end
local aA=E("Frame","Notification",W,{
Size=UDim2.new(0.85,0,0,60),
BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.Y
})
local aB=E("TextButton",aA,{
AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.fromScale(1,1),
AutoButtonColor=false,
Text="",
ThemeTag={
BackgroundTransparency="BackgroundTransparency"
},
Elements={
Corner=UDim.new(0,9),
Gradient={
Rotation=45,
ThemeTag={
Color="Colors.Background"
}
}
}
})
local aC=E("UIScale",aA)
local aD=E("Frame","Holder",aB,{
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Elements={
ListLayout={
SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Center,
Padding=UDim.new(0,4)
},
Padding={
PaddingBottom=UDim.new(0,8),
PaddingTop=UDim.new(0,8),
PaddingLeft=UDim.new(0,40)
}
}
})
local aE=E("TextLabel",aD,{
Size=UDim2.new(1,0,0,20),
TextTruncate=Enum.TextTruncate.AtEnd,
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Bottom,
BackgroundTransparency=1,
TextSize=14,
ThemeTag={
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})
local aF=E("TextLabel",aD,{
Size=UDim2.new(1,0,0,20),
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
TextWrapped=true,
TextSize=12,
ThemeTag={
TextColor3="Colors.Text.Dark",
Font="Font.Normal"
}
})
local aG=E("ImageLabel",aB,{
Size=UDim2.fromOffset(24,24),
Position=UDim2.new(0,8,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Colors.Icons"
}
})
local aH=E("TextLabel",aB,{
Size=UDim2.new(0,40,0,16),
Position=UDim2.new(1,-10,0,8),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
TextSize=10,
ThemeTag={
TextColor3="Colors.Text.Darker",
Font="Font.Normal"
}
})
local aI=false
local aJ=J(aC,"Scale",1.22,0.35)
local aK=J(aC,"Scale",1.00,0.35)
local aL=setmetatable({
TITLE_LABEL=aE,
DESCRIPTION_LABEL=aF,
VISIBLE_ELEMENT=aA,
DESTROY_ELEMENT=aA,
NOTIFICATION=aB,
Kind="Notification",
Closed=false,
Parent=self
},ai)
function aL:Close()
if self.Closed==true then return end
self:Destroy()
self.Closed=true
local aM=J(aB,"Position",UDim2.fromScale(3,0),0.8)
aM:Play()
aM.Completed:Wait()
aA:Destroy()
end local aM=function()
ay=s:GetIconByName(ay or af)
aG.Image=ay
if not O(ay)then
aG.Visible=false
aD.UIPadding.PaddingLeft=UDim.new(0,15)
end
aB.Position=UDim2.fromScale(3,0)
J(aB,"Position",UDim2.fromScale(0,0),0.35):Play()
aE.Text=aw
aF.Text=ax
local aM=aB.MouseLeave
while az>0 do
aH.Text=Q(az)
if aI==true then aM:Wait()end
az-=task.wait()
end
aL:Close()end
u(aB.MouseButton1Down,function()aJ:Play()aI=true end)
u(aB.MouseLeave,function()aK:Play()aI=false end)
task.defer(aM)
return aL
end
function ag:NewNotifyGroup(av)
local aw=av[1]or av.Name or av.Title
local ax=av[2]or av.Content
local ay=av[3]or av.Icon or av.Image
local az=av[4]or av.Duration or av.Countdown or av.Time
if aw~=nil and type(aw)~="string"then
error(`"Window.NewNotifyGroup.Title". 'string', or 'nil' expected, got {typeof(aw)}`,2)
end
if ax~=nil and type(ax)~="string"then
error(`"Window.NewNotifyGroup.Content". 'string', or 'nil' expected, got {typeof(ax)}`,2)
end
if ay~=nil and type(ay)~="string"then
error(`"Window.NewNotifyGroup.Icon". 'string', or 'nil' expected, got {typeof(ay)}`,2)
end
if az~=nil and type(az)~="number"then
error(`"Window.NewNotifyGroup.Time". 'number', or 'nil' expected, got {typeof(az)}`,2)
end
return{
NOTIFICATION_GROUP=true,
Notify=ag.Notify,
Duration=az,
Content=ax,
Title=aw,
Icon=ay,
}
end

function ag:Tag(av)
local aTitle=av[1]or av.Title or av.Name or ""
local aColor=av.Color
local aIcon=av.Icon
local topBar=self.Components and self.Components:FindFirstChild("TopBar")
-- resolve color
local function resolveColor(c)
if typeof(c)=="Color3" then return c end
local palette={
Amber=Color3.fromRGB(245,180,30),
Red=Color3.fromRGB(220,50,50),
Green=Color3.fromRGB(40,200,90),
Blue=Color3.fromRGB(40,130,255),
Purple=Color3.fromRGB(160,80,220),
Pink=Color3.fromRGB(230,60,140),
Cyan=Color3.fromRGB(0,200,230),
Orange=Color3.fromRGB(240,120,30),
Gray=Color3.fromRGB(130,130,140),
White=Color3.fromRGB(240,240,245),
Default=Color3.fromRGB(88,101,242)
}
return palette[c] or palette.Default
end
local rc=resolveColor(aColor)
local tagFrame=E("Frame","Tag",{
AutomaticSize=Enum.AutomaticSize.X,
Size=UDim2.new(0,0,0,16),
BackgroundColor3=rc,
BackgroundTransparency=0.25,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
ZIndex=4,
Elements={Corner=UDim.new(1,0),Padding={
PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6),
PaddingTop=UDim.new(0,0),PaddingBottom=UDim.new(0,0)
},ListLayout={Padding=UDim.new(0,3)}
}
})
tagFrame.Parent=topBar
local tagLabel=E("TextLabel",tagFrame,{
Text=aTitle,TextSize=9,
BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.XY,
TextColor3=Color3.fromRGB(255,255,255),
Font=Enum.Font.BuilderSansBold,
ZIndex=5
})
local api={}
function api:SetTitle(t) tagLabel.Text=t end
function api:SetColor(c) tagFrame.BackgroundColor3=resolveColor(c) end
function api:SetIcon(ic)
local existing=tagFrame:FindFirstChild("TagIcon")
if existing then existing:Destroy() end
if ic and ic~="" then
E("ImageLabel","TagIcon",tagFrame,{
Image=ic,Size=UDim2.fromOffset(10,10),
BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,ZIndex=5
})
end
end
function api:Destroy() tagFrame:Destroy() end
if aIcon and aIcon~="" then api:SetIcon(aIcon) end
return api
end

function ag:GetTabByTitle(av)
assert(type(av)=="string",`"Window.GetTabByTitle[param 1]". 'string' expected, got {typeof(av)}`)
for aw=1,#S do
if S[aw].Title==av then
return S[aw]
end
end
end
ag.NewNotificationGroup=ag.NewNotifyGroup
ag.SetDefaultNotifyIcon=SetNotifyDefaultIcon
ag.GetTabByName=ag.GetTabByTitle
ag.Notificafion=ag.Notify
R.Window=ag
end local aa=function(
aa, ab)
local ac=ab.Size.Y.Offset
local ad=UDim2.new(0,aa.TabSize or s.Default.TabSize,1,-ac)
local ae=UDim2.new(1,-ad.X.Offset,1,-ac)
local af=E("ScrollingFrame","TabsScroll",{
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y,
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
ScrollBarThickness=2.2,
BackgroundTransparency=1,
ScrollBarImageTransparency=0.2,
CanvasSize=UDim2.new(),
BorderSizePixel=0,
Size=ad,
ThemeTag={
ScrollBarImageColor3="Colors.ScrollBar"
},
Elements={
Padding={
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingTop=UDim.new(0,10),
PaddingBottom=UDim.new(0,10)
},
ListLayout={
Padding=UDim.new(0,5)
}
}
})
local ag=E("Frame","Containers",{
Size=ae,
AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ClipsDescendants=true
})
return af,ag end
function s:GetIconByName(ab)
if ab==nil then return end
assert(ab,`"Library.GetIconByName". 'string' expected, got {typeof(ab)}`)
if O(ab)or#ab==0 then
return ab
end
local ac=M(ab)
if self.Icons[ac]then
return"rbxassetid://"..self.Icons[ac]
end
for ad,ae in self.Icons do
if ad:find(ac,1,true)then
return"rbxassetid://"..ae
end
end
end
function s:IsValidTheme(ab)
assert(type(ab)=="string",`"Library.IsValidTheme". string extected, got {typeof(ab)}`)
return self.Themes[ab]~=nil
end
function s:GetThemes()
local ab={}
for ac,ad in self.Themes do
table.insert(ab,ac)
end
return ab
end
function s:GetTheme(ab)
assert(ab==nil or type(ab)=="string",`"Library.GetTheme". 'string' expected, got {typeof(ab)}`)
if ab==nil then
return self.CurrentTheme
end
local ac=self.Themes[ab]
assert(ac~=nil,`"Library.GetTheme". theme not found: {ab}`)
return ac
end
function s:SetTheme(ab)
assert(type(ab)=="string",`"Library.SetTheme". string extected, got {typeof(ab)}`)
local ac=self.Themes[ab]
assert(ac,`"Library.SetTheme". theme not found: {ab}`)
self.CurrentTheme=ac
self.WindowSettings.SelectedTheme=ac.Name
C:update()
end
function s:SetUIScale(ab)
local ac=B.MIN_SCALE
local ad=B.MAX_SCALE
assert(type(ab)=="number",`"Library.SetUIScale". 'number' expected, got {typeof(ab)}`)
assert(ab>=ac and ab<=ad,`"Library.SetUIScale". Min Scale: {ac}, Max Scale: {ad}`)
I.Scale.Scale=P(ab)
end
function s:GetMaxScale()
return B.MAX_SCALE
end
function s:GetMinScale()
return B.MIN_SCALE
end
function s:GetCurrentTheme()
if not self.LOADED_UI_LIBRARY then
return error("failed to get current theme: UI is not loaded",2)
end
return self.CurrentTheme
end
function s:Destroy()
for ab,ac in self.Connections do
ac:Disconnect()
end
if I and I:GetAttribute"UID"==self.SCREENGUI_UID then
pcall(I.Destroy,I)
end
end
function s:MakeWindow(ab)
if self.LOADED_UI_LIBRARY then
return error("you can create only 1 Window",2)
end
local ac=math.random()
I:SetAttribute("UID",ac)
self.SCREENGUI_UID=ac
I:ClearAllChildren()
local ad=E("UIScale","Scale",I,{
Scale=P(1)
})
-- DPI Auto-Scale: recompute UIScale whenever the viewport is resized
-- Detects mobile (<700px tall), tablet (700-900), desktop (>900) and
-- adjusts the base multiplier so the UI looks native on every device.
local function _dpiScale()
local vp=workspace.CurrentCamera.ViewportSize
local baseScale
if vp.Y<600 then
-- Mobile portrait / small phone
baseScale=0.72
elseif vp.Y<780 then
-- Tablet or large phone
baseScale=0.88
elseif vp.Y<1000 then
-- Standard desktop / 1080p
baseScale=1.00
else
-- High-DPI / 4K / large display
baseScale=math.min(vp.Y/1080,1.4)
end
ad.Scale=math.clamp((vp.Y/450)*baseScale,0.55,2.0)
end
_dpiScale()
u(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"),_dpiScale)
local ae={
Title=ab[1]or ab.Name or ab.Title,
SubTitle=ab[2]or ab.SubName or ab.SubTitle,
ScriptFolder=ab[3]or ab.ScriptFolder or ab.FolderName
}
assert(type(ae.Title)=="string",`"Window.Title". 'string' expected, got {typeof(ae.Title)}`)
assert(type(ae.SubTitle)=="string",`"Window.SubTitle". 'string' expected, got {typeof(ae.SubTitle)}`)
if ae.ScriptFolder~=nil and type(ae.ScriptFolder)~="string"then
return error(`"Window.ScriptFolder". 'string', or nil expected, got {typeof(ae.ScriptFolder)}`,2)
end
if ae.ScriptFolder~=nil and string.find(ae.ScriptFolder,"/")then
return error("\"Window.ScriptFolder\" is not valid, unexpected char \"/\"",2)
end
local af=(function()
local af=ae.ScriptFolder
local ag=false
local ah,ai=pcall(function()
return af and k:JSONDecode(f(`{af}/LibrarySettings.json`))
end)
if type(ai)~="table"then
ai={}
end local aj=function()
ag=false
return pcall(function()
return z(`{af}/LibrarySettings.json`,k:JSONEncode(ai))
end)end local ak=function(
ak, al, am)
rawset(ai,al,am)
if af and not ag then
ag=true
task.delay(0.5,aj)
end end
return setmetatable({},{
__newindex=ak,
__index=ai
})
end)()
local ag=(function()
local ag=ae.ScriptFolder
local ah=false
local ai,aj=pcall(function()
return ag and k:JSONDecode(f(`{ag}/ScriptFlags.json`))
end)
if type(aj)~="table"then
aj={}
end local ak=function()
ah=false
return pcall(function()
z(`{ag}/ScriptFlags.json`,k:JSONEncode(aj))
end)end local al=function(
al, am, an)
rawset(aj,am,an)
if ag and not ah then
ah=true
task.delay(0.5,ak)
end end local am=function()
table.clear(aj)
return pcall(function()
return ag and c(`{ag}/ScriptFlags.json`)
end)end
return setmetatable({},{
__newindex=al,
__call=am,
__index=aj
})
end)()
self.ThemesObjects=C
self.WindowSettings=af
self.Flags=ag
self.Icons=(function()
local ah=ae.ScriptFolder
local ai,aj=pcall(function()
return loadstring(f(`{ah}/Icons.lua`))()
end)
if ai and type(aj)=="table"then
return aj
end
local ak=`https://raw.githubusercontent.com/{self.Information.GitHubOwner}`
local al=`{ak}/Library/refs/heads/main/VonLib/Utils/Icons.lua`
local am local an=function()
return z(`{ah}/Icons.lua`,am)end
local ao,ap=pcall(function()
am=game:HttpGet(al)
return loadstring(am)()
end)
if ao and type(ap)=="table"then
if type(am)=="string"then
pcall(an)
end
return ap
end
return{}
end)()
if type(af.SelectedTheme)=="string"and self:IsValidTheme(af.SelectedTheme)then
self:SetTheme(af.SelectedTheme)
else
self:SetTheme(self.Default.Theme)
end
self.LOADED_UI_LIBRARY=true
local ah=self.Default.UISize
if af and type(af.UISize)=="table"then
local ak,al=unpack(af.UISize)
if type(ak)=="number"and type(al)=="number"then
local am=I.AbsoluteSize
ak=math.clamp(ak,430,1000)
al=math.clamp(al,200,500)
ah=UDim2.fromOffset(ak,al)
end
end
local ak=E("Frame","Window",I,{
Position=UDim2.new(0.5,-ah.X.Offset/2,0.5,-ah.Y.Offset/2),
Active=true,
Size=ah,
ThemeTag={
BackgroundTransparency="BackgroundTransparency"
},
Elements={
Corner=UDim.new(0,8),
Gradient={
Rotation=45,
ThemeTag={
Color="Colors.Background"
}
}
}
})
u(ak.Destroying,function()
self:Destroy()
end)
u(I:GetAttributeChangedSignal"UID",function()
self:Destroy()
ak:Destroy()
end)
D.Draggable(ak,ad,0.5)
local al=E("Folder","Components",ak)
local am=E("Folder","Dropdowns",I)
local an=E("Frame","TopBar",al,{
Size=UDim2.new(1,0,0,28),
BackgroundTransparency=1
})
local ao=E("TextLabel","Title",an,{
TextXAlignment=Enum.TextXAlignment.Left,
AutomaticSize=Enum.AutomaticSize.XY,
Position=UDim2.new(0,15,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
Text=ae.Title,
TextSize=12,
BackgroundTransparency=1,
ThemeTag={
TextColor3="Colors.Text.Default",
Font="Font.Bold"
},
Childs={
E("TextLabel","SubTitle",{
Size=UDim2.fromScale(0,1),
AutomaticSize="X",
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(1,5,0.9),
Text=ae.SubTitle,
BackgroundTransparency=1,
TextXAlignment="Left",
TextYAlignment="Bottom",
TextSize=8,
ThemeTag={
TextColor3="Colors.Text.Dark",
Font="Font.Normal"
}
})
}
})
local ap=E("Folder","Buttons",an,{
Childs={
E("ImageButton","Close",{
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,35,35),
AutoButtonColor=false,
ThemeTag={
Image="Icons.Close"
},
Elements={
Corner=UDim.new(0.2,0)
}
}),
E("ImageButton","Minimize",{
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,-35,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
Image="rbxassetid://10734896206",
AutoButtonColor=false,
Elements={
Corner=UDim.new(0.2,0)
}
})
}
})
local aq=ap.Minimize
local ar=ap.Close
local as=setmetatable(ae,{
__index=R.Window
})
local at,au=aa(af,an)
at.Parent=al
au.Parent=al
local av=table.freeze{
ContainerHolder=au,
TabsContainer=at,
Components=al,
MainFrame=ak
}
function as:GetElements()
return av
end
local aw=E("Frame","ControlWindowSize",ak,{
Size=UDim2.new(0,35,0,35),
Position=ak.Size,
AnchorPoint=Vector2.new(0.8,0.8),
BackgroundTransparency=1,
Active=true,
Elements={
Corner=UDim.new(0,6)
},
ThemeTag={
BackgroundColor3="Colors.OnPrimary"
}
})
local ax=E("Frame","ControlTabsSize",ak,{
Size=UDim2.new(0,16,0.75,-30),
Position=UDim2.new(0,at.Size.X.Offset,0.5,15),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
Elements={
Corner=UDim.new(0,6)
},
ThemeTag={
BackgroundColor3="Colors.OnPrimary"
}
})local ay=function(
ay)
local az=ay:GetAttribute"Resizing"
ay:SetAttribute("Resizing",tick())
if az and(tick()-az)<=0.1 then
return nil
end
J(ay,"BackgroundTransparency",0.5,0.3):Play()
while tick()-ay:GetAttribute"Resizing"<=0.1 do task.wait()end
J(ay,"BackgroundTransparency",1,0.4):Play()end
u(aw:GetPropertyChangedSignal"Position",function()
ay(aw)
local az=aw.Position
ak.Size=az
af.UISize={az.X.Offset,az.Y.Offset}
end)
u(ax:GetPropertyChangedSignal"Position",function()
ay(ax)
local az=ax.Position
at.Size=UDim2.new(0,az.X.Offset,1,-an.Size.Y.Offset)
au.Size=UDim2.new(1,-at.Size.X.Offset,1,-an.Size.Y.Offset)
af.TabSize=az.X.Offset
end)
D.Draggable(aw,ad,0.68,function(az,aA,aB,aC)
return UDim2.fromOffset(math.clamp(aA,430,1000),math.clamp(aC,200,500))
end)
D.Draggable(ax,ad,0.68,function(aA,aB)
return UDim2.new(0,math.clamp(aB,135,210),0.5,15)
end)
local aA={
Title="Close Window?",
Content="You Want Close UI?",
Options={
{
Title="Yes",
Callback=function()self:Destroy()end
},
{
Title="No"
}
}
}
u(aq.MouseEnter,function()aq.BackgroundTransparency=0.65 end)
u(aq.MouseLeave,function()aq.BackgroundTransparency=1.00 end)
u(ar.MouseEnter,function()ar.BackgroundTransparency=0.65 end)
u(ar.MouseLeave,function()ar.BackgroundTransparency=1.00 end)
as.SetUIScale=self.SetUIScale
as.SUBTITLE_LABEL=ao.SubTitle
as.TITLE_LABEL=ao
local aB=as:StartWindow{
Resizers={aw,ax},
MinimizeButton=aq,
Dropdowns=am,
MainFrame=ak,
TopBar=an,
SubTitle=ao.SubTitle,
Title=ao,
UIScale=ad,
Flags=ag
}
if ab.BackgroundVideo then
as:SetBackgroundVideo(ab.BackgroundVideo,ab.BackgroundVideoOverlay or 0.4)
end
u(aq.Activated,function()
as:MinimizeButton()
end)
u(ar.Activated,function()
as:Dialog(aA)
end)
return as
end
function s:GetVersion()
  return self.Information.Version
end
function s:GetAuthor()
  return "von63rd"
end

-- ── Stats HUD ─────────────────────────────────────────────────────────────
-- A draggable floating overlay that displays live game stats.
-- Usage:
--   local HUD = Library:MakeStatsHUD({ Stats={"Ping","FPS","Playtime","Time","Memory"} })
--   HUD:SetVisible(false)
--   HUD:AddStat("My Stat", function() return tostring(myValue) end)
--   HUD:Destroy()

local _STAT_PROVIDERS={
Ping=function()
local ok,v=pcall(function()
return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"].Value)
end)
return ok and(tostring(v).." ms")or"-- ms"
end,
FPS=function()
-- approximated from last heartbeat delta stored below
return tostring(math.floor(1/math.max(0.001,_G.__vonlib_dt or 0.016))).." fps"
end,
Playtime=function()
local t=tick()-(_G.__vonlib_startTime or tick())
local h=math.floor(t/3600)
local m=math.floor((t%3600)/60)
local s=math.floor(t%60)
if h>0 then return string.format("%dh %02dm %02ds",h,m,s)end
if m>0 then return string.format("%dm %02ds",m,s)end
return string.format("%ds",s)
end,
Time=function()
return os.date("%H:%M:%S")
end,
Memory=function()
return string.format("%.1f KB",gcinfo())
end,
Players=function()
return tostring(#game:GetService("Players"):GetPlayers()).." online"
end,
Game=function()
local ok,name=pcall(function()
return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
end)
return ok and name:sub(1,18)or"Unknown"
end,
}
_G.__vonlib_startTime=_G.__vonlib_startTime or tick()
-- Track heartbeat delta for FPS
n:Connect(function(dt)_G.__vonlib_dt=dt end)

function s:MakeStatsHUD(ab)
ab=ab or{}
local statKeys=ab.Stats or ab[1]or{"Ping","FPS","Playtime","Time"}
local startPos=ab.Position or UDim2.new(0,8,0.5,0)
local initiallyVisible=ab.Visible~=false

-- Outer container (transparent, just for layout + drag)
local hudRoot=E("Frame","VonLibHUD",I,{
Size=UDim2.new(0,110,0,0),
Position=startPos,
BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.Y,
ZIndex=10
})

-- Background card
local hudBg=E("Frame","BG",hudRoot,{
Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.fromRGB(12,12,18),
BackgroundTransparency=0.18,
ZIndex=10,
Elements={Corner=UDim.new(0,7)}
})
E("UIStroke",hudBg,{
Color=Color3.fromRGB(80,90,200),
Thickness=1,
Transparency=0.4
})

-- Drag handle strip
local handle=E("TextButton","Handle",hudRoot,{
Size=UDim2.new(1,0,0,14),
BackgroundColor3=Color3.fromRGB(20,20,32),
BackgroundTransparency=0.1,
Text="⠿ VonLib",
TextSize=8,
TextColor3=Color3.fromRGB(140,145,200),
Font=Enum.Font.BuilderSansBold,
AutoButtonColor=false,
ZIndex=11,
Elements={Corner=UDim.new(0,7)}
})

-- Stats row container
local rowHolder=E("Frame","Rows",hudRoot,{
Position=UDim2.fromOffset(0,16),
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
ZIndex=10,
Elements={
ListLayout={
SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,1)
},
Padding={
PaddingLeft=UDim.new(0,6),
PaddingRight=UDim.new(0,6),
PaddingBottom=UDim.new(0,6)
}
}
})

-- Row builder
local statLabels={}
local customProviders={}

local function _makeRow(key,order)
local row=E("Frame","Row_"..key,rowHolder,{
Size=UDim2.new(1,0,0,13),
BackgroundTransparency=1,
LayoutOrder=order,
ZIndex=10
})
local keyLbl=E("TextLabel","Key",row,{
Size=UDim2.new(0.52,0,1,0),
BackgroundTransparency=1,
Text=key..":",
TextSize=9,
TextXAlignment=Enum.TextXAlignment.Left,
TextColor3=Color3.fromRGB(140,145,200),
Font=Enum.Font.BuilderSansMedium,
ZIndex=11
})
local valLbl=E("TextLabel","Val",row,{
Position=UDim2.fromScale(0.52,0),
Size=UDim2.new(0.48,0,1,0),
BackgroundTransparency=1,
Text="--",
TextSize=9,
TextXAlignment=Enum.TextXAlignment.Right,
TextColor3=Color3.fromRGB(220,222,240),
Font=Enum.Font.BuilderSansBold,
ZIndex=11
})
statLabels[key]=valLbl
return row
end

for idx,key in ipairs(statKeys)do
_makeRow(key,idx)
end

-- Dragging (uses same lerp pattern as the main window)
local _dragActive=false
local _dragStart,_frameStart
u(handle.InputBegan,function(inp)
if inp.UserInputType==Enum.UserInputType.MouseButton1
or inp.UserInputType==Enum.UserInputType.Touch then
_dragActive=true
_dragStart=inp.Position
_frameStart=hudRoot.Position
end
end)
u(i.InputChanged,function(inp)
if _dragActive and(
inp.UserInputType==Enum.UserInputType.MouseMovement
or inp.UserInputType==Enum.UserInputType.Touch)then
local delta=inp.Position-_dragStart
hudRoot.Position=UDim2.new(
_frameStart.X.Scale,_frameStart.X.Offset+delta.X,
_frameStart.Y.Scale,_frameStart.Y.Offset+delta.Y
)
end
end)
u(i.InputEnded,function(inp)
if inp.UserInputType==Enum.UserInputType.MouseButton1
or inp.UserInputType==Enum.UserInputType.Touch then
_dragActive=false
end
end)

-- Polling loop
local _running=true
local _conn=n:Connect(function()
if not _running then return end
for key,lbl in statLabels do
local provider=customProviders[key]or _STAT_PROVIDERS[key]
if provider and lbl.Parent then
local ok,val=pcall(provider)
lbl.Text=ok and tostring(val)or"err"
end
end
end)
table.insert(s.Connections,_conn)

hudRoot.Visible=initiallyVisible

-- Public API
local api={}
function api:SetVisible(v) hudRoot.Visible=v end
function api:IsVisible() return hudRoot.Visible end
function api:AddStat(name,provider,order)
assert(type(name)=="string","AddStat: name must be string")
assert(type(provider)=="function","AddStat: provider must be function")
customProviders[name]=provider
local ord=order or(#statKeys+1)
_makeRow(name,ord)
end
function api:RemoveStat(name)
statLabels[name]=nil
customProviders[name]=nil
local row=rowHolder:FindFirstChild("Row_"..name)
if row then row:Destroy() end
end
function api:SetPosition(pos) hudRoot.Position=pos end
function api:Destroy()
_running=false
_conn:Disconnect()
hudRoot:Destroy()
end
return api
end
local Library = s


    v = Library:MakeWindow({"PROJECT MOMMY", "CJ AND PM | Community UI", "ProjectMommy"})
    Library:SetTheme("Rose")

    v:NewMinimizer({KeyCode = Enum.KeyCode.LeftControl}):CreateMobileMinimizer({
        Image = "rbxassetid://109841327682746",
        BackgroundColor3 = Color3.fromRGB(25, 25, 25),
    })

        tbl = {
            Info = v:MakeTab({Title = "Info And Status", Icon = "Info"}),
            Main = v:MakeTab({Title = "Farming", Icon = "rbxassetid://7733960981"}),
            Settings = v:MakeTab({Title = "Setting", Icon = "rbxassetid://7734053495"}),
            Fish = v:MakeTab({Title = "Fishing", Icon = "rbxassetid://127664059821666"}),
            Quests = v:MakeTab({
                Title = "Quest And Item",
                Icon = "rbxassetid://13075622619",
            }),
            SeaEvent = v:MakeTab({Title = "Sea Event", Icon = "waves"}),
            Prehistoric = v:MakeTab({Title = "Volcano Event", Icon = "tent"}),
            Race = v:MakeTab({
                Title = "Mirage And Race",
                Icon = "rbxassetid://11162889532",
            }),
            Esp = v:MakeTab({Title = "Stats And Esp", Icon = "rbxassetid://7040410130"}),
            Raids = v:MakeTab({
                Title = "Fruit And Raid",
                Icon = "rbxassetid://11155986081",
            }),
            Combat = v:MakeTab({Title = "Local Player", Icon = "rbxassetid://13075651575"}),
            Travel = v:MakeTab({Title = "Teleport", Icon = "locate"}),
            Shop = v:MakeTab({Title = "Shopping", Icon = "rbxassetid://6031265976"}),
            Misc = v:MakeTab({Title = "Miscellaneous", Icon = "rbxassetid://10709783577"}),
        }
        tbl.Info:AddSection("Status Server")

        tbl.Info:AddButton({
            Name = "Discord Community",
            Description = "Copy link discord community",
            Callback = function()
                setclipboard("https://discord.gg/JN8EDTzhWv")

                game:GetService("StarterGui"):SetCore("SendNotification", {
                    Title = "Discord Community",
                    Text = "Link discord copied successfully!",
                    Duration = 5,
                })
            end,
        })

        local v2 = tbl.Info:AddParagraph("Game Time", "")

        UpdateGameTime = function()
            local n = math.floor(workspace.DistributedGameTime + 0.5)
            local n2 = math.floor(n / 3600) % 24
            local n3 = math.floor(n / 60) % 60
            local n4 = math.floor(n / 1) % 60
            v2:SetDesc(n2 .. " Hour (h) " .. n3 .. " Minute (m) " .. n4 .. " Second (s)")
        end

        spawn(function()
            while true do
                UpdateGameTime()
                wait(1)
            end
        end)

        local v3 = tbl.Info:AddParagraph("Mirage Island", "Status: ")
        local str = ""

        spawn(function()
            pcall(function()
                while true do
                    wait(1)
                    local flag = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil
                    local status = flag and "✅" or "❌"

                    if status ~= str then
                        v3:SetDesc("Status: " .. status)
                        str = status
                    end
                end
            end)
        end)

        local v4 = tbl.Info:AddParagraph("Kitsune Island", "Status: ")
        local str2 = ""

        spawn(function()
            while task.wait(1) do
                pcall(function()
                    local kitsuneIsland = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland")
                    local status = kitsuneIsland and "✅" or "❌"

                    if status ~= str2 then
                        v4:SetDesc("Status: " .. status)
                        str2 = status
                    end
                end)
            end
        end)

        local v5 = tbl.Info:AddParagraph("Prehistoric Island", "Status: ")
        local str3 = ""

        task.spawn(function()
            while task.wait(1) do
                pcall(function()
                    local prehistoricIsland = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island")
                    local status = prehistoricIsland and "✅" or "❌"

                    if status ~= str3 then
                        v5:SetDesc("Status: " .. status)
                        str3 = status
                    end
                end)
            end
        end)

        local v6 = tbl.Info:AddParagraph("Frozen Dimension", "Status: ")
        local str4 = ""

        spawn(function()
            while wait(1) do
                pcall(function()
                    local frozenDimension = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension")
                    local status = frozenDimension and "✅" or "❌"

                    if status ~= str4 then
                        v6:SetDesc("Status: " .. status)
                        str4 = status
                    end
                end)
            end
        end)

        local v7 = tbl.Info:AddParagraph("Rip Indra", "Status: ")
        local str5 = ""

        spawn(function()
            while wait(1) do
                pcall(function()
                    local ripIndraTrueForm = game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form")
                    local status = (ripIndraTrueForm or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")) and "✅" or "❌"

                    if status ~= str5 then
                        v7:SetDesc("Status: " .. status)
                        str5 = status
                    end
                end)
            end
        end)

        local v8 = tbl.Info:AddParagraph("Dough King", "Status: ")
        local str6 = ""

        spawn(function()
            while wait(1) do
                pcall(function()
                    local doughKing = game:GetService("ReplicatedStorage"):FindFirstChild("Dough King")
                    local status = (doughKing or game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) and "✅" or "❌"

                    if status ~= str6 then
                        v8:SetDesc("Status: " .. status)
                        str6 = status
                    end
                end)
            end
        end)

        local v9 = tbl.Info:AddParagraph("Full Moon", "")

        task.spawn(function()
            while task.wait(1) do
                pcall(function()
                    local moonTextureId = game:GetService("Lighting").Sky.MoonTextureId
                    local str7 = "Moon: 0/5"

                    if moonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
                        str7 = "Moon: 5/5 (Full Moon) ✅"
                    elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
                        str7 = "Moon: 4/5"
                    elseif moonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
                        str7 = "Moon: 3/5"
                    elseif moonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
                        str7 = "Moon: 2/5"
                    elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
                        str7 = "Moon: 1/5"
                    end

                    v9:SetDesc(str7)
                end)
            end
        end)

        local v10 = tbl.Info:AddParagraph("Legendary Sword", "Status: ")

        spawn(function()
            while wait(5) do
                pcall(function()
                    local tbl2 = {}

                    for i, v11 in ipairs({"Shizu", "Saishi", "Oroshi"}) do
                        if GetWP(v11) then
                            table.insert(tbl2, v11 .. " ✅")
                        end
                    end

                    local setDesc = v10.SetDesc
                    local str7 = #tbl2 > 0 and table.concat(tbl2, ", ") or "Not Found"
                    setDesc(v10, str7)
                end)
            end
        end)

        local v11 = tbl.Info:AddParagraph("Cake Prince", "")

        spawn(function()
            while wait(1) do
                local ok, result = pcall(function()
                    return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
                end)

                local str7 = "Cake Prince: ✅"

                if ok and type(result) == "string" and string.len(result) >= 86 then
                    str7 = "Killed: " .. string.sub(result, 39, 41)
                end

                v11:SetDesc(str7)
            end
        end)

        local Bone_ = tbl.Info:AddParagraph("Bone", "")

        spawn(function()
            while wait(1) do
                pcall(function()
                    local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
                    Bone_:SetDesc("You Have: " .. tostring(response) .. " Bones")
                end)
            end
        end)

        local rfSubmarineWorkerSpeak = replicated.Modules.Net["RF/SubmarineWorkerSpeak"]

        local v12 = tbl.Main:AddDropdown({
            Name = "Select Weapon",
            Options = {"Melee", "Sword", "Blox Fruit", "Gun"},
            Default = "Melee",
            Callback = function(chooseWP)
                _G.ChooseWP = chooseWP
            end,
        })

        WeaponDropdown = v12

        tbl.Main:AddDropdown({
            Name = "UI Scale",
            Options = {"Small", "Normal", "Big"},
            Default = "Normal",
            Callback = function(arg)
                v:SetUIScale(({Small = 0.8, Normal = 1, Big = 1.2})[arg])
            end,
        })

        tbl.Main:AddSection("Farming")

        local v13 = tbl.Main:AddToggle({
            Name = "Auto Farm Level",
            Description = "",
            Default = false,
            Callback = function(level)
                _G.Level = level

                if not level then
                    alreadyTeleported = false
                    teleporting = false
                end
            end,
        })

        FarmLevel = v13

        local v14 = tbl.Main:AddToggle({
            Name = "Auto Farm Nearest",
            Description = "",
            Default = false,
            Callback = function(autoFarmNear)
                _G.AutoFarmNear = autoFarmNear
            end,
        })

        ClosetMons = v14

        local v15 = tbl.Main:AddToggle({
            Name = "Auto Factory Raid",
            Description = "",
            Default = false,
            Callback = function(autoFactory)
                _G.AutoFactory = autoFactory
            end,
        })

        FactoryRaids = v15

        local v16 = tbl.Main:AddToggle({
            Name = "Auto Pirate Raid",
            Description = "",
            Default = false,
            Callback = function(autoRaidCastle)
                _G.AutoRaidCastle = autoRaidCastle
            end,
        })

        CastleRaids = v16

        local v17 = tbl.Main:AddToggle({
            Name = "Auto Farm Ectoplasm",
            Description = "",
            Default = false,
            Callback = function(autoEctoplasm)
                _G.AutoEctoplasm = autoEctoplasm
            end,
        })

        Ecto = v17
        tbl.Main:AddSection("Chest")

        local v18 = tbl.Main:AddToggle({
            Name = "Auto Farm Chest",
            Description = "",
            Default = false,
            Callback = function(autoFarmChest)
                _G.AutoFarmChest = autoFarmChest
            end,
        })

        ChestTW = v18

        local v19 = tbl.Main:AddToggle({
            Name = "Auto Chest Bypass",
            Description = "",
            Default = false,
            Callback = function(autoChestBP)
                _G.AutoChestBP = autoChestBP

                if autoChestBP then
                    local localPlayer = game:GetService("Players").LocalPlayer
                    local flag = false
                    local tbl2 = {}
                    local flag2 = true

                    local function fn()
                        if not localPlayer.Character then
                            localPlayer.CharacterAdded:Wait()
                        end

                        localPlayer.Character:WaitForChild("HumanoidRootPart")
                        return localPlayer.Character
                    end

                    local function fn2()
                        if flag2 then
                            flag2 = false

                            for k, descendant in pairs(game:GetDescendants()) do
                                if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
                                    table.insert(tbl2, descendant)
                                end
                            end
                        end

                        local tbl3 = {}

                        for k, v19 in pairs(tbl2) do
                            if v19:FindFirstChild("TouchInterest") then
                                table.insert(tbl3, v19)
                            end
                        end

                        local lowerTorso = fn().LowerTorso

                        table.sort(tbl3, function(arg, arg2)
                            local flag3 = (lowerTorso.Position - arg.Position).Magnitude < (lowerTorso.Position - arg2.Position).Magnitude
                            return flag3
                        end)

                        return tbl3
                    end

                    local function fn3()
                        if flag then
                            return
                        end
                        flag = true

                        task.spawn(function()
                            while _G.AutoChestBP and localPlayer.Character and localPlayer.Character.Parent do
                                local v19 = fn2()

                                if #v19 > 0 then
                                    fn().HumanoidRootPart.CFrame = v19[1].CFrame
                                end

                                task.wait(0.1)
                            end

                            flag = false
                        end)
                    end

                    localPlayer.CharacterAdded:Connect(function()
                        fn()
                        task.wait(0.5)

                        if _G.AutoChestBP then
                            fn3()
                        end
                    end)

                    fn3()
                end
            end,
        })

        ChestBP = v19

        local v20 = tbl.Main:AddToggle({
            Name = "Stop Farm for FOD & Chalice",
            Description = "",
            Default = true,
            Callback = function(stopWhenChalice)
                _G.StopWhenChalice = stopWhenChalice
            end,
        })

        StopI = v20
        tbl.Main:AddSection("Berry")

        local v21 = tbl.Main:AddToggle({
            Name = "Auto Farm Berry",
            Description = "",
            Default = false,
            Callback = function(autoBerry)
                _G.AutoBerry = autoBerry
            end,
        })

        Berry = v21

        local v22 = tbl.Main:AddToggle({
            Name = "Auto Farm Berry + Hop",
            Description = "",
            Default = false,
            Callback = function(autoBerryH)
                _G.AutoBerryH = autoBerryH
            end,
        })

        BerryH = v22
        tbl.Main:AddSection("Farm Mob")

        if World1 then
            tbl.Main:AddDropdown({
                Name = "Select Mob",
                Default = Bandit,
                Options = {
                    "Bandit",
                    "Monkey",
                    "Gorilla",
                    "Pirate",
                    "Brute",
                    "Desert Bandit",
                    "Desert Officer",
                    "Snow Bandit",
                    "Snowman",
                    "Chief Petty Officer",
                    "Sky Bandit",
                    "Dark Master",
                    "Toga Warrior",
                    "Gladiator",
                    "Military Soldier",
                    "Military Spy",
                    "Fishman Warrior",
                    "Fishman Commando",
                    "God's Guard",
                    "Shanda",
                    "Royal Squad",
                    "Royal Soldier",
                    "Galley Pirate",
                    "Galley Captain",
                },
                Callback = function(selectMob)
                    getgenv().SelectMob = selectMob
                end,
            })
        end

        if World2 then
            tbl.Main:AddDropdown({
                Name = "Select Mob",
                Default = Raider,
                Options = {
                    "Raider",
                    "Mercenary",
                    "Swan Pirate",
                    "Factory Staff",
                    "Marine Lieutenant",
                    "Marine Captain",
                    "Zombie",
                    "Vampire",
                    "Snow Trooper",
                    "Winter Warrior",
                    "Lab Subordinate",
                    "Horned Warrior",
                    "Magma Ninja",
                    "Lava Pirate",
                    "Ship Deckhand",
                    "Ship Engineer",
                    "Ship Steward",
                    "Ship Officer",
                    "Arctic Warrior",
                    "Snow Lurker",
                    "Sea Soldier",
                    "Water Fighter",
                },
                Callback = function(selectMob)
                    getgenv().SelectMob = selectMob
                end,
            })
        end

        if World3 then
            tbl.Main:AddDropdown({
                Name = "Select Mob",
                Options = {
                    "Pirate Millionaire",
                    "Dragon Crew Warrior",
                    "Dragon Crew Archer",
                    "Female Islander",
                    "Giant Islander",
                    "Marine Commodore",
                    "Marine Rear Admiral",
                    "Fishman Raider",
                    "Fishman Captain",
                    "Forest Pirate",
                    "Mythological Pirate",
                    "Jungle Pirate",
                    "Musketeer Pirate",
                    "Reborn Skeleton",
                    "Living Zombie",
                    "Demonic Soul",
                    "Posessed Mummy",
                    "Peanut Scout",
                    "Peanut President",
                    "Ice Cream Chef",
                    "Ice Cream Commander",
                    "Cookie Crafter",
                    "Cake Guard",
                    "Baking Staff",
                    "Head Baker",
                    "Cocoa Warrior",
                    "Chocolate Bar Battler",
                    "Sweet Thief",
                    "Candy Rebel",
                    "Candy Pirate",
                    "Snow Demon",
                    "Isle Outlaw",
                    "Island Boy",
                    "Sun-kissed Warrior",
                    "Isle Champion",
                },
                Callback = function(selectMob)
                    getgenv().SelectMob = selectMob
                end,
            })
        end

        tbl.Main:AddToggle({
            Name = "Auto Farm Mob",
            Default = false,
            Callback = function(autoKillMob)
                _G.AutoKillMob = autoKillMob
            end,
        })

        tbl.Main:AddSection("Farm Island")

        tbl.Main:AddDropdown({
            Name = "Select Island",
            Options = (function()
                local tbl2 = {}
                local v23 = pairs
                local island = Core.Island
                local tbl3 = island or {}

                for k in v23(tbl3) do
                    table.insert(tbl2, k)
                end

                table.sort(tbl2)
                return tbl2
            end)(),
            Callback = function(selectIsland)
                _G.SelectIsland = selectIsland
            end,
        })

        rfSubmarineWorkerSpeak = Core.Island

        tbl.Main:AddToggle({
            Name = "Auto Farm Island",
            Default = false,
            Callback = function(autoFarmIsland)
                _G.AutoFarmIsland = autoFarmIsland
            end,
        })

        tbl.Main:AddSection("Elite Hunter")
        local v23 = tbl.Main:AddParagraph("Elite Hunter", "Status: ❌ | Killed: 0")

        spawn(function()
            while wait(1) do
                local diablo = game:GetService("ReplicatedStorage"):FindFirstChild("Diablo")
                local str7 = (diablo or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "✅" or "❌"

                local ok, result = pcall(function()
                    return replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
                end)

                local v24 = tostring
                local n = ok and result or 0
                local v25 = v24(n)
                v23:SetDesc("Status: " .. str7 .. " | Killed: " .. v25)
            end
        end)

        local v24 = tbl.Main:AddToggle({
            Name = "Auto Farm Elite Hunter",
            Description = "",
            Default = false,
            Callback = function(farmEliteHunt)
                _G.FarmEliteHunt = farmEliteHunt
            end,
        })

        EliteQ = v24

        local v25 = tbl.Main:AddToggle({
            Name = "Auto Farm Elite Hunter + Hop",
            Description = "",
            Default = false,
            Callback = function(farmEliteH)
                _G.FarmEliteH = farmEliteH
            end,
        })

        EliteH = v25
        tbl.Main:AddSection("Rip Indra")

        tbl.Main:AddToggle({
            Name = "Auto Farm Rip Indra",
            Description = "",
            Default = false,
            Callback = function(autoRipIngay)
                _G.AutoRipIngay = autoRipIngay
            end,
        })

        tbl.Main:AddToggle({
            Name = "Auto Unlocked Haki",
            Description = "",
            Default = false,
            Callback = function(autoUnHaki)
                _G.AutoUnHaki = autoUnHaki
            end,
        })

        tbl.Main:AddSection("Cake Prince")
        local v26 = tbl.Main:AddParagraph("Cake Princes", "")

        spawn(function()
            while wait(0.2) do
                pcall(function()
                    local v27 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

                    if v27 then
                        local setDesc = v26.SetDesc
                        local n = 500 - tonumber(v27)
                        local killed = n or 0
                        setDesc(v26, "Killed : " .. killed)
                    end
                end)
            end
        end)

        local v27 = tbl.Main:AddToggle({
            Name = "Auto Farm Cake Prince",
            Description = "",
            Default = false,
            Callback = function(autoCakePrince)
                _G.Auto_Cake_Prince = autoCakePrince
            end,
        })

        Cake = v27

        local v28 = tbl.Main:AddToggle({
            Name = "Accept Quests",
            Description = "",
            Default = false,
            Callback = function(acceptQuestC)
                _G.AcceptQuestC = acceptQuestC
            end,
        })

        CakeQ = v28

        local v29 = tbl.Main:AddToggle({
            Name = "Auto Summon Cake Prince",
            Description = "",
            Default = false,
            Callback = function(autoSpawnCP)
                _G.AutoSpawnCP = autoSpawnCP
            end,
        })

        CakeSM = v29

        tbl.Main:AddToggle({
            Name = "Auto Farm Dough King",
            Default = false,
            Callback = function(autoAttackDoughKing)
                _G.AutoAttackDoughKing = autoAttackDoughKing
            end,
        })

        tbl.Main:AddToggle({
            Name = "Auto Farm Dough King Fully",
            Default = false,
            Callback = function(autoDoughKing)
                _G.AutoDoughKing = autoDoughKing
            end,
        })

        tbl.Main:AddToggle({
            Name = "Auto Farm Dough King + Hop",
            Default = false,
            Callback = function(autoHopDough)
                _G.AutoHop_Dough = autoHopDough
            end,
        })

        tbl.Main:AddSection("Bone")
        local Bones = tbl.Main:AddParagraph("Bones", "")

        spawn(function()
            while wait(1) do
                pcall(function()
                    local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
                    Bones:SetDesc("Bones : " .. tostring(response))
                end)
            end
        end)

        tbl.Main:AddToggle({
            Name = "Auto Farm Bone",
            Description = "",
            Default = false,
            Callback = function(autoFarmBone)
                _G.AutoFarm_Bone = autoFarmBone
            end,
        })

        local v30 = tbl.Main:AddToggle({
            Name = "Accept Quests",
            Description = "",
            Default = false,
            Callback = function(acceptQuestB)
                _G.AcceptQuestB = acceptQuestB
            end,
        })

        BoneQ = v30

        local v31 = tbl.Main:AddToggle({
            Name = "Auto Random Bones",
            Description = "",
            Default = false,
            Callback = function(autoRandomBone)
                _G.Auto_Random_Bone = autoRandomBone
            end,
        })

        RanBone = v31

        tbl.Main:AddToggle({
            Name = "Auto Soul Reaper",
            Description = "",
            Default = false,
            Callback = function(autoHytHallow)
                _G.AutoHytHallow = autoHytHallow
            end,
        })

        local v32 = tbl.Main:AddToggle({
            Name = "Auto Try Luck Gravestone",
            Description = "",
            Default = false,
            Callback = function(tryLucky)
                _G.TryLucky = tryLucky
            end,
        })

        Lucky = v32

        local v33 = tbl.Main:AddToggle({
            Name = "Auto Pray Gravestone",
            Description = "",
            Default = false,
            Callback = function(praying)
                _G.Praying = praying
            end,
        })

        Pray = v33
        tbl.Main:AddSection("Tyrant of the Skies")
        local v34 = tbl.Main:AddParagraph("Boss Spawn", "")

        spawn(function()
            pcall(function()
                while wait(1) do
                    if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                        v34:SetDesc("✅")
                    else
                        v34:SetDesc("❌")
                    end
                end
            end)
        end)

        local v35 = tbl.Main:AddParagraph("Check Status Eyes", "")

        task.spawn(function()
            local flag = false

            while task.wait(1) do
                local ok, result, result2 = pcall(Check_Eye)

                if ok then
                    v35:SetDesc("Eyes: " .. result .. "/4")

                    if result2 and not flag then
                        flag = true
                    elseif not result2 then
                        flag = false
                    end
                end
            end
        end)

        local v36 = tbl.Main:AddToggle({
            Name = "Auto Farm Tyrant of the Skies",
            Description = "",
            Default = false,
            Callback = function(farmTyrant)
                _G.FarmTyrant = farmTyrant
            end,
        })

        FarmTyrant = v36

        local v37 = tbl.Main:AddToggle({
            Name = "Auto Summon Tyrant of the Skies",
            Description = "",
            Default = false,
            Callback = function(farmPhaBinh)
                _G.FarmPhaBinh = farmPhaBinh
            end,
        })

        FarmPhaBinh = v37
        tbl.Main:AddSection("Material")

        local v38 = tbl.Main:AddDropdown({
            Name = "Select Material",
            Description = "",
            Options = MaterialList,
            Callback = function(selectMaterial)
                getgenv().SelectMaterial = selectMaterial
            end,
        })

        Test = v38

        local v39 = tbl.Main:AddToggle({
            Name = "Auto Farm Material",
            Description = "",
            Default = false,
            Callback = function(autoMaterial)
                getgenv().AutoMaterial = autoMaterial
            end,
        })

        Toggle = v39
        tbl.Main:AddSection("Boss")

        local v40 = tbl.Main:AddDropdown({
            Name = "Select Boss",
            Description = "",
            Options = BossList,
            Callback = function(findBoss)
                _G.FindBoss = findBoss
            end,
        })

        BossDropdown = v40

        local v41 = tbl.Main:AddToggle({
            Name = "Auto Farm Boss",
            Description = "",
            Default = false,
            Callback = function(farmBoss)
                _G.FarmBoss = farmBoss
            end,
        })

        FarmBoss = v41

        local v42 = tbl.Main:AddToggle({
            Name = "Accept Quests",
            Description = "",
            Default = true,
            Callback = function(acceptQuestBoss)
                _G.AcceptQuestBoss = acceptQuestBoss
            end,
        })

        BossQ = v42

        local v43 = tbl.Main:AddToggle({
            Name = "Auto Farm All Boss",
            Default = false,
            Callback = function(autoFarmAllBoss)
                _G.AutoFarmAllBoss = autoFarmAllBoss
            end,
        })

        FarmAllBoss = v43
        tbl.Main:AddSection("Mastery")

        tbl.Main:AddDropdown({
            Name = "Choose Island",
            Description = "",
            Options = {"Cake", "Bone"},
            Default = Bone,
            Callback = function(arg)
                SelectIsland = arg
            end,
        })

        tbl.Main:AddSlider({
            Title = "NPC Health % Switch to Weapon",
            Description = "Switches to mastery weapon moves when NPC HP drops below this percent",
            Min = 10,
            Max = 95,
            Default = 70,
            Callback = function(masteryHealthPct)
                _G.MasteryHealthPct = masteryHealthPct
            end,
        })

        tbl.Main:AddDropdown({
            Name = "Select Skills",
            Description = "Select which skills to spam (locked skills are auto-skipped)",
            Options = {"Z", "X", "C", "V", "F", "Y"},
            Default = {"Z", "X", "C", "V", "F"},
            MultiSelect = true,
            Callback = function(selectedMasterySkills)
                _G.SelectedMasterySkills = selectedMasterySkills
            end,
        })

        tbl.Main:AddToggle({
            Name = "Auto Mastery Fruits",
            Description = "",
            Default = false,
            Callback = function(farmMasteryDev)
                _G.FarmMastery_Dev = farmMasteryDev
            end,
        })

        tbl.Main:AddToggle({
            Name = "Auto Mastery Gun",
            Description = "",
            Default = false,
            Callback = function(farmMasteryG)
                _G.FarmMastery_G = farmMasteryG
            end,
        })

        tbl.Main:AddToggle({
            Name = "Auto Mastery All Sword",
            Description = "",
            Default = false,
            Callback = function(farmMasteryS)
                _G.FarmMastery_S = farmMasteryS
            end,
        })

        tbl.Settings:AddSection("Setting")

        local v44 = tbl.Settings:AddToggle({
            Name = "Fast Attack",
            Description = "",
            Default = true,
            Callback = function(seriality)
                _G.Seriality = seriality
            end,
        })

        Initialize = v44

        local v45 = tbl.Settings:AddToggle({
            Name = "Bring Mobs",
            Description = "",
            Default = true,
            Callback = function(arg)
                _B = arg
            end,
        })

        Bringmob = v45

        tbl.Settings:AddToggle({
            Name = "Auto Hop Server with time",
            Default = false,
            Callback = function(autoHopServer)
                _G.AutoHopServer = autoHopServer

                if not autoHopServer then
                    _G.HopTimer = nil
                end
            end,
        })

        tbl.Settings:AddSlider({
            Name = "Hop Delay (Minutes)",
            Min = 5,
            Max = 120,
            Default = 30,
            Increment = 1,
            Callback = function(arg)
                _G.HopDelay = arg * 60
            end,
        })

        tbl.Settings:AddToggle({
            Name = "Auto Set Spawn Point",
            Default = false,
            Callback = function(set)
                getgenv().Set = set

                if set then
                    pcall(function()
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
                    end)
                end
            end,
        })

        local v46 = tbl.Settings:AddToggle({
            Name = "Auto Turn on Buso",
            Description = "",
            Default = true,
            Callback = function(arg)
                Boud = arg
            end,
        })

        BusuAura = v46

        tbl.Settings:AddToggle({
            Name = "Auto Haki Observation",
            Default = false,
            Callback = function(observation)
                getgenv().Observation = observation
            end,
        })

        local v47 = tbl.Settings:AddToggle({
            Name = "Auto Turn on Race V3",
            Description = "",
            Default = false,
            Flag = "AutoTurnonRaceV3",
            Callback = function(raceClickAutov3)
                _G.RaceClickAutov3 = raceClickAutov3
            end,
        })

        RaceV3Aura = v47

        local v48 = tbl.Settings:AddToggle({
            Name = "Auto Turn on Race V4",
            Description = "",
            Default = false,
            Callback = function(raceClickAutov4)
                _G.RaceClickAutov4 = raceClickAutov4
            end,
        })

        RaceV4Aura = v48

        local v49 = tbl.Settings:AddToggle({
            Name = "Auto Turn on Spin  xyz",
            Description = "",
            Default = false,
            Callback = function(arg)
                RandomCFrame = arg
            end,
        })

        RandomAround = v49

        local v50 = tbl.Settings:AddToggle({
            Name = "Safe Mode",
            Description = "",
            Default = false,
            Callback = function(safemode)
                _G.Safemode = safemode
            end,
        })

        SafeModes = v50

        local v51 = tbl.Settings:AddToggle({
            Name = "Remove Hit VFX",
            Description = "Removes slash and sword visual effects for better visibility",
            Default = false,
            Callback = function(destroyHit)
                _G.DestroyHit = destroyHit
            end,
        })

        DisableHitVFX = v51
        rfSubmarineWorkerSpeak = {"SlashHit", "CurvedRing", "SwordSlash", "SlashTail"}

        local v52 = tbl.Settings:AddToggle({
            Name = "Remove Death & Respawned VFX",
            Description = "",
            Default = false,
            Callback = function(arg)
                RDeath = arg
            end,
        })

        RmvVFX = v52

        local v53 = tbl.Settings:AddToggle({
            Name = "Disable Notify",
            Description = "",
            Default = false,
            Callback = function(arg)
                RemoveDamage = arg
            end,
        })

        DisblesNotify = v53

        tbl.Settings:AddToggle({
            Name = "Anti AFK",
            Default = true,
            Callback = function(arg)
                if arg then
                    local VirtualUser = game:GetService("VirtualUser")

                    repeat
                        wait()
                    until game:IsLoaded()

                    game:GetService("Players").LocalPlayer.Idled:Connect(function()
                        VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                        wait(1)
                        VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    end)
                end
            end,
        })

        tbl.Settings:AddToggle({
            Name = "Auto Anti - Admin Join Server",
            Description = "",
            Default = true,
            Callback = function(hopServerAdmin)
                getgenv().HopServerAdmin = hopServerAdmin
            end,
        })

        tbl.Settings:AddToggle({
            Name = "No Clip",
            Default = false,
            Callback = function(noClip)
                getgenv().NoClip = noClip
            end,
        })

        tbl.Fish:AddSection("Fishing")

        tbl.Fish:AddDropdown({
            Name = "Select Fishing Rod",
            Description = "",
            Options = {
                "Fishing Rod",
                "Gold Rod",
                "Shark Rod",
                "Shell Rod",
                "Treasure Rod",
            },
            Default = "Fishing Rod",
            Callback = function(selectedRod)
                _G.SelectedRod = selectedRod
            end,
        })

        local v54 = tbl.Fish:AddDropdown({
            Name = "Select Bait",
            Description = "",
            Options = {
                "Basic Bait",
                "Kelp Bait",
                "Good Bait",
                "Abyssal Bait",
                "Frozen Bait",
                "Epic Bait",
                "Carnivore Bait",
            },
            Default = "Basic Bait",
            Callback = function(selectedBait)
                _G.SelectedBait = selectedBait

                if _G.AutoBuyBait then
                    pcall(function()
                        Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
                    end)
                end
            end,
        })

        BaitDropdown = v54

        local v55 = tbl.Fish:AddToggle({
            Name = "Auto Buy Bait",
            Description = "",
            Default = false,
            Callback = function(autoBuyBait)
                _G.AutoBuyBait = autoBuyBait

                if autoBuyBait then
                    pcall(function()
                        Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
                    end)
                end
            end,
        })

        BuyBaitToggle = v55

        local v56 = tbl.Fish:AddToggle({
            Name = "Auto Fishing",
            Description = "",
            Default = false,
            Callback = function(autoFishing)
                _G.AutoFishing = autoFishing
            end,
        })

        FishingToggle = v56

        local v57 = tbl.Fish:AddToggle({
            Name = "Auto Sell Fish",
            Description = "",
            Default = false,
            Callback = function(autoSellFish)
                _G.AutoSellFish = autoSellFish

                if autoSellFish then
                    pcall(function()
                        Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
                    end)
                end
            end,
        })

        SellFishToggle = v57

        local v58 = tbl.Fish:AddToggle({
            Name = "Auto Quest Fishing",
            Description = "",
            Default = false,
            Callback = function(autoFishingQuest)
                _G.AutoFishingQuest = autoFishingQuest
            end,
        })

        FishingQ = v58

        local v59 = tbl.Fish:AddToggle({
            Name = "Auto Complete Quest",
            Description = "",
            Default = false,
            Callback = function(autoQuestComplete)
                _G.AutoQuestComplete = autoQuestComplete

                if autoQuestComplete then
                    pcall(function()
                        Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
                    end)
                end
            end,
        })

        QuestToggle = v59

        local v60 = tbl.Fish:AddToggle({
            Name = "Auto Spam Skill Z",
            Description = "",
            Default = false,
            Callback = function(autoSkillZ)
                _G.AutoSkillZ = autoSkillZ
            end,
        })

        SpamSkillZ = v60

        local v61 = tbl.Quests:AddToggle({
            Name = "Auto Quest Sea 2",
            Description = "",
            Default = false,
            Callback = function(travelDres)
                _G.TravelDres = travelDres
            end,
        })

        TravelDress = v61

        local v62 = tbl.Quests:AddToggle({
            Name = "Auto Quest Sea 3",
            Description = "",
            Default = false,
            Callback = function(autoZou)
                _G.AutoZou = autoZou
            end,
        })

        Zou = v62
        tbl.Quests:AddSection("Tushita + Yama")

        local v63 = tbl.Quests:AddToggle({
            Name = "Auto Tushita Sword",
            Description = "",
            Default = false,
            Callback = function(autoTushita)
                _G.Auto_Tushita = autoTushita
            end,
        })

        Q = v63

        local v64 = tbl.Quests:AddToggle({
            Name = "Auto Yama Sword",
            Description = "",
            Default = false,
            Callback = function(autoYama)
                _G.Auto_Yama = autoYama
            end,
        })

        Q = v64
        tbl.Quests:AddSection("Skull Guitar")
        local v65 = tbl.Quests:AddParagraph("Skull Guitar Quests", "")

        spawn(function()
            while wait(0.2) do
                pcall(function()
                    if Quest1 == true then
                        v65:SetDesc("Quest Number : Quest1")
                    elseif Quest2 == true then
                        v65:SetDesc("Quest Number : Quest2")
                    elseif Quest3 == true then
                        v65:SetDesc("Quest Number : Quest3")
                    elseif Quest4 == true then
                        v65:SetDesc("Quest Number : Quest4")
                    elseif GetWP("Skull Guitar") then
                        v65:SetDesc("Quest Number : Collect!!")
                    else
                        v65:SetDesc("Quest Number : No Quest!!")
                    end
                end)
            end
        end)

        tbl.Quests:AddToggle({
            Name = "Auto Skull Guitar",
            Description = "",
            Default = false,
            Callback = function(autoSoulGuitar)
                _G.Auto_Soul_Guitar = autoSoulGuitar
            end,
        })

        tbl.Quests:AddToggle({
            Name = "Auto Farm Material Skull Guitar",
            Description = "",
            Default = false,
            Callback = function(autoMatSoul)
                _G.AutoMatSoul = autoMatSoul
            end,
        })

        tbl.Quests:AddSection("Cursed Dual Katana")
        local v66 = tbl.Quests:AddParagraph("Number Cursed Dual Katana quests", "Quest Numbers :")

        spawn(function()
            while wait(0.2) do
                if QuestYama_1 == true then
                    v66:SetDesc("Quest Numbers : yama quest 1")
                elseif QuestYama_2 == true then
                    v66:SetDesc("Quest Numbers : yama quest 2")
                elseif QuestYama_3 == true then
                    v66:SetDesc("Quest Numbers : yama quest 3")
                elseif QuestTushita_1 == true then
                    v66:SetDesc("Quest Numbers : tushita quest 1")
                elseif QuestTushita_2 == true then
                    v66:SetDesc("Quest Numbers : tushita quest 2")
                elseif GetWP("Cursed Dual Katana") then
                    v66:SetDesc("Quest Numbers : CDK done!!")
                end
            end
        end)

        local v67 = tbl.Quests:AddToggle({
            Name = "Auto Get CDK Last Quest",
            Description = "",
            Default = false,
            Callback = function(cdk)
                _G.CDK = cdk
            end,
        })

        Q = v67

        local v68 = tbl.Quests:AddToggle({
            Name = "Auto Yama CDK",
            Description = "",
            Default = false,
            Callback = function(cdkYm)
                _G.CDK_YM = cdkYm
            end,
        })

        Q = v68

        local v69 = tbl.Quests:AddToggle({
            Name = "Auto Tushita CDK",
            Description = "",
            Default = false,
            Callback = function(cdkTs)
                _G.CDK_TS = cdkTs
            end,
        })

        Q = v69
        tbl.Quests:AddSection("True Triple Katana")

        tbl.Quests:AddButton({
            Name = "Buy Legendary Sword",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
                replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
                replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
            end,
        })

        tbl.Quests:AddButton({
            Name = "Buy True Triple Katana Sword",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
            end,
        })

        local v70 = tbl.Quests:AddToggle({
            Name = "Tween to Legendary Sword Dealer",
            Description = "",
            Default = false,
            Callback = function(tpLgS)
                _G.Tp_LgS = tpLgS
            end,
        })

        Q = v70
        tbl.Quests:AddSection("Rengoku")

        local v71 = tbl.Quests:AddToggle({
            Name = "Auto Rengoku Sword",
            Description = "",
            Default = false,
            Callback = function(iceBossRen)
                _G.IceBossRen = iceBossRen
            end,
        })

        Q = v71

        local v72 = tbl.Quests:AddToggle({
            Name = "Auto Key Rengoku",
            Description = "",
            Default = false,
            Callback = function(keysRen)
                _G.KeysRen = keysRen
            end,
        })

        Q = v72
        tbl.Quests:AddSection("Sword")

        local v73 = tbl.Quests:AddToggle({
            Name = "Auto Pole V1",
            Description = "",
            Default = false,
            Callback = function(autoPole)
                _G.AutoPole = autoPole
            end,
        })

        Q = v73

        local v74 = tbl.Quests:AddToggle({
            Name = "Auto Pole V2",
            Description = "",
            Default = false,
            Callback = function(autoPoleV2)
                _G.AutoPoleV2 = autoPoleV2
            end,
        })

        Q = v74

        tbl.Quests:AddToggle({
            Name = "Auto Saw Sword",
            Description = "",
            Default = false,
            Callback = function(autoSaw)
                _G.AutoSaw = autoSaw
            end,
        })

        local v75 = tbl.Quests:AddToggle({
            Name = "Auto Saber Sword",
            Description = "",
            Default = false,
            Callback = function(autoSaber)
                _G.AutoSaber = autoSaber
            end,
        })

        Q = v75

        local v76 = tbl.Quests:AddToggle({
            Name = "Auto Warden Sword",
            Description = "",
            Default = false,
            Callback = function(wardenBoss)
                _G.WardenBoss = wardenBoss
            end,
        })

        Q = v76

        local v77 = tbl.Quests:AddToggle({
            Name = "Auto Long Sword",
            Description = "",
            Default = false,
            Callback = function(longsWord)
                _G.LongsWord = longsWord
            end,
        })

        Q = v77

        local v78 = tbl.Quests:AddToggle({
            Name = "Auto Canvendish Sword",
            Description = "",
            Default = false,
            Callback = function(autoCavender)
                _G.Auto_Cavender = autoCavender
            end,
        })

        Q = v78

        local v79 = tbl.Quests:AddToggle({
            Name = "Auto Twin Hooks",
            Description = "",
            Default = false,
            Callback = function(twinHook)
                _G.TwinHook = twinHook
            end,
        })

        Q = v79

        local v80 = tbl.Quests:AddToggle({
            Name = "Auto Bigmom",
            Description = "",
            Default = false,
            Callback = function(autoBigmom)
                _G.AutoBigmom = autoBigmom
            end,
        })

        Q = v80

        local v81 = tbl.Quests:AddToggle({
            Name = "Auto Midnight Blade",
            Description = "",
            Default = false,
            Callback = function(autoEcBoss)
                _G.AutoEcBoss = autoEcBoss
            end,
        })

        Q = v81

        local v82 = tbl.Quests:AddToggle({
            Name = "Auto Black Spikey",
            Description = "",
            Default = false,
            Callback = function(blackSpikey)
                _G.BlackSpikey = blackSpikey
            end,
        })

        Q = v82

        local v83 = tbl.Quests:AddToggle({
            Name = "Auto Dragon Trident",
            Description = "",
            Default = false,
            Callback = function(autoTridentW2)
                _G.AutoTridentW2 = autoTridentW2
            end,
        })

        Q = v83

        local v84 = tbl.Quests:AddToggle({
            Name = "Auto Bisento V2",
            Description = "",
            Default = false,
            Callback = function(greybeard)
                _G.Greybeard = greybeard
            end,
        })

        Q = v84

        local v85 = tbl.Quests:AddToggle({
            Name = "Auto Dark Blade V3",
            Description = "",
            Default = false,
            Callback = function(darkBladev3)
                _G.DarkBladev3 = darkBladev3
            end,
        })

        Q = v85
        tbl.Quests:AddSection("Accessories")

        local v86 = tbl.Quests:AddToggle({
            Name = "Auto Usoap's Hat",
            Description = "",
            Default = false,
            Callback = function(autoGetUsoap)
                _G.AutoGetUsoap = autoGetUsoap
            end,
        })

        Q = v86

        local v87 = tbl.Quests:AddToggle({
            Name = "Auto Marine Coat",
            Description = "",
            Default = false,
            Callback = function(marinesCoat)
                _G.MarinesCoat = marinesCoat
            end,
        })

        Q = v87

        local v88 = tbl.Quests:AddToggle({
            Name = "Auto Swan Coat",
            Description = "",
            Default = false,
            Callback = function(swanCoat)
                _G.SwanCoat = swanCoat
            end,
        })

        Q = v88

        local v89 = tbl.Quests:AddToggle({
            Name = "Auto Swan Glasses",
            Description = "",
            Default = false,
            Callback = function(autoSwanGG)
                _G.Auto_SwanGG = autoSwanGG
            end,
        })

        Q = v89

        local v90 = tbl.Quests:AddToggle({
            Name = "Auto Lei Accessory",
            Description = "",
            Default = false,
            Callback = function(autoKilo)
                _G.AutoKilo = autoKilo
            end,
        })

        Q = v90
        tbl.Quests:AddSection("Gun")

        local v91 = tbl.Quests:AddToggle({
            Name = "Auto Serpent Bow",
            Description = "",
            Default = false,
            Callback = function(autoSerpentBow)
                _G.AutoSerpentBow = autoSerpentBow
            end,
        })

        Q = v91
        tbl.Quests:AddSection("Other")

        local v92 = tbl.Quests:AddToggle({
            Name = "Auto Cybrog",
            Description = "",
            Default = false,
            Callback = function(autoColShad)
                _G.AutoColShad = autoColShad
            end,
        })

        Q = v92

        local v93 = tbl.Quests:AddToggle({
            Name = "Auto Darkbeard",
            Description = "",
            Default = false,
            Callback = function(autoDefDarkCoat)
                _G.Auto_Def_DarkCoat = autoDefDarkCoat
            end,
        })

        Q = v93

        local v94 = tbl.Quests:AddToggle({
            Name = "Auto Unlocked DonSwan",
            Description = "",
            Default = false,
            Callback = function(autoDonAcces)
                _G.Auto_DonAcces = autoDonAcces
            end,
        })

        Q = v94

        local v95 = tbl.Quests:AddToggle({
            Name = "Auto Done Bartilo Quest",
            Description = "",
            Default = false,
            Callback = function(bartiloQuest)
                _G.Bartilo_Quest = bartiloQuest
            end,
        })

        Bartilo = v95

        local v96 = tbl.Quests:AddToggle({
            Name = "Auto Done Citizen Quest",
            Description = "",
            Default = false,
            Callback = function(citizenQuest)
                _G.CitizenQuest = citizenQuest
            end,
        })

        CitizenQ = v96

        local v97 = tbl.Quests:AddToggle({
            Name = "Auto Training Dummy",
            Description = "",
            Default = false,
            Callback = function(dummyMan)
                _G.DummyMan = dummyMan
            end,
        })

        Q = v97
        tbl.Quests:AddSection("Haki Color")

        tbl.Quests:AddButton({
            Name = "Buy Buso Colors",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
            end,
        })

        local v98 = tbl.Quests:AddToggle({
            Name = "Auto Rainbow Haki",
            Description = "",
            Default = false,
            Callback = function(autoRainbowHaki)
                _G.Auto_Rainbow_Haki = autoRainbowHaki
            end,
        })

        Q = v98

        local v99 = tbl.Quests:AddToggle({
            Name = "Accept Rainbow Haki Quest",
            Description = "",
            Default = false,
            Callback = function(getQFast)
                _G.GetQFast = getQFast
            end,
        })

        Q = v99

        local v100 = tbl.Quests:AddToggle({
            Name = "Auto Teleport Barista Cousin",
            Description = "",
            Default = false,
            Callback = function(tpMasterA)
                _G.Tp_MasterA = tpMasterA
            end,
        })

        Q = v100
        tbl.Quests:AddSection("Observation")

        local v101 = tbl.Quests:AddToggle({
            Name = "Auto Farm Observation",
            Description = "",
            Default = false,
            Callback = function(obsFarm)
                _G.obsFarm = obsFarm
            end,
        })

        Q = v101

        local v102 = tbl.Quests:AddToggle({
            Name = "Auto Observation V2",
            Description = "",
            Default = false,
            Callback = function(autoKenVTWO)
                _G.AutoKenVTWO = autoKenVTWO
            end,
        })

        Q = v102
        tbl.Quests:AddSection("Fighting Style")

        local v103 = tbl.Quests:AddToggle({
            Name = "Auto Superhuman",
            Description = "",
            Default = false,
            Callback = function(autoSuperHuman)
                _G.Auto_SuperHuman = autoSuperHuman
            end,
        })

        SuperHuman = v103

        local v104 = tbl.Quests:AddToggle({
            Name = "Auto DeathStep",
            Description = "",
            Default = false,
            Callback = function(autoDeathStep)
                _G.AutoDeathStep = autoDeathStep
            end,
        })

        DeathStep = v104

        local v105 = tbl.Quests:AddToggle({
            Name = "Auto Sharkman Karate",
            Description = "",
            Default = false,
            Callback = function(autoSharkManKarate)
                _G.Auto_SharkMan_Karate = autoSharkManKarate
            end,
        })

        SharkManV2 = v105

        local v106 = tbl.Quests:AddToggle({
            Name = "Auto ElectricClaw",
            Description = "",
            Default = false,
            Callback = function(autoElectricClaw)
                _G.Auto_Electric_Claw = autoElectricClaw
            end,
        })

        ElectricClaw = v106

        local v107 = tbl.Quests:AddToggle({
            Name = "Auto DragonTalon",
            Description = "",
            Default = false,
            Callback = function(autoDragonTalon)
                _G.AutoDragonTalon = autoDragonTalon
            end,
        })

        DragonTalon = v107

        local v108 = tbl.Quests:AddToggle({
            Name = "Auto Godhuman",
            Description = "",
            Default = false,
            Callback = function(autoGodHuman)
                _G.Auto_God_Human = autoGodHuman
            end,
        })

        Godhuman = v108

        local v109 = tbl.Quests:AddToggle({
            Name = "Auto SanguineArt",
            Description = "",
            Default = false,
            Callback = function(snaguine)
                _G.Snaguine = snaguine
            end,
        })

        SanguineArt = v109

        tbl.SeaEvent:AddButton({
            Name = "Remove Lighting Effect",
            Callback = function()
                game:GetService("Lighting").BaseAtmosphere:Destroy()
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Ship Speed Modifier",
            Default = false,
            Callback = function(speedBoat)
                getgenv().SpeedBoat = speedBoat
            end,
        })

        game:GetService("RunService").RenderStepped:Connect(function()
            if getgenv().SpeedBoat then
                local localPlayer = game:GetService("Players").LocalPlayer

                if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character.Humanoid.Sit then
                    for k, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
                        local vehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat")

                        if vehicleSeat then
                            vehicleSeat.MaxSpeed = SetSpeedBoat
                        end
                    end
                end
            end
        end)

        tbl.SeaEvent:AddSlider({
            Name = "Ship Speed",
            Min = 0,
            Max = 1000,
            Increment = 1,
            Default = 300,
            Callback = function(arg)
                SetSpeedBoat = arg
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Press W",
            Default = false,
            Callback = function(autoPressW)
                getgenv().AutoPressW = autoPressW
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "No Clip Ship",
            Default = false,
            Callback = function(noClipShip)
                getgenv().NoClipShip = noClipShip
            end,
        })

        tbl.SeaEvent:AddSection("Sea Event")

        local v110 = tbl.SeaEvent:AddDropdown({
            Name = "Select Boats",
            Options = ListSeaBoat,
            Callback = function(selectedBoat)
                _G.SelectedBoat = selectedBoat
            end,
        })

        Q = v110

        tbl.SeaEvent:AddButton({
            Name = "Buy Boats",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
            end,
        })

        local v111 = tbl.SeaEvent:AddDropdown({
            Name = "Select Sea Level",
            Options = ListSeaZone,
            Callback = function(dangerSc)
                _G.DangerSc = dangerSc
            end,
        })

        Q = v111

        local v112 = tbl.SeaEvent:AddToggle({
            Name = "Auto Sail Boat",
            Description = "",
            Default = false,
            Callback = function(sailBoats)
                _G.SailBoats = sailBoats
            end,
        })

        Q = v112
        tbl.SeaEvent:AddSection("Sea Event Entity")

        tbl.SeaEvent:AddToggle({
            Name = "Auto Shark",
            Description = "",
            Default = false,
            Callback = function(shark)
                _G.Shark = shark
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Piranha",
            Description = "",
            Default = false,
            Callback = function(piranha)
                _G.Piranha = piranha
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Terror Shark",
            Description = "",
            Default = false,
            Callback = function(terrorShark)
                _G.TerrorShark = terrorShark
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Fish Crew Member",
            Description = "",
            Default = false,
            Callback = function(mobCrew)
                _G.MobCrew = mobCrew
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Haunted Crew Member",
            Description = "",
            Default = false,
            Callback = function(hcm)
                _G.HCM = hcm
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Attack PirateGrandBrigade",
            Description = "",
            Default = false,
            Callback = function(pgb)
                _G.PGB = pgb
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Attack Fish Boat",
            Description = "",
            Default = false,
            Callback = function(fishBoat)
                _G.FishBoat = fishBoat
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Attack Sea Beast",
            Description = "",
            Default = false,
            Callback = function(seaBeast1)
                _G.SeaBeast1 = seaBeast1
            end,
        })

        tbl.SeaEvent:AddSection("Sea Event Crafting")

        tbl.SeaEvent:AddButton({
            Name = "Craft SharkTooth",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "SharkTooth"}))
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Craft TerrorJaw",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "TerrorJaw"}))
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Craft SharkAnchor",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "SharkAnchor"}))
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Craft LeviathanCrown",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanCrown"}))
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Craft LeviathanShield",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanShield"}))
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Craft LeviathanBoat",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanBoat"}))
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Craft LegendaryScroll",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LegendaryScroll"}))
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Craft MythicalScroll",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "MythicalScroll"}))
            end,
        })

        tbl.SeaEvent:AddSection("Kitsune Event")
        local v113 = tbl.SeaEvent:AddParagraph("Kitsune Island Status", "")

        spawn(function()
            while wait(0.2) do
                if not workspace.Map:FindFirstChild("KitsuneIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
                    v113:SetDesc("Kitsune Island : False")
                else
                    v113:SetDesc("Kitsune Island : True")
                end
            end
        end)

        tbl.SeaEvent:AddToggle({
            Name = "Auto Find Kitsune Island",
            Description = "",
            Default = false,
            Callback = function(autofindKitIs)
                _G.AutofindKitIs = autofindKitIs
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Teleport to Shrine Actived",
            Description = "",
            Default = false,
            Callback = function(tweenShrine)
                _G.tweenShrine = tweenShrine
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Collect Azure Ember",
            Description = "",
            Default = false,
            Callback = function(collectEmber)
                _G.Collect_Ember = collectEmber
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Trade Azure Ember",
            Description = "",
            Default = false,
            Callback = function(tradeEmber)
                _G.Trade_Ember = tradeEmber
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Trade Azure Ember",
            Description = "",
            Callback = function()
                replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
            end,
        })

        tbl.SeaEvent:AddButton({
            Name = "Talk with kitsune statue",
            Description = "",
            Callback = function()
                replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
            end,
        })

        tbl.SeaEvent:AddSection("Frozen Dimension")
        local v114 = tbl.SeaEvent:AddParagraph("FrozenDimension Status", "")

        spawn(function()
            pcall(function()
                while wait(0.2) do
                    if workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
                        v114:SetDesc("Frozen Dimension : True")
                    else
                        v114:SetDesc("Frozen Dimension : False")
                    end
                end
            end)
        end)

        local v115 = tbl.SeaEvent:AddParagraph("Spy Status", "")

        spawn(function()
            while wait(0.2) do
                pcall(function()
                    local v116 = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")

                    if v116 then
                        v115:SetDesc("Spy Leviathan : " .. tostring(v116))

                        if tonumber(v116) == 5 then
                            v115:SetDesc("Spy Leviathan : Already Done!!")
                        end
                    end
                end)
            end
        end)

        tbl.SeaEvent:AddButton({
            Name = "Buy Spy",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Teleport Frozen Dimension",
            Description = "",
            Default = false,
            Callback = function(frozenTP)
                _G.FrozenTP = frozenTP
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Drive To Hydra Island",
            Description = "",
            Default = false,
            Callback = function(sailBoatHydra)
                _G.SailBoat_Hydra = sailBoatHydra
            end,
        })

        tbl.SeaEvent:AddToggle({
            Name = "Auto Attack Leviathan",
            Description = "",
            Default = false,
            Callback = function(leviathan1)
                _G.Leviathan1 = leviathan1
            end,
        })

        tbl.Prehistoric:AddSection("Dojo")

        tbl.Prehistoric:AddButton({
            Title = "Teleport To Dragon Dojo",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, -334.9649963378906))
                _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
            end,
        })

        local v116 = tbl.Prehistoric:AddToggle({
            Name = "Auto Dojo Trainer",
            Description = "",
            Default = false,
            Callback = function(dojoo)
                _G.Dojoo = dojoo
            end,
        })

        DojoQ = v116

        local v117 = tbl.Prehistoric:AddToggle({
            Name = "Auto Dragon Hunter",
            Description = "",
            Default = false,
            Callback = function(farmBlazeEM)
                _G.FarmBlazeEM = farmBlazeEM
            end,
        })

        BlazeEM = v117
        tbl.Prehistoric:AddSection("Droco Trial")

        local v118 = tbl.Prehistoric:AddToggle({
            Name = "Tween To Upgrade Droco Trial",
            Description = "",
            Default = false,
            Callback = function(upgDrago)
                _G.UPGDrago = upgDrago
            end,
        })

        Toggle = v118

        local v119 = tbl.Prehistoric:AddToggle({
            Name = "Auto Draco V1",
            Description = "",
            Default = false,
            Callback = function(dragoV1)
                _G.DragoV1 = dragoV1
            end,
        })

        Toggle = v119

        local v120 = tbl.Prehistoric:AddToggle({
            Name = "Auto Draco V2",
            Description = "",
            Default = false,
            Callback = function(autoFireFlowers)
                _G.AutoFireFlowers = autoFireFlowers
            end,
        })

        fireflower = v120

        local v121 = tbl.Prehistoric:AddToggle({
            Name = "Auto Draco V3",
            Description = "",
            Default = false,
            Callback = function(dragoV3)
                _G.DragoV3 = dragoV3
            end,
        })

        Toggle = v121

        local v122 = tbl.Prehistoric:AddToggle({
            Name = "Auto Relic Draco Trial",
            Description = "",
            Default = false,
            Callback = function(relic123)
                _G.Relic123 = relic123
            end,
        })

        Toggle = v122

        local v123 = tbl.Prehistoric:AddToggle({
            Name = "Auto Train Droco v4",
            Description = "",
            Default = false,
            Callback = function(trainDrago)
                _G.TrainDrago = trainDrago
            end,
        })

        Toggle = v123

        local v124 = tbl.Prehistoric:AddToggle({
            Name = "Tween to Droco Trials",
            Description = "",
            Default = false,
            Callback = function(tpDragoPrehis)
                _G.TpDrago_Prehis = tpDragoPrehis
            end,
        })

        dragoTpVolcano = v124

        local v125 = tbl.Prehistoric:AddToggle({
            Name = "Swap Drago Race",
            Description = "",
            Default = false,
            Callback = function(buyDrago)
                _G.BuyDrago = buyDrago
            end,
        })

        bdrago = v125

        local v126 = tbl.Prehistoric:AddToggle({
            Name = "Upgrade Dragon Talon With Uzoth",
            Description = "",
            Default = false,
            Callback = function(dtUzoth)
                _G.DT_Uzoth = dtUzoth
            end,
        })

        UpTalon = v126
        tbl.Prehistoric:AddSection("Volcano Crafting")

        tbl.Prehistoric:AddButton({
            Name = "Craft Dragonheart",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "Dragonheart"}))
            end,
        })

        tbl.Prehistoric:AddButton({
            Name = "Craft Dragonstorm",
            Description = "",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "Dragonstorm"}))
            end,
        })

        tbl.Prehistoric:AddButton({
            Name = "Craft Dino Hood",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "DinoHood"}))
            end,
        })

        tbl.Prehistoric:AddButton({
            Name = "Craft T-Rex Skull",
            Callback = function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "TRexSkull"}))
            end,
        })

        tbl.Prehistoric:AddSection("Prehistoric Island")
        local v127 = tbl.Prehistoric:AddParagraph("Prehistoric Island Status", "")

        spawn(function()
            while wait(0.2) do
                if not workspace.Map:FindFirstChild("PrehistoricIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
                    v127:SetDesc("Prehistoric Island : False")
                else
                    v127:SetDesc("Prehistoric Island : True")
                end
            end
        end)

        tbl.Prehistoric:AddButton({
            Name = "Craft Volcanic Magnet",
            Callback = function()
                game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]:InvokeServer("PossibleHardcode", "Volcanic Magnet")
            end,
        })

        tbl.Prehistoric:AddToggle({
            Name = "Craft Volcanic Magnet",
            Default = false,
            Callback = function(autoCraftVolcanic)
                getgenv().AutoCraftVolcanic = autoCraftVolcanic
            end,
        })

        tbl.Prehistoric:AddToggle({
            Name = "Auto Find Prehistoric Island",
            Description = "",
            Default = false,
            Callback = function(prehisFind)
                _G.Prehis_Find = prehisFind
                PrehisUser.Find = prehisFind
            end,
        })

        tbl.Prehistoric:AddToggle({
            Name = "Auto Start Volcano Event",
            Default = false,
            Callback = function(autoStartPrehistoric)
                _G.AutoStartPrehistoric = autoStartPrehistoric
            end,
        })

        tbl.Prehistoric:AddToggle({
            Name = "Auto Patch Volcano Event",
            Description = "",
            Default = false,
            Callback = function(prehisSkills)
                _G.Prehis_Skills = prehisSkills
                PrehisUser.Skills = prehisSkills
            end,
        })

        local v128 = tbl.Prehistoric:AddToggle({
            Name = "Kill Aura",
            Description = "",
            Default = false,
            Callback = function(killAuraFull)
                _G.KillAuraFull = killAuraFull
            end,
        })

        Kaura = v128

        local v129 = tbl.Prehistoric:AddToggle({
            Name = "Auto Collect Dino Bones",
            Description = "",
            Default = false,
            Callback = function(prehisDb)
                _G.Prehis_DB = prehisDb
            end,
        })

        Vocan = v129

        local v130 = tbl.Prehistoric:AddToggle({
            Name = "Auto Collect Dragon Eggs",
            Description = "",
            Default = false,
            Callback = function(prehisDe)
                _G.Prehis_DE = prehisDe
                PrehisUser.DE = prehisDe
            end,
        })

        Vocan = v130

        local v131 = tbl.Prehistoric:AddToggle({
            Name = "Auto Reset When Complete Volcano",
            Description = "",
            Default = false,
            Callback = function(resetPH)
                _G.ResetPH = resetPH
            end,
        })

        Toggle = v131
        tbl.Race:AddSection("Mirage Island")
        local v132 = tbl.Race:AddParagraph("FullMoon Status", "")
        local v133 = tbl.Race:AddParagraph("Mirage Island Status", "")

        spawn(function()
            while wait(0.2) do
                if not workspace.Map:FindFirstChild("MysticIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
                    v133:SetDesc("Mirage Island : False")
                else
                    v133:SetDesc("Mirage Island : True")
                end
            end
        end)

        spawn(function()
            while wait(0.2) do
                pcall(function()
                    local v134 = Getmoon()

                    if v134 == "http://www.roblox.com/asset/?id=9709135895" then
                        v132:SetDesc("Moon : 0 / 8")
                    elseif v134 == "http://www.roblox.com/asset/?id=9709139597" then
                        v132:SetDesc("Moon : 1 / 8")
                    elseif v134 == "http://www.roblox.com/asset/?id=9709143733" then
                        v132:SetDesc("Moon : 2 / 8")
                    elseif v134 == "http://www.roblox.com/asset/?id=9709149052" then
                        v132:SetDesc("Moon : 3 / 8 [ Next Night ]")
                    elseif v134 == "http://www.roblox.com/asset/?id=9709149431" then
                        v132:SetDesc("Moon : 4 / 8 [ Full Moon ]")
                    elseif v134 == "http://www.roblox.com/asset/?id=9709149680" then
                        v132:SetDesc("Moon : 5 / 8 [ Last Night ]")
                    elseif v134 == "http://www.roblox.com/asset/?id=9709150086" then
                        v132:SetDesc("Moon : 6 / 8")
                    elseif v134 == "http://www.roblox.com/asset/?id=9709150401" then
                        v132:SetDesc("Moon : 7 / 8")
                    end
                end)
            end
        end)

        tbl.Race:AddToggle({
            Name = "Auto Find Mirage Island",
            Description = "",
            Default = false,
            Callback = function(findMirage)
                _G.FindMirage = findMirage
            end,
        })

        tbl.Race:AddToggle({
            Name = "Esp Mirage Island",
            Description = "",
            Value = false,
            Callback = function(arg)
                MirageIslandESP = arg

                if MirageIslandESP then
                    task.spawn(function()
                        while MirageIslandESP do
                            if UpdateIslandMirageESP then
                                UpdateIslandMirageESP()
                            end

                            task.wait(1)
                        end
                    end)
                elseif UpdateIslandMirageESP then
                    UpdateIslandMirageESP()
                end
            end,
        })

        tbl.Race:AddToggle({
            Name = "Auto Tween To Mirage Island",
            Description = "",
            Default = false,
            Callback = function(autoMysticIsland)
                _G.AutoMysticIsland = autoMysticIsland
            end,
        })

        tbl.Race:AddToggle({
            Name = "Auto Tween To Highest Point",
            Description = "",
            Default = false,
            Callback = function(highestMirage)
                _G.HighestMirage = highestMirage
            end,
        })

        tbl.Race:AddToggle({
            Name = "Auto Collect Gear",
            Description = "",
            Default = false,
            Callback = function(tpgear)
                _G.TPGEAR = tpgear
            end,
        })

        tbl.Race:AddToggle({
            Name = "Change Transparency can see",
            Description = "",
            Default = false,
            Callback = function(can)
                _G.can = can
            end,
        })

        tbl.Race:AddToggle({
            Name = "Auto Tween Advanced Fruit Dealer",
            Description = "",
            Default = false,
            Callback = function(addealer)
                _G.Addealer = addealer
            end,
        })

        tbl.Race:AddToggle({
            Name = "Auto Collect Mirage Chest",
            Description = "",
            Default = false,
            Callback = function(farmChestM)
                _G.FarmChestM = farmChestM
            end,
        })

        tbl.Race:AddToggle({
            Name = "Auto Look At Moon",
            Description = "",
            Default = false,
            Callback = function(arg)
                LookM = arg
            end,
        })

        tbl.Race:AddToggle({
            Name = "Look Moon + Auto V3",
            Description = "",
            Default = false,
            Callback = function(arg)
                LookMV3 = arg
            end,
        })

        tbl.Race:AddButton({
            Name = "Talk With Stone",
            Description = "",
            Callback = function()
                replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
                replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
                replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
                replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
            end,
        })

        tbl.Race:AddSection("Races V2 And V3")

        local v134 = tbl.Race:AddToggle({
            Name = "Auto Upgrade Mink",
            Description = "",
            Default = false,
            Callback = function(autoMink)
                _G.Auto_Mink = autoMink
            end,
        })

        RaceMink = v134

        local v135 = tbl.Race:AddToggle({
            Name = "Auto Upgrade Human",
            Description = "",
            Default = false,
            Callback = function(autoHuman)
                _G.Auto_Human = autoHuman
            end,
        })

        RaceHuman = v135

        local v136 = tbl.Race:AddToggle({
            Name = "Auto Upgrade Angel",
            Description = "",
            Default = false,
            Callback = function(autoSkypiea)
                _G.Auto_Skypiea = autoSkypiea
            end,
        })

        RaceSky = v136

        local v137 = tbl.Race:AddToggle({
            Name = "Auto Upgrade FishMan",
            Description = "",
            Default = false,
            Callback = function(autoFish)
                _G.Auto_Fish = autoFish
            end,
        })

        RaceFish = v137
        tbl.Race:AddSection("Trial Race V4")
        local v138 = tbl.Race:AddParagraph("Tiers V4 Status", "")

        spawn(function()
            pcall(function()
                while wait(0.2) do
                    v138:SetDesc("Tiers - V4 :  " .. plr.Data.Race.C.Value)
                end
            end)
        end)

        local v139 = tbl.Race:AddToggle({
            Name = "Auto Pull Lever",
            Description = "",
            Default = false,
            Callback = function(lver)
                _G.Lver = lver
            end,
        })

        PullLv = v139

        local v140 = tbl.Race:AddToggle({
            Name = "Auto Train V4",
            Description = "",
            Default = false,
            Callback = function(acientOne)
                _G.AcientOne = acientOne
            end,
        })

        Train = v140

        tbl.Race:AddButton({
            Name = "Teleport to Temple of Time",
            Description = "",
            Callback = function()
                local localPlayer = game:GetService("Players").LocalPlayer
                local character = localPlayer.Character
                local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart then
                    humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
                end

                if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
                    local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                    if mapStash and mapStash:FindFirstChild("Temple of Time") then
                        mapStash["Temple of Time"].Parent = workspace.Map
                    end
                end
            end,
        })

        tbl.Race:AddButton({
            Name = "Teleport to Ancient One",
            Description = "",
            Callback = function()
                local localPlayer = game:GetService("Players").LocalPlayer
                local character = localPlayer.Character
                local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart then
                    humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
                end

                if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
                    local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                    if mapStash and mapStash:FindFirstChild("Temple of Time") then
                        mapStash["Temple of Time"].Parent = workspace.Map
                    end
                end

                task.wait(2)
                tween(CFrame.new(28981.552734375, 14888.4267578125, -120.245849609375))
            end,
        })

        tbl.Race:AddButton({
            Name = "Teleport to Ancient Clock",
            Description = "",
            Callback = function()
                local localPlayer = game:GetService("Players").LocalPlayer
                local character = localPlayer.Character
                local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
                local cframe = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
                local cframe2 = CFrame.new(29549, 15069, -88)

                if humanoidRootPart then
                    humanoidRootPart.CFrame = cframe
                end

                task.delay(2, function()
                    _tp(cframe2)
                end)

                if not workspace.Map:FindFirstChild("Temple of Time") and World3 then
                    local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                    if mapStash and mapStash:FindFirstChild("Temple of Time") then
                        mapStash["Temple of Time"].Parent = workspace.Map
                    end
                end
            end,
        })

        local v141 = tbl.Race:AddToggle({
            Name = "Auto Teleport to Race Doors",
            Description = "",
            Default = false,
            Callback = function(tpDoor)
                _G.TPDoor = tpDoor
            end,
        })

        Doors = v141

        local v142 = tbl.Race:AddToggle({
            Name = "Auto Complete Trial Race",
            Description = "",
            Default = false,
            Callback = function(completeTrials)
                _G.Complete_Trials = completeTrials
            end,
        })

        Trials = v142

        local v143 = tbl.Race:AddToggle({
            Name = "Auto Kill Player After Trial",
            Description = "",
            Default = false,
            Callback = function(defeating)
                _G.Defeating = defeating
            end,
        })

        AutoKill = v143
        tbl.Esp:AddSection("Stats")

        local v144 = tbl.Esp:AddSlider({
            Name = "Stats Value",
            Description = "",
            Default = 10,
            Min = 0,
            Max = 1000,
            Rounding = 1,
            Callback = function(arg)
                pSats = arg
            end,
        })

        StatusSelect = v144

        local v145 = tbl.Esp:AddToggle({
            Name = "Auto Melee",
            Description = "",
            Default = false,
            Callback = function(autoMelee)
                _G.Auto_Melee = autoMelee
            end,
        })

        StatsUpg = v145

        local v146 = tbl.Esp:AddToggle({
            Name = "Auto Swords",
            Description = "",
            Default = false,
            Callback = function(autoSword)
                _G.Auto_Sword = autoSword
            end,
        })

        StatsUpg = v146

        local v147 = tbl.Esp:AddToggle({
            Name = "Auto Gun",
            Description = "",
            Default = false,
            Callback = function(autoGun)
                _G.Auto_Gun = autoGun
            end,
        })

        StatsUpg = v147

        local v148 = tbl.Esp:AddToggle({
            Name = "Auto Blox Fruit",
            Description = "",
            Default = false,
            Callback = function(autoDevilFruit)
                _G.Auto_DevilFruit = autoDevilFruit
            end,
        })

        StatsUpg = v148

        local v149 = tbl.Esp:AddToggle({
            Name = "Auto Defense",
            Description = "",
            Default = false,
            Callback = function(autoDefense)
                _G.Auto_Defense = autoDefense
            end,
        })

        StatsUpg = v149
        tbl.Esp:AddSection("Esp")

        tbl.Esp:AddToggle({
            Name = "Esp Berry",
            Description = "",
            Default = false,
            Callback = function(arg)
                BerryEsp = arg

                if arg then
                    task.spawn(function()
                        while BerryEsp do
                            berriesEsp()
                            task.wait()
                        end
                    end)
                else
                    for i, child in ipairs(workspace:GetChildren()) do
                        if child:IsA("Part") and child.Name:match("BerryEspPart_.*") then
                            child:Destroy()
                        end
                    end
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Player",
            Description = "",
            Default = false,
            Callback = function(arg)
                PlayerEsp = arg

                if arg then
                    task.spawn(function()
                        while PlayerEsp do
                            EspPly()
                            task.wait()
                        end
                    end)
                else
                    local v150 = next
                    local children, v151 = game.Players:GetChildren()

                    for k, v152 in v150, children, v151 do
                        pcall(function()
                            if not isnil(v152.Character) and not isnil(v152.Character.Head) and v152.Character.Head:FindFirstChild("NameEsp" .. Number) then
                                v152.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
                            end
                        end)
                    end
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Chest",
            Description = "",
            Default = false,
            Callback = function(arg)
                ChestESP = arg

                if arg then
                    task.spawn(function()
                        while ChestESP do
                            ChestEsp()
                            task.wait()
                        end
                    end)
                else
                    for i, v150 in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
                        local chestEspAttachment = v150:FindFirstChild("ChestEspAttachment")

                        if chestEspAttachment then
                            chestEspAttachment:Destroy()
                        end
                    end
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Fruit",
            Description = "",
            Default = false,
            Callback = function(arg)
                DevilFruitESP = arg

                if arg then
                    task.spawn(function()
                        while DevilFruitESP do
                            DevEsp()
                            task.wait()
                        end
                    end)
                else
                    local v150 = next
                    local children, v151 = workspace:GetChildren()

                    for k, v152 in v150, children, v151 do
                        pcall(function()
                            if v152:FindFirstChild("Handle") and v152.Handle:FindFirstChild("NameEsp" .. Number) then
                                v152.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
                            end
                        end)
                    end
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Island",
            Description = "",
            Default = false,
            Callback = function(arg)
                IslandESP = arg

                if arg then
                    task.spawn(function()
                        while IslandESP do
                            LocationEsp()
                            task.wait()
                        end
                    end)
                else
                    local v150 = next
                    local children, v151 = workspace._WorldOrigin.Locations:GetChildren()

                    for k, v152 in v150, children, v151 do
                        pcall(function()
                            if v152:FindFirstChild("NameEsp") then
                                v152:FindFirstChild("NameEsp"):Destroy()
                            end
                        end)
                    end
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Flower",
            Description = "",
            Default = false,
            Callback = function(arg)
                FlowerESP = arg

                if arg then
                    task.spawn(function()
                        while FlowerESP do
                            flowerEsp()
                            task.wait()
                        end
                    end)
                else
                    for k, child in pairs(workspace:GetChildren()) do
                        pcall(function()
                            if (child.Name == "Flower2" or child.Name == "Flower1") and child:FindFirstChild("NameEsp" .. Number) then
                                child:FindFirstChild("NameEsp" .. Number):Destroy()
                            end
                        end)
                    end
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Legendary Sword",
            Description = "",
            Default = false,
            Callback = function(arg)
                LegenS = arg

                if arg then
                    task.spawn(function()
                        while LegenS do
                            LegenSword()
                            task.wait()
                        end
                    end)
                elseif workspace:FindFirstChild("Lgd") then
                    workspace:FindFirstChild("Lgd"):Destroy()
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Haki Color",
            Description = "",
            Default = false,
            Callback = function(arg)
                ColorEsp = arg

                if arg then
                    task.spawn(function()
                        while ColorEsp do
                            HakiClorEsp()
                            task.wait()
                        end
                    end)
                elseif workspace:FindFirstChild("Gay") then
                    workspace:FindFirstChild("Gay"):Destroy()
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Gear",
            Description = "",
            Default = false,
            Callback = function(arg)
                ESPGear = arg

                if arg then
                    task.spawn(function()
                        while ESPGear do
                            gearEsp()
                            task.wait()
                        end
                    end)
                else
                    local mysticIsland = workspace.Map:FindFirstChild("MysticIsland")
                    local v150 = pairs
                    local descendants = mysticIsland and mysticIsland:GetDescendants() or {}

                    for k, descendant in v150(descendants) do
                        pcall(function()
                            if descendant:FindFirstChild("NameEsp") then
                                descendant:FindFirstChild("NameEsp"):Destroy()
                            end
                        end)
                    end
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Sea Event Island",
            Description = "",
            Default = false,
            Callback = function(arg)
                EspEventIsland = arg

                if arg then
                    task.spawn(function()
                        while EspEventIsland do
                            EventIslandEsp()
                            task.wait()
                        end
                    end)
                else
                    for k, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                        pcall(function()
                            if child:FindFirstChild("NameEsp") then
                                child:FindFirstChild("NameEsp"):Destroy()
                            end
                        end)
                    end
                end
            end,
        })

        tbl.Esp:AddToggle({
            Name = "Esp Advanced Dealer",
            Description = "",
            Default = false,
            Callback = function(arg)
                advanEsp = arg

                if arg then
                    task.spawn(function()
                        while advanEsp do
                            AdvanFruitEsp()
                            task.wait()
                        end
                    end)
                elseif workspace:FindFirstChild("Adv") then
                    workspace:FindFirstChild("Adv"):Destroy()
                end
            end,
        })

        tbl.Raids:AddSection("Fruit")
        local v150 = tbl.Raids:AddParagraph("Stock Fruit", "Loading...")

        task.spawn(function()
            while task.wait(60) do
                pcall(function()
                    v150:SetDesc(getFruitStock())
                end)
            end
        end)

        pcall(function()
            v150:SetDesc(getFruitStock())
        end)

        local v151 = tbl.Raids:AddToggle({
            Name = "Auto Random Fruit",
            Description = "",
            Default = false,
            Callback = function(randomAuto)
                _G.Random_Auto = randomAuto
                _G.RandomFruitCooldown = nil
            end,
        })

        RandomFF = v151

        local v152 = tbl.Raids:AddToggle({
            Name = "Auto Drop Fruit",
            Description = "",
            Default = false,
            Callback = function(dropFruit)
                _G.DropFruit = dropFruit
            end,
        })

        DropF = v152

        local v153 = tbl.Raids:AddToggle({
            Name = "Auto Store Fruit",
            Description = "",
            Default = false,
            Callback = function(storeF)
                _G.StoreF = storeF
            end,
        })

        StoredF = v153

        local v154 = tbl.Raids:AddToggle({
            Name = "Auto Tween to Fruit",
            Description = "",
            Default = false,
            Callback = function(twFruits)
                _G.TwFruits = twFruits
            end,
        })

        TwF = v154

        local v155 = tbl.Raids:AddToggle({
            Name = "Auto Collect Fruit",
            Description = "",
            Default = false,
            Callback = function(instanceF)
                _G.InstanceF = instanceF
            end,
        })

        BringF = v155

        tbl.Raids:AddDropdown({
            Name = "Select Fruit Shop",
            Options = {
                "Rocket-Rocket",
                "Spin-Spin",
                "Blade-Blade",
                "Spring-Spring",
                "Bomb-Bomb",
                "Smoke-Smoke",
                "Spike-Spike",
                "Flame-Flame",
                "Ice-Ice",
                "Sand-Sand",
                "Dark-Dark",
                "Eagle-Eagle",
                "Diamond-Diamond",
                "Light-Light",
                "Rubber-Rubber",
                "Ghost-Ghost",
                "Magma-Magma",
                "Quake-Quake",
                "Buddha-Buddha",
                "Love-Love",
                "Creation-Creation",
                "Spider-Spider",
                "Sound-Sound",
                "Phoenix-Phoenix",
                "Portal-Portal",
                "Lightning-Lightning",
                "Pain-Pain",
                "Blizzard-Blizzard",
                "Gravity-Gravity",
                "T-Rex-T-Rex",
                "Mammoth-Mammoth",
                "Dough-Dough",
                "Shadow-Shadow",
                "Venom-Venom",
                "Gas-Gas",
                "Control-Control",
                "Spirit-Spirit",
                "Leopard-Leopard",
                "Yeti-Yeti",
                "Kitsune-Kitsune",
                "Dragon-Dragon",
            },
            Callback = function(selectFruit)
                getgenv().SelectFruit = selectFruit
            end,
        })

        tbl.Raids:AddToggle({
            Name = "Auto Buy Fruit Shop",
            Default = false,
            Callback = function(autoBuyFruitSniper)
                getgenv().AutoBuyFruitSniper = autoBuyFruitSniper
            end,
        })

        tbl.Raids:AddSection("Raid")

        DungeonTables = {
            "Flame",
            "Ice",
            "Quake",
            "Light",
            "Dark",
            "String",
            "Rumble",
            "Magma",
            "Human: Buddha",
            "Sand",
            "Bird: Phoenix",
            "Dough",
        }

        local v156 = tbl.Raids:AddDropdown({
            Name = "Select Chip",
            Description = "",
            Options = DungeonTables,
            Callback = function(selectChip)
                _G.SelectChip = selectChip
            end,
        })

        Q = v156

        local v157 = tbl.Raids:AddToggle({
            Name = "Auto Select Raid Chip",
            Description = "",
            Default = false,
            Callback = function(autoSelectDungeon)
                _G.AutoSelectDungeon = autoSelectDungeon
            end,
        })

        Q = v157

        tbl.Raids:AddToggle({
            Name = "Get Fruit In Inventory Below 1M",
            Default = false,
            Callback = function(autoGetFruit)
                getgenv().AutoGetFruit = autoGetFruit
            end,
        })

        local v158 = tbl.Raids:AddToggle({
            Name = "Auto Buy Chip",
            Description = "",
            Default = false,
            Callback = function(autoChipBeli)
                _G.AutoChipBeli = autoChipBeli
            end,
        })

        AutoChipBeli = v158

        local v159 = tbl.Raids:AddToggle({
            Name = "Auto Buy Chip Fruit",
            Description = "",
            Default = false,
            Callback = function(autoChipFruit)
                _G.AutoChipFruit = autoChipFruit
            end,
        })

        AutoChipFruit = v159

        local v160 = tbl.Raids:AddToggle({
            Name = "Auto Start Raid",
            Description = "",
            Default = false,
            Callback = function(autoStartRaid)
                _G.Auto_StartRaid = autoStartRaid
            end,
        })

        StartR = v160

        local v161 = tbl.Raids:AddToggle({
            Name = "Auto Raid + Next Island",
            Description = "",
            Default = false,
            Callback = function(raiding)
                _G.Raiding = raiding
            end,
        })

        Raiding = v161

        local v162 = tbl.Raids:AddToggle({
            Name = "Kill Aura (Island 4 & 5)",
            Description = "",
            Default = false,
            Callback = function(killAuraRaid)
                _G.KillAuraRaid = killAuraRaid
            end,
        })

        KillAuraRaid = v162

        tbl.Raids:AddToggle({
            Name = "Auto Awakening",
            Description = "",
            Default = false,
            Callback = function(autoAwakener)
                _G.Auto_Awakener = autoAwakener
            end,
        })

        tbl.Raids:AddToggle({
            Name = "Teleport To Lab",
            Default = false,
            Callback = function(tpLab)
                _G.TpLab = tpLab

                while _G.TpLab do
                    wait()

                    if _G.TpLab then
                        if World2 and _G.TpLab then
                            _tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
                        elseif World3 and _G.TpLab then
                            _tp(CFrame.new(-5046, 314, -2960))
                        end
                    end
                end
            end,
        })

        tbl.Raids:AddSection("Law")

        tbl.Raids:AddButton({
            Name = "Buy Chip Law",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
            end,
        })

        tbl.Raids:AddButton({
            Name = "Start Law",
            Description = "",
            Callback = function()
                fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
            end,
        })

        tbl.Raids:AddToggle({
            Name = "Auto Buy Microchip Law",
            Description = "",
            Default = false,
            Callback = function(autoBuyMicrochipLaw)
                getgenv().AutoBuyMicrochipLaw = autoBuyMicrochipLaw
            end,
        })

        tbl.Raids:AddToggle({
            Name = "Auto Start Law",
            Description = "",
            Default = false,
            Callback = function(autoStartLawRaids)
                getgenv().AutoStartLawRaids = autoStartLawRaids
            end,
        })

        tbl.Raids:AddToggle({
            Name = "Auto Kill Law",
            Description = "",
            Default = false,
            Callback = function(autoLawKak)
                _G.AutoLawKak = autoLawKak
            end,
        })

        tbl.Raids:AddSection("Dungeon")

        tbl.Raids:AddToggle({
            Name = "Auto Dungeon",
            Description = "",
            Default = false,
            Callback = function(autoFarmDungeon)
                _G.AutoFarmDungeon = autoFarmDungeon
            end,
        })

        tbl.Raids:AddToggle({
            Name = "TP Exit (1)",
            Default = false,
            Callback = function(tpFloor1)
                _G.TPFloor1 = tpFloor1
            end,
        })

        tbl.Raids:AddToggle({
            Name = "TP Exit (2)",
            Default = false,
            Callback = function(tpFloor2)
                _G.TPFloor2 = tpFloor2
            end,
        })

        tbl.Raids:AddToggle({
            Name = "TP Exit (3)",
            Default = false,
            Callback = function(tpFloor3)
                _G.TPFloor3 = tpFloor3
            end,
        })

        tbl.Raids:AddToggle({
            Name = "TP Exit (4)",
            Default = false,
            Callback = function(tpFloor4)
                _G.TPFloor4 = tpFloor4
            end,
        })

        tbl.Combat:AddSection("Combat")
        local v163 = tbl.Combat:AddParagraph("All Players On Server", "")

        spawn(function()
            while wait(Sec) do
                pcall(function()
                    local n = #game:GetService("Players"):GetPlayers()

                    if n == 12 then
                        v163:SetDesc("All Players : " .. n .. " / 12 [Max]")
                    else
                        v163:SetDesc("All Players : " .. n .. " / 12")
                    end
                end)
            end
        end)

        local v164 = tbl.Combat:AddParagraph("Aimbot Status", "")

        Checking_AimStatus = function()
            if _G.AimCam then
                return "Aimbot Camera"
            end

            if not _G.AimbotGun then
                return ""
            end
            return "Aimbot Guns"
        end

        spawn(function()
            while wait(0.2) do
                pcall(function()
                    if _G.AimMethod then
                        if not _G.AimCam and not _G.AimbotGun then
                            v164:SetDesc("Aimbot - Skills : True")
                        else
                            v164:SetDesc("Aimbot - " .. Checking_AimStatus() .. " : True")
                        end
                    else
                        v164:SetDesc("Aimbot - Skills : False")
                    end
                end)
            end
        end)

        tbl.Combat:AddDropdown({
            Name = "Select Players",
            Description = "",
            Options = PlrList,
            Callback = function(playersList)
                _G.PlayersList = playersList
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Teleport To Select Players",
            Description = "",
            Default = false,
            Callback = function(tpPly)
                _G.TpPly = tpPly
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Spectate Select Players",
            Description = "",
            Default = false,
            Callback = function(arg)
                SpectatePlys = arg
            end,
        })

        tbl.Combat:AddDropdown({
            Name = "Select Aim Method",
            Description = "",
            Options = {"Aim Player", "Nearest Aim"},
            Callback = function(arg)
                ABmethod = arg
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Aimbot Method Skills",
            Description = "",
            Default = false,
            Callback = function(aimMethod)
                _G.AimMethod = aimMethod
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Aimbot Camera Closet Players",
            Description = "",
            Default = false,
            Callback = function(aimCam)
                _G.AimCam = aimCam
            end,
        })

        tbl.Combat:AddSection("Quest Player")

        tbl.Combat:AddButton({
            Name = "Get player quest",
            Description = "",
            Callback = function()
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
                end)
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Auto Get Player Quest",
            Description = "",
            Default = false,
            Callback = function(autoReceivePlayerQuest)
                _G.AutoReceivePlayerQuest = autoReceivePlayerQuest
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Auto Kill Player Quest",
            Default = false,
            Callback = function(autoPlayerHunter)
                _G.AutoPlayerHunter = autoPlayerHunter

                if not autoPlayerHunter then
                    Useskill = false
                end
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Auto Enable PvP",
            Description = "",
            Default = false,
            Callback = function(autoPvP)
                _G.AutoPvP = autoPvP
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Auto Safe Mode",
            Default = false,
            Callback = function(safeMode)
                _G.SafeMode = safeMode
            end,
        })

        tbl.Combat:AddSection("Local Player Setting")

        tbl.Combat:AddToggle({
            Name = "Enable Fly",
            Default = false,
            Callback = function(arg)
                toggleFly(arg)
            end,
        })

        tbl.Combat:AddSlider({
            Name = "Speed Fly Mode",
            Min = 10,
            Max = 200,
            Default = 50,
            Callback = function(arg)
                updateFlySpeed(arg)
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Dash No Cooldown",
            Default = false,
            Callback = function(dodgeNoCD)
                getgenv().DodgeNoCD = dodgeNoCD
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Instance Mink V3 [ INF ]",
            Description = "",
            Default = false,
            Callback = function(arg)
                InfAblities = arg
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Instance Energy [ INF ]",
            Description = "",
            Default = false,
            Callback = function(arg)
                infEnergy = arg

                if arg then
                    getInfinity_Ability("Energy", infEnergy)
                end
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Instance Soru [ INF ]",
            Description = "",
            Default = false,
            Callback = function(infSoru)
                _G.InfSoru = infSoru

                if infSoru then
                    getInfinity_Ability("Soru", _G.InfSoru)
                end
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Instance Observation Range [ INF ]",
            Description = "",
            Default = false,
            Callback = function(infiniteObRange)
                _G.InfiniteObRange = infiniteObRange

                if infiniteObRange then
                    getInfinity_Ability("Observation", _G.InfiniteObRange)
                end
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Ignore Same Teams",
            Description = "",
            Default = false,
            Callback = function(noAimTeam)
                _G.NoAimTeam = noAimTeam
            end,
        })

        tbl.Combat:AddToggle({
            Name = "Accept Allies",
            Description = "",
            Default = false,
            Callback = function(acceptAlly)
                _G.AcceptAlly = acceptAlly
            end,
        })

        tbl.Travel:AddSection("Sea")

        tbl.Travel:AddButton({
            Name = "Travel Sea 1",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("TravelMain")
            end,
        })

        tbl.Travel:AddButton({
            Name = "Travel Sea 2",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
            end,
        })

        tbl.Travel:AddButton({
            Name = "Travel Sea 3",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("TravelZou")
            end,
        })

        tbl.Travel:AddSection("Island")
        Location = {}

        for k, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
            table.insert(Location, child.Name)
        end

        local v165 = tbl.Travel:AddDropdown({
            Name = "Select Island",
            Description = "",
            Options = Location,
            Callback = function(island)
                _G.Island = island
            end,
        })

        Travelllll = v165

        local v166 = tbl.Travel:AddToggle({
            Name = "Auto Teleport",
            Description = "",
            Default = false,
            Callback = function(teleport)
                local v166, v167, v168, v169, v170, v171, n
                n = 1

                while true do
                    if n == 1 then
                        _G.Teleport = teleport

                        if teleport then
                            n = 2
                        else
                            n = 6
                        end
                    elseif n == 2 then
                        v166, v167, v168 = pairs(workspace._WorldOrigin.Locations:GetChildren())
                        v169 = v168
                        n = 3
                    elseif n == 3 then
                        v170, v171 = v166(v167, v169)

                        if v170 == nil then
                            n = 6
                        else
                            n = 4
                        end
                    elseif n == 4 then
                        v169 = v170

                        if v171.Name == _G.Island then
                            n = 5
                        else
                            n = 3
                        end
                    elseif n == 5 then
                        wait()
                        _tp(v171.CFrame * CFrame.new(0, 30, 0))

                        if _G.Teleport and Root.CFrame ~= v171.CFrame then
                            n = 5
                        else
                            n = 3
                        end
                    elseif n == 6 then
                        return
                    end
                end
            end,
        })

        GoIsland = v166
        tbl.Travel:AddSection("Portal")

        if World1 then
            Location_Portal = {"Sky", "UnderWater"}
        elseif World2 then
            Location_Portal = {"SwanRoom", "Cursed Ship"}
        elseif World3 then
            Location_Portal = {
                "Castle On The Sea",
                "Mansion Cafe",
                "Hydra Teleport",
                "Canvendish Room",
                "Temple of Time",
            }
        end

        local v167 = tbl.Travel:AddDropdown({
            Name = "Select Portal",
            Options = Location_Portal,
            Callback = function(islandPt)
                _G.Island_PT = islandPt
            end,
        })

        PortalTP = v167

        tbl.Travel:AddButton({
            Name = "Teleport Portal",
            Description = "",
            Callback = function()
                if _G.Island_PT == "Sky" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894, 5547, -380))
                elseif _G.Island_PT == "UnderWater" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
                elseif _G.Island_PT == "SwanRoom" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(2285, 15, 905))
                elseif _G.Island_PT == "Cursed Ship" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
                elseif _G.Island_PT == "Castle On The Sea" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
                elseif _G.Island_PT == "Mansion Cafe" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
                elseif _G.Island_PT == "Hydra Teleport" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
                elseif _G.Island_PT == "Canvendish Room" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
                elseif _G.Island_PT == "Temple of Time" then
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741, -0.469690144, -2.85620132e-08, -0.882831335, -3.23509219e-08, 1, -1.51411736e-08, 0.882831335, 2.14487486e-08, -0.469690144))
                end
            end,
        })

        tbl.Travel:AddSection("NPC")

        for k, child in pairs(replicated.NPCs:GetChildren()) do
            table.insert(NPCList, child.Name)
        end

        local v168 = tbl.Travel:AddDropdown({
            Name = "Select NPC",
            Options = NPCList,
            Callback = function(arg)
                NPClist = arg
            end,
        })

        NPCsPos = v168

        local v169 = tbl.Travel:AddToggle({
            Name = "Tween to NPC",
            Description = "",
            Default = false,
            Callback = function(tpNpc)
                _G.TPNpc = tpNpc
            end,
        })

        GoNPCs = v169
        tbl.Shop:AddSection("Shop")

        tbl.Shop:AddButton({
            Name = "Buy Buso",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Geppo",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Soru",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Ken",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
            end,
        })

        tbl.Shop:AddSection("Fighting Style")

        tbl.Shop:AddButton({
            Name = "Buy Black Leg",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Electro",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyElectro")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Fishman Karate",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy DragonClaw",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Superhuman",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Death Step",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Sharkman Karate",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy ElectricClaw",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy DragonTalon",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Godhuman",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy SanguineArt",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
            end,
        })

        tbl.Shop:AddSection("Accessories")

        tbl.Shop:AddButton({
            Name = "Buy Tomoe Ring",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Black Cape",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Swordsman Hat",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Bizarre Rifle",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Ghoul Mask",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
            end,
        })

        tbl.Shop:AddSection("Weapon")

        tbl.Shop:AddButton({
            Name = "Buy Cutlass",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Katana",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Iron Mace",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Duel Katana",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Triple Katana",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Pipe",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Dual-Headed Blade",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Bisento",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Soul Cane",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Slingshot",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Musket",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Dual Flintlock",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Flintlock",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Refined Flintlock",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Cannon",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Kabucha",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
            end,
        })

        tbl.Shop:AddSection("Fragment")

        tbl.Shop:AddButton({
            Name = "Buy Refund Stats",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Reroll Race",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Ghoul Race",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Cyborg Race (2.5k)",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
            end,
        })

        tbl.Shop:AddButton({
            Name = "Buy Draco Race",
            Callback = function()
                _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
                local vector = Vector3.new(5814.42724609375, 1208.3267822265625, 884.5785522460938)
                local character = player.Character
                local result = character or player.CharacterAdded:Wait()

                repeat
                    wait()
                until (result.HumanoidRootPart.Position - vector).Magnitude < 1

                game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({{NPC = "Dragon Wizard", Command = "DragonRace"}}))
            end,
        })

        tbl.Misc:AddSection("Server")

        tbl.Misc:AddButton({
            Name = "Redeem All Codes",
            Description = "",
            Callback = function()
                local tbl2 = {
                    "LIGHTNINGABUSE",
                    "1LOSTADMIN",
                    "ADMINFIGHT",
                    "GIFTING_HOURS",
                    "NOMOREHACK",
                    "BANEXPLOIT",
                    "WildDares",
                    "BossBuild",
                    "GetPranked",
                    "EARN_FRUITS",
                    "SUB2GAMERROBOT_RESET1",
                    "KITT_RESET",
                    "Bignews",
                    "CHANDLER",
                    "Fudd10",
                    "fudd10_v2",
                    "Sub2UncleKizaru",
                    "FIGHT4FRUIT",
                    "kittgaming",
                    "TRIPLEABUSE",
                    "Sub2CaptainMaui",
                    "Sub2Fer999",
                    "Enyu_is_Pro",
                    "Magicbus",
                    "JCWK",
                    "Starcodeheo",
                    "Bluxxy",
                    "SUB2GAMERROBOT_EXP1",
                    "Sub2NoobMaster123",
                    "Sub2Daigrock",
                    "Axiore",
                    "TantaiGaming",
                    "StrawHatMaine",
                    "Sub2OfficialNoobie",
                    "TheGreatAce",
                    "JULYUPDATE_RESET",
                    "ADMINHACKED",
                    "SEATROLLING",
                    "24NOADMIN",
                    "ADMIN_TROLL",
                    "NEWTROLL",
                    "SECRET_ADMIN",
                    "staffbattle",
                    "NOEXPLOIT",
                    "NOOB2ADMIN",
                    "CODESLIDE",
                    "fruitconcepts",
                    "krazydares",
                }

                local redeem = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):FindFirstChild("Redeem")
                if not redeem then
                    return
                end

                for i, v170 in ipairs(tbl2) do
                    task.wait(0)

                    pcall(function()
                        if redeem.InvokeServer then
                            redeem:InvokeServer(v170)
                        else
                            redeem:FireServer(v170)
                        end
                    end)
                end
            end,
        })

        tbl.Misc:AddButton({
            Name = "Rejoin Server",
            Description = "",
            Callback = function()
                game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
            end,
        })

        tbl.Misc:AddButton({
            Name = "Hop Server",
            Description = "",
            Callback = function()
                task.spawn(function()
                    local HttpService = game:GetService("HttpService")
                    local TeleportService = game:GetService("TeleportService")
                    local placeId = game.PlaceId
                    local Players = game:GetService("Players")

                    local ok, result = pcall(function()
                        local response = game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100")
                        return HttpService:JSONDecode(response).data
                    end)

                    if ok and result then
                        local id = nil

                        for k, v170 in pairs(result) do
                            if v170.playing < v170.maxPlayers then
                                id = v170.id
                            end
                        end

                        if id then
                            pcall(function()
                                TeleportService:TeleportToPlaceInstance(placeId, id, Players.LocalPlayer)
                            end)
                        end
                    end
                end)
            end,
        })

        tbl.Misc:AddButton({
            Name = "Hop to Lowest Players",
            Description = "",
            Callback = function()
                game:GetService("HttpService")
                local TeleportService = game:GetService("TeleportService")
                local placeId = game.PlaceId
                local str7 = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"
                local nextPageCursor = nil
                local v170, v171

                repeat
                    v170 = ListServers(nextPageCursor)
                    v171 = v170.data[1]
                    nextPageCursor = v170.nextPageCursor
                until v171

                TeleportService:TeleportToPlaceInstance(placeId, v171.id, plr)
            end,
        })

        tbl.Misc:AddButton({
            Name = "Hop to Lowest Pings Server",
            Description = "",
            Callback = function()
                game:GetService("HttpService")
                local TeleportService = game:GetService("TeleportService")
                local Stats = game:GetService("Stats")
                local placeId = game.PlaceId
                local v170 = fetchServersData(placeId, 100)
                if not v170 then
                    return
                end
                local v171 = v170[1]

                for k, v172 in pairs(v170) do
                    if v172.ping < v171.ping and v172.playing < v172.maxPlayers then
                        v171 = v172
                    end
                end

                task.wait(0.5)
                local valueString = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()

                if tonumber(valueString:match("(%d+)")) >= 100 then
                    TeleportService:TeleportToPlaceInstance(placeId, v171.id)
                end
            end,
        })

        tbl.Misc:AddTextBox({
            Name = "Input Job Id",
            Placeholder = "Job ID",
            ClearOnFocus = true,
            Callback = function(job)
                getgenv().Job = job
            end,
        })

        tbl.Misc:AddButton({
            Name = "Teleport Job ID",
            Callback = function()
                if getgenv().Job and getgenv().Job ~= "" then
                    game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, getgenv().Job, game.Players.LocalPlayer)
                end
            end,
        })

        tbl.Misc:AddButton({
            Name = "Copy Job ID",
            Description = "",
            Callback = function()
                setclipboard(tostring(game.JobId))
            end,
        })

        tbl.Misc:AddSection("GUI")

        tbl.Misc:AddButton({
            Name = "Open Awakenings Expert",
            Description = "",
            Callback = function()
                plr.PlayerGui.Main.AwakeningToggler.Visible = true
            end,
        })

        tbl.Misc:AddButton({
            Name = "Open Title Selection",
            Description = "",
            Callback = function()
                replicated.Remotes.CommF_:InvokeServer("getTitles", true)
                plr.PlayerGui.Main.Titles.Visible = true
            end,
        })

        local v170 = tbl.Misc:AddToggle({
            Name = "Disable Chat GUI",
            Description = "",
            Default = false,
            Callback = function(rechat)
                _G.Rechat = rechat

                if _G.Rechat == true then
                    game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
                elseif _G.chat == false then
                    game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
                end
            end,
        })

        DisbleChat = v170
    end

    local v2 = tbl.Misc:AddToggle({
        Name = "Disable Leader Board GUI",
        Description = "",
        Default = false,
        Callback = function(arg)
            ReLeader = arg

            if ReLeader == true then
                game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
            elseif ReLeader == false then
                game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
            end
        end,
    })

    DisbleLeaderB = v2
    tbl.Misc:AddSection("Boost FPS")

    local v3 = tbl.Misc:AddToggle({
        Name = "Turn on RTX Mode",
        Description = "",
        Default = false,
        Callback = function(rtxMode)
            _G.RTXMode = rtxMode
            local lighting = game.Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", lighting)
            local colorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", lighting)
            OldAmbient = lighting.Ambient
            OldBrightness = lighting.Brightness
            OldColorShift_Top = lighting.ColorShift_Top
            OldBrightnessc = colorCorrectionEffect.Brightness
            OldContrastc = colorCorrectionEffect.Contrast
            OldTintColorc = colorCorrectionEffect.TintColor
            OldTintColore = colorCorrectionEffect2.TintColor
            if not _G.RTXMode then
                return
            end

            while _G.RTXMode do
                wait()
                lighting.Ambient = Color3.fromRGB(33, 33, 33)
                lighting.Brightness = 0.3
                colorCorrectionEffect.Brightness = 0.176
                colorCorrectionEffect.Contrast = 0.39
                colorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
                game.Lighting.FogEnd = 999

                if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
                    local pointLight = Instance.new("PointLight")
                    pointLight.Parent = plr.Character.HumanoidRootPart
                    pointLight.Range = 15
                    pointLight.Color = Color3.fromRGB(217, 145, 57)
                end

                if not _G.RTXMode then
                    lighting.Ambient = OldAmbient
                    lighting.Brightness = OldBrightness
                    lighting.ColorShift_Top = OldColorShift_Top
                    colorCorrectionEffect.Contrast = OldContrastc
                    colorCorrectionEffect.Brightness = OldBrightnessc
                    colorCorrectionEffect.TintColor = OldTintColorc
                    colorCorrectionEffect2.TintColor = OldTintColore
                    game.Lighting.FogEnd = 2500
                    plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
                end
            end
        end,
    })

    rtxM = v3

    tbl.Misc:AddButton({
        Name = "Turn on Fast Mode",
        Description = "",
        Callback = function()
            local v4 = next
            local descendants, v5 = workspace:GetDescendants()

            for k, v6 in v4, descendants, v5 do
                if table.find(Past, v6.ClassName) then
                    v6.Material = "Plastic"
                end
            end
        end,
    })

    tbl.Misc:AddButton({
        Name = "Turn on Low CPU",
        Description = "",
        Callback = function()
            LowCpu()
        end,
    })

    tbl.Misc:AddButton({
        Name = "Remove Sky Fog",
        Description = "",
        Callback = function()
            if Lighting:FindFirstChild("LightingLayers") then
                Lighting.LightingLayers:Destroy()
            end

            if Lighting:FindFirstChild("SeaTerrorCC") then
                Lighting.SeaTerrorCC:Destroy()
            end

            if Lighting:FindFirstChild("FantasySky") then
                Lighting.FantasySky:Destroy()
            end
        end,
    })

    tbl.Misc:AddSection("Other")

    tbl.Misc:AddButton({
        Name = "Rain Fruits (Client)",
        Description = "",
        Callback = function()
            for k, child in pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren()) do
                child.Parent = game.Workspace.Map
                child:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))

                if child.Fruit:FindFirstChild("AnimationController") then
                    child.Fruit:FindFirstChild("AnimationController"):LoadAnimation(child.Fruit:FindFirstChild("Idle")):Play()
                end

                child.Handle.Touched:Connect(function(hit)
                    if hit.Parent == plr.Character then
                        child.Parent = plr.Backpack
                        plr.Character.Humanoid:EquipTool(child)
                    end
                end)
            end
        end,
    })

    local v4 = tbl.Misc:AddToggle({
        Name = "Turn on Full Bright",
        Description = "",
        Default = false,
        Callback = function(arg)
            bright = arg

            if arg == true then
                Lighting.Ambient = Color3.new(1, 1, 1)
                Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
                Lighting.ColorShift_Top = Color3.new(1, 1, 1)
            else
                Lighting.Ambient = Color3.new(0, 0, 0)
                Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
                Lighting.ColorShift_Top = Color3.new(0, 0, 0)
            end
        end,
    })

    briggt1 = v4

    tbl.Misc:AddButton({
        Name = "Turn on increase Boats",
        Description = "",
        Callback = function()
            for k, descendant in pairs(workspace.Boats:GetDescendants()) do
                if table.find(ListSeaBoat, descendant.Name) and tostring(descendant.Owner.Value) == tostring(plr.Name) then
                    descendant.VehicleSeat.MaxSpeed = 350
                    descendant.VehicleSeat.Torque = 0.2
                    descendant.VehicleSeat.TurnSpeed = 5
                    descendant.VehicleSeat.HeadsUpDisplay = true
                end
            end
        end,
    })

    tbl.Misc:AddButton({
        Name = "Set Pirate Team",
        Description = "",
        Callback = function()
            Pirates()
        end,
    })

    tbl.Misc:AddButton({
        Name = "Set Marine Team",
        Description = "",
        Callback = function()
            Marines()
        end,
    })

    local v5 = tbl.Misc:AddToggle({
        Name = "Unlock All Portals",
        Description = "",
        Default = false,
        Callback = function(portalUnLock)
            _G.PortalUnLock = portalUnLock
        end,
    })

    UnPortal = v5

    HakiSt = {
        "State 0",
        "State 1",
        "State 2",
        "State 3",
        "State 4",
        "State 5",
    }

    local v6 = tbl.Misc:AddDropdown({
        Name = "Select Haki States",
        Options = HakiSt,
        Callback = function(selectStateHaki)
            _G.SelectStateHaki = selectStateHaki
        end,
    })

    HakiStat = v6

    tbl.Misc:AddButton({
        Name = "ChangeBusoStage",
        Description = "",
        Callback = function()
            if _G.SelectStateHaki == "State 0" then
                replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
            elseif _G.SelectStateHaki == "State 1" then
                replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
            elseif _G.SelectStateHaki == "State 2" then
                replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
            elseif _G.SelectStateHaki == "State 3" then
                replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
            elseif _G.SelectStateHaki == "State 4" then
                replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
            elseif _G.SelectStateHaki == "State 5" then
                replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
            end
        end,
    })

    local v7 = tbl.Misc:AddDropdown({
        Name = "Select Time",
        Description = "",
        Options = {"Day", "Night"},
        Default = Day,
        Callback = function(selectDN)
            _G.SelectDN = selectDN
        end,
    })

    DayN = v7

    local v8 = tbl.Misc:AddToggle({
        Name = "Turn on Time",
        Description = "",
        Default = false,
        Callback = function(daylightN)
            _G.daylightN = daylightN
        end,
    })

    dayornight = v8

    local v9 = tbl.Misc:AddToggle({
        Name = "Turn on Walk on Water",
        Description = "",
        Default = true,
        Callback = function(walkWaterPart)
            _G.WalkWater_Part = walkWaterPart

            if _G.WalkWater_Part then
                game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
            else
                game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
            end
        end,
    })

    walkWater = v9

    local v10 = tbl.Misc:AddToggle({
        Name = "Turn on Ice Walk",
        Description = "",
        Default = false,
        Callback = function(walkWater_)
            _G.WalkWater = walkWater_
        end,
    })

    iceWalk = v10

    v:Notify({
        Title = "PROJECT MOMMY",
        Content = "Project Mommy UI loaded",
        Image = "rbxassetid://109841327682746",
        Duration = 5,
    })

