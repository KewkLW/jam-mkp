;---------------------------------------;
;	-	 Fatality 1	 -	;
;---------------------------------------;
;------------- - Laser Eye - -----------;
;---------------------------------------;

[Statedef 3000]
type    = S
movetype= A
physics = S
juggle  = 1
velset = 0,0
ctrl = 0
sprpriority = 0

[State 430, 31]
type = changeanim
trigger1 = Time < 30
value = anim
elem = animelemno(0)

[State 430, 31]
type = changeanim
trigger1 = Time = 30
value = 3000

[State 9130, SetFatal]
type = Varset
trigger1 = 1
V = 4
value = 1

[State 430, 31]
type = playsnd
trigger1 = anim = 3000
value = 30, 2
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = anim = 3000 && animelem = 3
value = 30, 0
volumescale = 200
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3000
anim = 3001
bindtime = -1
sprpriority = 1
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3000 && animelem = 4 
anim = 3002
ID = 303
pos = 37,-110
postype = p1
bindtime = -1
removetime = -1
sprpriority = 2
ownpal = 1
ignorehitpause = 1

[State 430, 31]
type = playsnd
trigger1 = movehit = 30
value = 30, 1
volumescale = 200
channel = 1
loop = 1
persistent = 0

[State 0, Explod]
type = modifyExplod
trigger1 = movecontact
ID = 303
scale = (p2dist x -22)/140,1

[State 430, 31]
type = playsnd
trigger1 = target,stateno = [3001,3002]
triggerall = time%6 = 0
value = 30, 2
volumescale = 60

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 3002
anim = 3003
bindtime = -1
sprpriority = 2
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 3002
anim = 3004
pos = p2dist x+15,0
bindtime = 1
sprpriority = 2
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 3001
trigger1 = gametime%6 = 0
anim = 3005
pos = p2dist x+15,-110
postype = p1
scale = 0.08,0.2
bindtime = 1
sprpriority = 1
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 3001
trigger1 = gametime%2 = 0
trigger2 = target,stateno = 3002
anim = 3006
scale = 0.4,1
pos = -15,-110
postype = p2
vel = 0.2*(random%7-random%7),-1-random%4
random = 3,6
bindtime = 3
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = 2-4*(random%2)
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 3002
anim = 3006
scale = 0.5,1
pos = -15,-110
postype = p2
vel = 0.1*(random%7-random%7),-1-random%4
random = 6,12
bindtime = 3
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = 2-4*(random%2)
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 3001 && target,time > 60 && gametime%2 = 0
trigger2 = target,stateno = 3002
anim = 3006
scale = 1,1
pos = -10,-90
postype = p2
vel = 0,-2
random = 20,60
bindtime = 3
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = 2-4*(random%2)
ignorehitpause = 1

[State 0, Explod]
type = removeExplod
trigger1 = target,stateno = 3002
ID = 303

[State 430, 31]
type = playsnd
trigger1 = target,stateno = 2203
value = 30, 3
volumescale = 90
channel = 1

[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = -1
p2stateno = 3001
p2facing = 1

[State 3000, 2]
type = Helper
trigger1 = target,stateno = 2203
pos = 0,0
postype = P2
stateno = 3003
helpertype = normal
ownpal = 1
persistent = 0

[State 430, 31]
type = changeanim
trigger1 = p2stateno = 2203
value = 3007

[State ]
type = Helper
trigger1 = target,stateno = 2203 && target,time = 2
helpertype = Normal
stateno = 6900
pos = 0, -90
postype = p2
;persistent = 0
ignorehitpause = 1
ownpal = 1

[State ]
type = Helper
trigger1 =  target,stateno = 2203
helpertype = Normal
stateno = 7442
pos = 0, -80
postype = p2
persistent = 0
ignorehitpause = 1
ownpal = 1

[State ]
type = envshake
trigger1 = target,stateno = 2203 && target,time = 2
freq = 70
ampl = 12
time = 30
ignorehitpause = 1

[State 210, 1]
type = Playsnd
trigger1 =  target,stateno = 2203 && target,time < 3
value = F5,35
volumescale = 200

[State ]
type = envcolor
trigger1 = target,stateno = 2203
value = 255,255,255
time = 6
persistent = 0

[State ]
type = envcolor
trigger1 = target,stateno = 2203
trigger1 = target,time%8 = 1 && target,time < 20
value = 255,255,255
time = 6
ignorehitpause = 1


[State 3000, 3]
type = selfState
trigger1 = anim = 3007 && AnimTime = 0
value = 0
ctrl = 1






[Statedef 3001];p2
type    = S
movetype= H
physics = N
juggle  = 1
velset = 0,0
anim = 5001
sprpriority = 0
ctrl = 0
facep2 = 1

[State 430, 31]
type = playsnd
trigger1 = time = 4
value = 4, 1
channel = 3

[State 430, 31]
type = changeanim
trigger1 = time = 0 && selfanimexist(5720)
value = 5720

[State 867033, 1]
type = Posadd
trigger1 = time%2 = 0 && time < 60
y = -3 + 6*(time%4 = 2)

[State 867033, 1]
type = Posadd
trigger1 = time%2 = 0 && time >= 60
y = -5 + 10*(time%4 = 2)

[State 867033, 3]
type = palfx
trigger1 = time < 90
add = 2.5*time,-2.5*time,-2.5*time
color = 200
time = 9999

[State 430, 31]
type = offset
trigger1 = name = "sindel"
x = -30*facing

[State 867033, 3]
type = changeState
trigger1 = time = 120
value = 3002

[Statedef 3002];p2 2
type    = S
movetype= H
physics = N
ctrl = 0

[State 430, 31]
type = offset
trigger1 = name = "sindel"
x = -30*facing

[State 867033, 1]
type = Posadd
trigger1 = time%2 = 0
y = -8 + 16*(time%4 = 2)

[State 867033, 3]
type = palfx
trigger1 = time < 12
add = 255,-250+40*time,-250+40*time
color = 0
time = 9999

[State 867033, 3]
type = changeState
trigger1 = time = 12
value = 2203

[Statedef 3003]
type    = S
movetype= I
physics = N
anim = 888
velset = 0,0
ctrl = 0

[State 0, Explod]
type = Explod
trigger1 = time = 3
anim = 3005
pos = 0,-80
postype = p1
scale = 0.4,1
bindtime = 1
sprpriority = 3
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time > 12
anim = 3006
pos = 0,0
postype = p1
vel = 0.2*(random%7-random%7),-2-random%4
random = 6,12
bindtime = 1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = 2-4*(random%2)
ignorehitpause = 1


;------------------------
; fatal - skeleton rip
;------------------------
[Statedef 3100]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
;anim = 0

[State 430, 31]
type = changeanim
trigger1 = Time < 30
value = anim
elem = animelemno(0)

[State 9130, SetFatal]
type = Varset
trigger1 = time = 1
V = 4
value = 1

[State 1200, chg]
type = changeanim
trigger1 = time = 30
value = 3100

[State var]
type = playsnd
trigger1 = anim = 3100 && animelem = 2
value = 23,1
channel = 3

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = S, HA
hitflag = MAFD
sparkno = -1
p1stateno = 3101
p2stateno = 3104
hitsound   = s31,0
p2facing = -1

[State 200, 7]
type = changestate
trigger1 = time > 220;30
value = 0
ctrl = 1

[Statedef 3101]; yo, pull it
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
sprpriority = 0

[State 200, 7]
type = varset
trigger1 = time = 0
v = 11
value = 0

[State var]
type = playsnd
trigger1 = time = 20
value = 31,1

[State 200, 7]
type = changeanim
trigger1 = time = 50
value = 3101

[State 200, 7]
type = targetbind
trigger1 = time = 0
pos = 117, 0

[State 200, 7]
type = targetbind
trigger1 = anim = 3101 && animelemno(0) = 1
pos = 100, -2

[State 200, 7]
type = targetbind
trigger1 = anim = 3101 && animelemno(0) = 2
pos = 110, 0

[State var]
type = playsnd
trigger1 = anim = 3101 && animelem = 2
value = 31,2
volumescale = 200

[State 9251, blood]
type = Helper
trigger1 = time = 0
postype = p1
pos = 80,-90
stateno = 7400

[State 9251, blood]
type = Helper
trigger1 = anim = 3101 && animelemtime(1) = 1
postype = p1
pos = 80,-100
stateno = 30

[State 200, 7]
type = targetstate
trigger1 = time = 50
value = 3105

[State 200, 7]
type = changestate
trigger1 = time = 90
value = 3102

[Statedef 3102]; pull it out
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
anim = 3102
sprpriority = 0

[State var]
type = playsnd
trigger1 = time = 0
value = s5,17

[State var]
type = playsnd
trigger1 = time < 3
value = 31,3
volumescale = 200

[State 9251, ENVSHAKE]
type = envshake
trigger1 = animelem = 2
time = 22
freq = 110
ampl = 6

[State 200, 7]
type = targetstate
trigger1 = time = 0
value = 3106

[State 200, 7]
type = varset
trigger1 = p2name = "sheeva" || p2name = "goro" || p2name = "kintaro"
v = 11
value = 1

[State 0, skelet]
type = explod
trigger1 = time = 0
anim = 3110 + 10*var(11)
ID = 303
sprpriority = 4
scale = 1+0.12*(enemy,authorname = "boss"),1+0.12*(enemy,authorname = "boss")
ownpal = 1
bindtime = -1
shadow = -1,-1,-1


[State 9251, blood]
type = Helper
trigger1 = time = 0
postype = p1
pos = 90,-80
stateno = 7450

[State 9251, blood]
type = Helper
trigger1 = time = 6
postype = p1
pos = 97,-60
stateno = 7460

[State 9251, blood]
type = Helper
trigger1 = time = 12
postype = p1
pos = 100,-47
stateno = 7460

[State 9251, blood]
type = Helper
trigger1 = time = 18
postype = p1
pos = 80,0
stateno = 7444

[State 9251, blut]
type = Helper
trigger1 = animelem = 3
postype = p1
pos = -30,-90
stateno = 3107

[State 200, 7]
type = changestate
trigger1 = time = 90
value = 3103

[Statedef 3103]; keep it up
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
anim = 888
sprpriority = 0

[State var]
type = null;playsnd
trigger1 = time = 0
value = 4,10
channel = 3

[State 0, Explod]
type = removeexplod
trigger1 = time = 0
ID = 303

[State 1000, 7]
type = playsnd
trigger1 = time = 0
value = f5,20
volumescale = 60

[State 0, Explod]
type = explod
trigger1 = time = 0
anim = 3103
sprpriority = 0
scale = const(size.xscale),const(size.yscale)
ownpal = 0
bindtime = 1
shadow = -1,-1,-1

[State 0, skelet]
type = explod
trigger1 = time = 0
anim = 3111 + 10*var(11)
pos = -9,-8
scale = 1+0.12*(enemy,authorname = "boss"),1+0.12*(enemy,authorname = "boss")
sprpriority = 3
ownpal = 1
bindtime = 1
shadow = -1,-1,-1

[State 200, 7]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 200, 7]
type = changestate
trigger1 = time = 3
value = 0
ctrl = 1
;-------------------------------

[Statedef 3104]; p2 shakes
type    = S
movetype= H
physics = S
sprpriority = 2
anim = 5000
ctrl = 0

[State 0, Explod]
type = posadd
trigger1 = time > 20 && time%3 = 0
x = -3+6*(time%6 = 0)

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 3,0 + 2*(random%2)
channel = 3

[State -1, fatal]
type = screenbound
trigger1 = 1
value = 0
movecamera = 1,0

[State -1, fatal]
type = Changeanim
trigger1 = 1
value = 5000
elem = 2

[Statedef 3105]; p2 shakes 2
type    = S
movetype= H
physics = S
sprpriority = 2
ctrl = 0

[State -1, fatal]
type = screenbound
trigger1 = 1
value = 0
movecamera = 1,0

[State 200, 7]
type = playsnd
trigger1 = time%18 = 0
value = 3,8
channel = 3

[State -1, fatal]
type = Changeanim
trigger1 = time%18 < 12
value = 21238
elem = 3

[State -1, fatal]
type = Changeanim
trigger1 = time%18 >= 12
value = 21238
elem = 2

[Statedef 3106]; p2 dies
type    = S
movetype= H
physics = S
sprpriority = 2
anim = 5006
ctrl = 0

[State 200, 7]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 200, 7]
type = playsnd
trigger1 = time = 6
value = 4,1
channel = 3

[State 0, Explod]
type = explod
trigger1 = time = 1 && !selfanimexist(5723)
anim = 5006
sprpriority = 3
pos = 0,0
scale = 1.1*const(size.xscale),0.9*const(size.yscale)
ownpal = 0
removetime = 5

[State 0, Explod]
type = explod
trigger1 = time = 6 && !selfanimexist(5723)
anim = 5006
sprpriority = 3
pos = 0,2
scale = 1.6*const(size.xscale),0.8*const(size.yscale)
ownpal = 0
removetime = 5

[State 0, Explod]
type = explod
trigger1 = time = 11 && !selfanimexist(5723)
anim = 5006
sprpriority = 3
pos = -2,4
scale = 2*const(size.xscale),0.4*const(size.yscale)
ownpal = 0
removetime = 5

[State 0, Explod]
type = explod
trigger1 = time = 16 && !selfanimexist(5723)
anim = 5006
sprpriority = 3
pos = -4,6
scale = 2.2*const(size.xscale),0.1*const(size.yscale)
ownpal = 0
removetime = -1

[State 0, Explod]
type = explod
trigger1 = time = 16 && !selfanimexist(5723)
anim = 5006
sprpriority = 2
pos = -6,8
scale = 2.2*const(size.xscale),0.12*const(size.yscale)
ownpal = 0
removetime = -1


[State 0, Explod]
type = explod
trigger1 = time = 1 && selfanimexist(5723)
anim = 5723
sprpriority = 3
scale = const(size.xscale),const(size.yscale)
ownpal = 0
bindtime = 4

[State 200, 7]
type = lifeadd
trigger1 = time = 30
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 31
value = 5150
;---------------------------

[Statedef 3107]; blood falls
type    = S
movetype= I
physics = S
anim = 888
sprpriority = 0
ctrl = 0

[State 9251, blood]
type = posadd
trigger1 = root,stateno = 3103
x = -9
y = -8
persistent = 0

[State 0, Projectile]
type = Projectile
trigger1 = time%12 = 0
projanim = 3213 + 10*(root,numexplod(123) > 0) + 20*(root,numexplod(321) > 0)
projremanim = 3214 + 10*(root,numexplod(123) > 0) + 20*(root,numexplod(321) > 0)
projscale = 1,1
projremovetime = -1
velocity = 0,0
remvelocity = 0,0
accel = 0,0.2
projsprpriority = 4-2*(random%2)
offset = 3*(random%7-random%7),8*(random%7-random%7)
postype = p1
ownpal = 1
projheightbound = -240+root,var(57), root,var(57)


;------------------------
; fatal - heart <3 rip
;------------------------
[Statedef 3200]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
;anim = 0

[State 430, 31]
type = changeanim
trigger1 = Time < 30
value = anim
elem = animelemno(0)

[State 9130, SetFatal]
type = Varset
trigger1 = time = 1
V = 4
value = 1

[State 1200, chg]
type = changeanim
trigger1 = time = 30
value = 3200

[State var]
type = playsnd
trigger1 = anim = 3200 && animelem = 2
value = 31,4
channel = 3
persistent = 0

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = S, HA
hitflag = MAFD
sparkno = -1
p1stateno = 3201
p2stateno = 3203
hitsound  = 5,103
ground.cornerpush.veloff = -15
p2facing = 1

[State 200, 7]
type = changestate
trigger1 = time > 220;30
value = 0
ctrl = 1

[Statedef 3201]; cut ur heart out
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
sprpriority = 2


[State var]
type = playsnd
trigger1 = time = 0
value = 32,0
volumescale = 200

[State 0, Explod]
type = posadd
trigger1 = time > 59 && time%3 = 0
x = -4+8*(time%6 = 0)

[State 200, 7]
type = targetbind
trigger1 = 1
pos = 50, 0

[State 9251, blood]
type = Helper
trigger1 = time = 0
postype = p1
pos = 60, -95
facing = -1
stateno = 7150

[State var]
type = playsnd
trigger1 = time = 55 || time = 85
value = 32,1
volumescale = 200

[State var]
type = playsnd
trigger1 = time = 60 || time = 90
value = f5,19

[State 9251, blood]
type = Helper
trigger1 = time = 60 || time = 90
postype = p1
pos = 60, -95
stateno = 7400

[State 0, ribs]
type = explod
trigger1 = time = 1
trigger1 = target,authorname != "boss"
anim = 3210 + 10*(numexplod(123) > 0) + 20*(numexplod(321) > 0)
pos = -12,0
postype = p2
ID = 303
sprpriority = 1
ownpal = 1
bindtime = -1

[State 200, 7]
type = changeanim
trigger1 = target,authorname = "boss"
value = 222
elem = 3

[State 200, 7]
type = sprpriority
trigger1 = anim = 222
value = -1


[State 200, 7]
type = changestate
trigger1 = time = 120
value = 3202

[Statedef 3202]; pull it out
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
anim = 3201
sprpriority = 3

[State var]
type = playsnd
trigger1 = time = 0
value = f5,17
volumescale = 200


[State var]
type = playsnd
trigger1 = time = 0
value = 31,3
volumescale = 200

[State 9251, ENVSHAKE]
type = envshake
trigger1 = time = 0
time = 22
freq = 110
ampl = 6

[State 200, 7]
type = targetstate
trigger1 = time = 0
value = 3204

[State 0, heart0]
type = modifyexplod
trigger1 = time = 0
ID = 303
pos = -6,0
postype = p2

[State 9251, blood]
type = Helper
trigger1 = time = 0
postype = p1
pos = 80-12*(target,authorname = "boss"), -95-10*(target,authorname = "boss")
stateno = 7410

[State 9251, blood]
type = Helper
trigger1 = time = 20 || time = 40
postype = p1
pos = 80-12*(target,authorname = "boss"), -95-10*(target,authorname = "boss")
facing = -1
stateno = 7430

[State 9251, blood]
type = Helper
trigger1 = target,stateno = 5050
postype = p2
pos = 0, 0-7*(target,authorname = "boss")
stateno = 3206
persistent = 0

[State 0, heart]
type = explod
trigger1 = time = 0
anim = 3212 + 10*(numexplod(123) > 0) + 20*(numexplod(321) > 0)
pos = 43,-96
facing = -1
ID = 302
sprpriority = 2
removetime = -1
ownpal = 1
bindtime = -1
shadow = -1,-1,-1

[State 0, heart0]
type = modifyexplod
trigger1 = animelemno(0) = 1
ID = 302
pos = 45,-96
postype = p1

[State 0, heart0]
type = modifyexplod
trigger1 = animelemno(0) = 2
ID = 302
pos = 18,-94
postype = p1

[State 0, heart0]
type = modifyexplod
trigger1 = animelemno(0) = 3
ID = 302
pos = -18,-130
postype = p1

[State 0, heart0]
type = modifyexplod
trigger1 = animelemno(0) = 4
ID = 302
pos = -10,-126
postype = p1

[State 0, heart0]
type = modifyexplod
trigger1 = animelemno(0) = 5
ID = 302
pos = -43,-136
postype = p1

[State 0, heart0]
type = helper
trigger1 = animelem = 3
stateno = 3205
pos = -18,-130
postype = p1


[State 0, Explod]
type = removeexplod
trigger1 = target,stateno != [3203,3204]
ID = 303

[State 1000, 7]
type = playsnd
trigger1 = animelem = 4
value = f5,20

[State 0, Explod]
type = explod
trigger1 = animelem = 4
anim = 3202
sprpriority = 3
scale = const(size.xscale),const(size.yscale)
ownpal = 0
bindtime = -1
shadow = -1,-1,-1

[State 0, Explod]
type = explod
trigger1 = animelem = 5
anim = 3203
sprpriority = 1
scale = const(size.xscale),const(size.yscale)
ownpal = 0
bindtime = -1
shadow = -1,-1,-1


[State 200, 7]
type = varset
trigger1 = animelem = 4
v = 26
value = 1

[State 200, 7]
type = changestate
trigger1 = time = 120
value = 0
ctrl = 1
;-------------------------------

[Statedef 3203]; p2 shakes
type    = S
movetype= H
physics = S
sprpriority = 0
anim = 5000
ctrl = 0

[State 200, 7]
type = playsnd
trigger1 = time = 3
value = 3,11
channel = 3

[State 200, 7]
type = playsnd
trigger1 = time = 57
value = 4,1
channel = 3

[State -1, fatal]
type = screenbound
trigger1 = 1
value = 0
movecamera = 1,0

[State -1, fatal]
type = Changeanim
trigger1 = animtime = -1
value = anim
elem = animelemno(0)

[Statedef 3204]; p2 slides
type    = S
movetype= H
physics = S
sprpriority = 0
anim = 5005
ctrl = 0

[State -1, fatal]
type = posadd
trigger1 = time = 1
x = -20

[State 200, 7]
type = playsnd
trigger1 = time = 6
value = 3,0 + 2*(random%2)
channel = 3

[State -1, fatal]
type = Changeanim
trigger1 = animtime = -1
value = anim
elem = animelemno(0)

[State 200, 7]
type = lifeadd
trigger1 = time = 60
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 60
value = 5050
;---------------------------

[Statedef 3205]; blood falls
type    = S
movetype= I
physics = S
anim = 888
sprpriority = 0
ctrl = 0

[State 0, heart0]
type = bindtoparent
trigger1 = root,anim = 3201 && root,animelemno(0) = 4
pos = -10,-126

[State var]
type = playsnd
trigger1 = time%52 = 0
value = 32,2
volumescale = 200

[State 0, heart0]
type = bindtoparent
trigger1 = root,anim = 3201 && root,animelemno(0) = 5
pos = -43,-136

[State 0, Projectile]
type = Projectile
trigger1 = time%12 = 0 && time < 80
trigger2 = time%30 = 0 && time < 140
trigger3 = time%45 = 0
projanim = 3213 + 10*(root,numexplod(123) > 0) + 20*(root,numexplod(321) > 0)
projremanim = 3214 + 10*(root,numexplod(123) > 0) + 20*(root,numexplod(321) > 0)
projscale = 1,1
projremovetime = -1
velocity = 0,0
remvelocity = 0,0
accel = 0,0.2
projsprpriority = 5-4*(random%2)
offset = (random%5-random%5),10+(random%3-random%3)
postype = p1
ownpal = 1
projheightbound = -240+root,var(57), root,var(57)

[Statedef 3206]; blood up
type    = S
movetype= I
physics = S
ctrl = 0
anim = 888

[State 9251, blood]
type = Helper
trigger1 = enemy,prevstateno = 5050
postype = p2
pos = -29, 6
stateno = 7444
persistent = 0

[State 9251, blood]
type = Helper
trigger1 = time > 60 && time%60 = 20
postype = p2
pos = -29, -14
stateno = 7460

[State 0, ribs]
type = explod
trigger1 = enemy,prevstateno = 5050
anim = 3211 + 10*(root,numexplod(123) > 0) + 20*(root,numexplod(321) > 0)
pos = 0,-2-6*(enemy,authorname = "boss")
postype = p2
ID = 303
sprpriority = 4
ownpal = 1
bindtime = 1
persistent = 0

[State 200, 7]
type = destroyself
trigger1 = time = 200


;-------------------------------------
;Friendship... Friendship? Again?
;-------------------------------------

[Statedef 3700]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
;anim = 0
sprpriority = 0

[State 430, 31]
type = changeanim
trigger1 = Time < 30
value = anim
elem = animelemno(0)

[State 430, 31]
type = changeanim
trigger1 = Time = 30
value = 3700

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 3

[State 430, 31]
type = playsnd
trigger1 = anim = 3700 && animelem = 7
value = f5, 191
volumescale = 80

[State 430, 31]
type = changeanim
trigger1 = Time = 120
value = 3701

[State 430, 31]
type = changeanim
trigger1 = Time = 200
value = 9000

[State 430, 31]
type = playsnd
trigger1 = anim = 3701 && animelem = 2
value = 33, 2
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = anim = 3701 && animelem = 4
value = 33, 3
volumescale = 60

[State 430, 31]
type = playsnd
trigger1 = anim = 9000
value = 33, 0
volumescale = 200
persistent = 0

[State 430, 31]
type = stopsnd
trigger1 = time = 119
channel = -1
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = time = 120
value = f5, 50
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = anim = 9000
anim = 3702
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
ownpal = 0
ignorehitpause = 1
removetime = -1
shadow = -1,-1,-1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 9000
anim = 3703
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 4
ownpal = 1
ignorehitpause = 1
removetime = -1
shadow = -1,-1,-1
persistent = 0

[State 9130, SetFatal]
type = Varset
trigger1 = anim = 9000
V = 26
value = 1

[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = -1
p2stateno = 3701

[State 430, 31]
type = playsnd
trigger1 = movehit = 66
value = 33, 1
volumescale = 200
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = movehit = 72
value = f5, 192
volumescale = 200

[State 9130, SetFatal]
type = envcolor
trigger1 = movehit = 70
value = 255,255,255
time = 6

[State 9130, SetFatal]
type = envshake
trigger1 = movehit = 70
ampl = 6
freq = 80
time = 22

[State 200, 7]
type = selfstate
trigger1 = movehit > 150
value = 0
ctrl = 1


[Statedef 3701]
type    = S
movetype= H
physics = S
juggle  = 2
ctrl = 0
velset = 0,0

[State 430, 31]
type = stopsnd
trigger1 = time < 30
channel = 3

[State 430, 31]
type = turn
trigger1 = Time = 70 && p2dist x < 0

[State 430, 31]
type = changeanim
trigger1 = Time = 70
value = 21238

[State 430, 31]
type = playsnd
trigger1 = time = 69
value = 3, 8
channel = 3

[State 430, 31]
type = playsnd
trigger1 = time = 70
value = 3, 11
channel = 3

[State 430, 31]
type = velset
trigger1 = Time > 70
x = -2

[State 430, 31]
type = changeanim
trigger1 = time = 92
value = 888

[State 430, 31]
type = velset
trigger1 = anim = 888
x = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 888
anim = 5007
;ID = 3777
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
ownpal = 0
ignorehitpause = 1
removetime = -1
shadow = -1,-1,-1
persistent = 0

[State 9130, SetFatal]
type = Varset
trigger1 = anim = 888
V = 26
value = 1

[State 3010, 1]
type = lifeadd
trigger1 = time = 120
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 121
value = 5150



;-------------------------------------
;Animality
;-------------------------------------

[Statedef 3800]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 0

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 4

[State 430, 31]
type = changeanim
trigger1 = Time < 60
value = anim
elem = animelemno(0)

[State 430, 31]
type = changeanim
trigger1 = Time = 60
value = 3800

[State 430, 31]
type = palfx
trigger1 = Time = 50
add = 45,-96,-75
color = 0
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 40
add = 30,-64,-50
color = 90
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 30
add = 15,-32,-25
color = 160
time = 10

[State 430, 31]
type = playsnd
trigger1 = Time = 50
value = f5,51

[State 430, 31]
type = posadd
trigger1 = anim = 3800 && animelem = 9
x = -10
y = 35

[State 430, 31]
type = playsnd
trigger1 = anim = 3800 && animelem = 12
value = f5,156
volumescale = 60


[State 430, 31]
type = playsnd
trigger1 = Time = 100
value = f5,52
channel = 1

[State 0, Explod]
type = posadd
trigger1 = time > 150
y = -1

[State 9130, SetFatal]
type = changestate
trigger1 = time = 245
value = 3821

[Statedef 3821]; BOP attacks
type    = A
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 3,1
anim = 3801
sprpriority = -1

[State 430, 31]
type = playsnd
trigger1 = Time = 0
value = f5,52
channel = 1
volumescale = 200
loop = 1

[State 430, 31]
type = playsnd
trigger1 = time = 4
value = f5,151

[State 430, 31]
type = playsnd
trigger1 = time = 3
value = 34,0
volumescale = 160

[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = 5,141
p1stateno = 3802
p2stateno = 3803
sprpriority = 0
p2sprpriority = 2
p2facing = 1

[Statedef 3802]; BOP goes up
type    = S
movetype= I
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3802
sprpriority = 0

[State 430, 31]
type = posset
trigger1 = time = 0
y = var(57)-30

[State 2, Upperblood]
type = Helper
trigger1 = time = 0
stateno = 7400
pos = 0,-60
;facing = -1
postype = p1
ignorehitpause = 1
persistent = 0


[State 2, Upperblood]
type = targetbind
trigger1 = time = 0
time = 89
pos = -25,30

[State 430, 31]
type = varset
trigger1 = time = 120
v = 26
value = 1

[State 430, 31]
type = veladd
trigger1 = time > 12
y = -0.1

[State 430, 31]
type = playsnd
trigger1 = animelem = 2
value = f5,156
volumescale = 60

[State 6500, bone]
type = helper
trigger1 = time > 90 && time < 170 && gametime%3 = 0
stateno = 7470
pos = -120,0

[State 6500, bone]
type = helper
trigger1 = target,anim = 6704
stateno = 7450
pos = 0,-70-15*(target,authorname = "boss")
postype = p2
persistent = 0

[State 6500, bone]
type = helper
trigger1 = time > 90 && gametime%5 = 0
stateno = 7202
pos = 5*(random%5 - random%5),0

[State 6500, bone]
type = playsnd
trigger1 = time > 90 && time < 160 && gametime%7 = 0
value = f5,18

[State 200, 7]
type = posset
trigger1 = time = 200
y = var(57)

[State 430, 31]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 200, 7]
type = selfstate
trigger1 = time = 200
value = 0
ctrl = 1


[Statedef 3803]; p2 caught
type    = S
movetype= H
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 21238
sprpriority = 2

[State 430, 31]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 430, 31]
type = changeanim
trigger1 = time = 3
value = 6704

[State 0, Explod]
type = Explod
trigger1 = anim = 6704
anim = 6705
ID = 303
bindtime = -1
removetime = 87
scale = const(size.xscale),const(size.yscale)
sprpriority = 3
shadow = -1,-1,-1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 6704
anim = 5812
ID = 3333
pos = 0,0
bindtime = 1
removetime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
shadow = -1,-1,-1
persistent = 0

[State 2, Upperblood]
type = playsnd
trigger1 = time = 3
value = 3,8
channel = 3

[State 2, Upperblood]
type = playsnd
trigger1 = time = 4 && anim = 6704
value = 4,1
channel = 3

[State 2, Upperblood]
type = playsnd
trigger1 = time = 90 && anim != 6704
value = 3,0+2*(random%2)
channel = 3


[State 430, 31]
type = changestate
trigger1 = time = 90
value = 3804

[Statedef 3804]; p2 off
type    = S
movetype= H
physics = S
ctrl = 0
velset = 0,0
anim = 888

[State 430, 31]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 430, 31]
type = posset
trigger1 = time = 0
y = var(57)

[State 430, 31]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 3010, 1]
type = lifeadd
trigger1 = time = 10
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 11
value = 5150
