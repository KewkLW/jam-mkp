;------------------------
; fatal - shaolin soccer
;------------------------
[Statedef 3000]
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 0,0

[State 9130, SetFatal]
type = posset
trigger1 = time = 0
y = var(57)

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
value = 3000
elem = 1+2*(anim = [10,12])

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = S, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3002
hitsound   = 5,0
p2facing = 1
envshake.time = 30
envshake.freq = 70
envshake.ampl = 4

[State 9251, blood]
type = Helper
trigger1 = movehit = 2 || movehit = 14
postype = p1
pos = 60,-110-10*(target,authorname = "boss")
stateno = 7460
;persistent = 0

[State 1200, chg]
type = playsnd
trigger1 = anim = 3000 && animelem = 4
value = 2,17
channel = 3

[State 1200, chg]
type = veladd
trigger1 = anim = 3000 && animelem = 14
x = -6
y = -9

[State 1200, chg]
type = playsnd
trigger1 = anim = 3000 && animelem = 7
value = f5,15

[State 1200, chg]
type = playsnd
trigger1 = anim = 3000 && animelem = 14
value = f5,154

[State 1200, chg]
type = veladd
trigger1 = anim = 3000 && animelemtime(14) > 0
y = 0.5


[State 200, 7]
type = changestate
trigger1 = pos y > var(57) && vel y > 0
value = 3001

[Statedef 3001]; fussballspielen
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 3001
sprpriority = 0

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = f20,0

[State 200, 7]
type = posset
trigger1 = time = 0
y = var(57)

[State 1200, chg]
type = playsnd
trigger1 = animelem = 2
value = 4,13
channel = 3

[State 1200, chg]
type = playsnd
trigger1 = animelem = 3
value = 30,0

[State 1200, chg]
type = playsnd
trigger1 = animelem = 8 || animelem = 9
value = f20,12
volumescale = 200

[State 200, 7]
type = targetstate
trigger1 = animelem = 7
value = 3003

[State 200, 7]
type = targetbind
trigger1 = animelem = 7
pos = 50,-125
time = 1

[State 200, 7]
type = targetstate
trigger1 = animelem = 7 && p2dist x < -30
value = 3004

[State 0, Explod]
type = veladd
trigger1 = animelem = 3
x = 3

[State 0, Explod]
type = velset
trigger1 = animelem = 9
x = 0


[State 1000, 7]
type = playsnd
trigger1 = animelem = 7
value = f5,103

[State 1200, chg]
type = playsnd
trigger1 = animelem = 7
value = 20,1
volumescale = 200

[State 0, Explod]
type = explod
trigger1 = target,stateno = 3003
anim = 3010
sprpriority = 2-4*(random%2)
scale = 0.5,0.4
ownpal = 1
random = 6,12
postype = p2
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1

[State 0, Explod]
type = explod
trigger1 = target,stateno = 3004
anim = 3011
sprpriority = 4
scale = 0.8,1
ownpal = 1
pos = 0,-80
postype = p2
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
persistent = 0

[State 6500, hand]
type = helper
triggerall = target,stateno = 3004
trigger1 = target,time = 2
trigger2 = target,time = 1
stateno = 6903+1*(target,time = 1)
postype = p2
pos = 0,-90

[State 6500, foot]
type = helper
triggerall = target,stateno = 3004
trigger1 = target,time = 2
trigger2 = target,time = 1
stateno = 6905+1*(target,time = 1)
postype = p2
pos = 0,-10

[State 6500, bone]
type = helper
trigger1 = target,stateno = 3004
stateno = 6907
postype = p2
pos = 0,-60

[State 6500, bone]
type = helper
trigger1 = target,stateno = 3004
stateno = 6908
postype = p2
pos = 0,-60

[State 6500, bone]
type = helper
trigger1 = target,stateno = 3004
stateno = 3005
postype = p2
pos = 0,-70
size.xscale = 0.8
size.yscale = 0.8

[State 6500, blood]
type = helper
trigger1 = target,stateno = 3004
stateno = 7442
postype = p2
pos = 0,-50
persistent = 0

[State 6500, blood]
type = null;helper
trigger1 = target,stateno = 3004
stateno = 7440
postype = p2
pos = 0,-80
persistent = 0

[State 1200, chg]
type = playsnd
trigger1 = target,stateno = 3004
value = 30,1
volumescale = 200
persistent = 0

[State 200, 7]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1
;-------------------------------

[Statedef 3002]; p2 shakes
type    = S
movetype= H
physics = N
sprpriority = 2
anim = 43051
ctrl = 0
facep2 = 1

[State 1200, chg]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0

[State 0, Explod]
type = envcolor
trigger1 = time = 0
value = 255,255,255
time = 2

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 3,0 + 2*(random%2)
channel = 3

[State 0, Explod]
type = explod
trigger1 = time = 0
ID = 323
anim = ifelse(selfanimexist(6700), 6700, 701)
sprpriority = 0
scale = const(size.xscale),const(size.yscale)
ownpal = 0
pos = 60,0
postype = p2
facing = -1
bindtime = 1
removetime = -1;16
shadow = -1,-1,-1

[State 0, Explod]
type = null;explod
trigger1 = time = 16 
ID = 323
anim = ifelse(selfanimexist(6700), 6700, 701)
sprpriority = 0
scale = const(size.xscale),const(size.yscale)
ownpal = 0
pos = 60,0
postype = p2
facing = -1
bindtime = 1
shadow = -1,-1,-1

[State -1, fatal]
type = varset
trigger1 = time = 0
v = 11
value = pos x

[State -1, fatal]
type = posadd
trigger1 = time = 0 
y = -120

[State -1, fatal]
type = veladd
trigger1 = time = 0
x = 3
y = -12

[State -1, fatal]
type = veladd
trigger1 = time > 1
y = 0.3

[Statedef 3003]; head flies
type    = A
movetype= H
physics = N
sprpriority = 2
anim = 6612
ctrl = 0

[State 1200, chg]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0

[State -1, fatal]
type = angledraw
trigger1 = 1
value = 12*time

[State -1, fatal]
type = velset
trigger1 = time = 0
x = -11
y = 2

[State -1, fatal]
type = changestate
trigger1 = time > 17
value = 3004

[Statedef 3004]; p2 dies
type    = S
movetype= H
physics = S
anim = 888
velset = 0,0
ctrl = 0

[State 1200, chg]
type = playsnd
trigger1 = time < 3
value = f5,35

[State 200, 7]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 200, 7]
type = posset
trigger1 = time = 0
y = var(57)

[State 0, Explod]
type = envcolor
trigger1 = time = 0 || time = 8
value = 255,255,255
time = 4

[State 0, Explod]
type = envshake
trigger1 = time = 0
time = 60
ampl = 6
freq = 90

[State 0, Explod]
type = removeexplod
trigger1 = time = 0
ID = 323

[State 200, 7]
type = lifeadd
trigger1 = time = 10
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 11
value = 5150


;---------------------------

[Statedef 3005]; fragment
type    = S
movetype= I
physics = N
anim = 3012
sprpriority = 2
ctrl = 0

[State 0, Pr]
type = changeanim
trigger1 = time = 0
value = anim
elem = 1+random%11

[State 200, 7]
type = veladd
trigger1 = time = 0
y = -7-0.5*(random%7)
x = 0.5*(random%7-random%7)

[State 200, 7]
type = veladd
trigger1 = time > 0
y = 0.3

[State 200, 7]
type = selfstate
trigger1 = pos y > root,var(57) && vel y > 0
value = 3006

[Statedef 3006]; fragment 2
type    = S
movetype= I
physics = S
sprpriority = 3
ctrl = 0

[State 200, 7]
type = playsnd
trigger1 = time = 0 && random%2 = 0
value = 30,2

[State 200, 7]
type = velmul
trigger1 = time = 0
x = 0.8
y = -0.67

[State 200, 7]
type = veladd
trigger1 = time > 0
y = 0.3

[State 200, 7]
type = selfstate
trigger1 = pos y > root,var(57) && vel y > 0
value = 3007

[Statedef 3007]; fragment 3
type    = S
movetype= I
physics = S
anim = 3013
velset = 0,0
sprpriority = 3
ctrl = 0

[State 200, 7]
type = playsnd
trigger1 = time = 0 && random%2 = 0
value = 30,3

[State 200, 7]
type = destroyself
trigger1 = animtime = 0
;=============================================

;------------------------
; fatal - incineration
;------------------------
[Statedef 3100]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 0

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
value = 3110


[State 0, Explod]
type = explod
trigger1 = anim = 3110 && animelem = 4
anim = 3101
scale = const(size.xscale), const(size.yscale)
sprpriority = 1
ownpal = 1
bindtime = 40
removetime = 90
vel = 0,-8

[State 200, 7]
type = playsnd
trigger1 = anim = 3110 && animelem = 2
value = 14,0
channel = 3

[State 200, 7]
type = playsnd
trigger1 = anim = 3110 && animelem = 4
value = 20,0
volumescale = 200

[State 200, 7]
type = playsnd
trigger1 = anim = 3110 && animelem = 6
value = 30,4
volumescale = 200

[State 1200, chg]
type = changestate
trigger1 = time = 120
value = 3101

[Statedef 3101]
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 0,11
sprpriority = -2
anim = 3102

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 30,5
volumescale = 200

[State 1200, chg]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0

[State 1200, chg]
type = posadd
trigger1 = time = 0
x = p2dist x - 1
y = -320

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = S, HA
hitflag = MAFD
sparkno = -1
p1stateno = 3102
p2stateno = 3105
hitsound   = -1
p2facing = -1
numhits = 0

[Statedef 3102]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = -2
anim = 888

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 20,1
volumescale = 200

[State ]
type = posset
trigger1 = time = 0
y = var(57)

[State ]
type = targetbind
trigger1 = time = 0
pos = 0,0
time = 0

[State 0, Explod]
type = explod
trigger1 = time > 30
anim = 3010
sprpriority = 2-4*(random%2)
scale = 0.3,0.3
ownpal = 1
pos = 0,-90
random = 12,40
postype = p2
vel = 0.3*(random%7-random%7),-5
accel = 0,0.02
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3

[State 200, 7]
type = playsnd
trigger1 = time = 30
value = 30,6
volumescale = 200

[State 0, Explod]
type = explod
trigger1 = time = 80
anim = 3103
;scale = const(size.xscale), const(size.yscale)
sprpriority = 4
ownpal = 1
bindtime = 1
pos = 0,4

[State 0, Explod]
type = explod
trigger1 = time = 80
anim = 3104
scale = 0.8, 0.7
pos = 0,-60
facing = -1
sprpriority = 3
ownpal = 1
bindtime = 1
vel = 0,-2
accel = 0,0.02

[State 0, HitOverride]
type = selfstate
trigger1 = time = 90
value = 3103

[Statedef 3103]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 2
anim = 3106

[State 200, 7]
type = playsnd
trigger1 = time < 2
value = 30,7
volumescale = 200

[State 0, Explod]
type = explod
trigger1 = time < 20
anim = 3010
sprpriority = 3-4*(random%2)
scale = 0.4,0.3
ownpal = 1
pos = 0,-120
random = 12,6
postype = p2
vel = 0.5*(random%7-random%7),-5
accel = 0,0.02
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3

[State ]
type = envcolor
trigger1 = time = 0
value = 255,255,255
time = 2

[State ]
type = targetstate
trigger1 = time = 0
value = 3106

[State 6500, bone]
type = helper
trigger1 = time < 4
stateno = 7470
postype = p2
pos = 0,-120
facing = 1-2*(gametime%2 = 0)

[State 200, 7]
type = playsnd
trigger1 = animelem = 2
value = 4,10
channel = 3


[State 200, 7]
type = playsnd
trigger1 = animelemtime(2) = 1
value = 15,0 + random%4
channel = 3

[State ]
type = offset
trigger1 = p2name = "kano"
y = -5

[State ]
type = offset
trigger1 = p2name = "sonya" || p2name = "sareena"
y = 5

[State ]
type = offset
trigger1 = p2name = "jax"
x = -4+8*(facing = -1)
y = -5

[State ]
type = offset
trigger1 = p2name = "nightwolf"
x = -2

[State ]
type = offset
trigger1 = p2name = "subzero"
y = 2

[State ]
type = offset
trigger1 = p2name = "stryker" || p2name = "raiden"
y = -8

[State ]
type = offset
trigger1 = p2name = "sindel"
x = -3+6*(facing = -1)
y = 5

[State ]
type = offset
trigger1 = p2name = "kung lao" || p2name = "fujin"
x = 2-4*(facing = -1)
y = -4

[State ]
type = offset
trigger1 = p2name = "kabal"
x = -2+4*(facing = -1)
y = -2

[State ]
type = offset
trigger1 = p2name = "sheeva"
x = -5+10*(facing = -1)
y = -9

[State ]
type = offset
trigger1 = p2name = "shang tsung"
x = -2+4*(facing = -1)
y = 5

[State ]
type = offset
trigger1 = p2name = "liu_kang"
x = -6+12*(facing = -1)
y = -1

[State ]
type = offset
trigger1 = p2name = "kitana" || p2name = "mileena" || p2name = "jade"
trigger2 = p2name = "khameleon" || p2name = "skarlet" || p2name = "tanya"
x = 2-4*(facing = -1)
y = 2

[State ]
type = offset
trigger1 = p2name = "scorpion" || p2name = "reptile" || p2name = "ermac"
trigger2 = p2name = "original sub-zero" || p2name = "klassic_sub-zero" || p2name = "absolute_zero"
trigger3 = p2name = "human smoke" || p2name = "noob saibot" || p2name = "rain" || p2name = "hotaru"
x = -2+4*(facing = -1)
y = 1

[State ]
type = offset
trigger1 = p2name = "tremor"
x = -2+4*(facing = -1)
y = -2

[State ]
type = offset
trigger1 = p2name = "johnny cage"
x = -8+16*(facing = -1)
y = -1

[State ]
type = offset
trigger1 = p2name = "baraka"
x = -4+8*(facing = -1)
y = -7

[State ]
type = offset
trigger1 = p2name = "reiko"
y = -1

[State ]
type = offset
trigger1 = p2name = "drahmin"
y = 1

[State ]
type = offset
trigger1 = p2name = "quan chi"
x = 2-4*(facing = -1)
y = -5

[State ]
type = offset
trigger1 = p2name = "shao kahn"
x = -3+6*(facing = -1)
y = -15

[State 0, Explod]
type = explod
trigger1 = time = 86
anim = 3103
;scale = const(size.xscale), const(size.yscale)
sprpriority = 5
ownpal = 1
bindtime = 1
pos = 0,5

[State ]
type = selfstate
trigger1 = time = 90
value = 3104


[Statedef 3104]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 2
anim = 888

[State 200, 7]
type = playsnd
trigger1 = time < 3
value = 30,8
volumescale = 200

[State ]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State ]
type = targetstate
trigger1 = time = 0
value = 3004


[State ]
type = Helper
trigger1 = time = 0
helpertype = Normal
stateno = 7442
pos = 0, -80
postype = p1
persistent = 0
ignorehitpause = 1
ownpal = 1

[State 0, Explod]
type = explod
trigger1 = time = 9
anim = 3105
sprpriority = 3
scale = const(size.xscale),const(size.yscale)
ownpal = 0
bindtime = 1
shadow = -1,-1,-1

[State 6500, bone]
type = helper
trigger1 = target,stateno = 3004
stateno = 6907
postype = p2
pos = 0,-80

[State 6500, bone]
type = helper
trigger1 = target,stateno = 3004
stateno = 7478
postype = p2
pos = 0,-80

[State 6500, bone]
type = helper
trigger1 = target,stateno = 3004
stateno = 7475
postype = p2
pos = 0,-80

[State 6500, bone]
type = helper
trigger1 = target,stateno = 3004
stateno = 3005
postype = p2
pos = 0,-100
size.xscale = 0.8
size.yscale = 0.8

[State 0, Explod]
type = explod
trigger1 = time < 30
anim = 3010
sprpriority = 4-4*(random%2)
scale = 0.3,0.3
ownpal = 1
pos = 0,-90
random = 22,30
postype = p1
vel = 0.5*(random%7-random%7),-5
accel = 0,0.02
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3

[State 200, 7]
type = changestate
trigger1 = time = 60
value = 0
ctrl = 1


;----------------
[Statedef 3105]; p2 shakes
type    = S
movetype= H
physics = S
sprpriority = 1
ctrl = 0

[State 200, 7]
type = palfx
trigger1 = time = 0
add = 128,30,-15
sinadd = 128,30,-15,60
time = 30

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 3,8
channel = 3

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 3,11
channel = 3

[State 200, 7]
type = posadd
trigger1 = time%3 = 0 && time > 30
x = -3+6*(time%6 = 3)

[State 200, 7]
type = envshake
trigger1 = time = 80
ampl = 4
freq = 70
time = 30

[State 200, 7]
type = changeanim
trigger1 = 1
value = 5300
elem = animelemno(0)


[Statedef 3106]; p2 loses his head
type    = S
movetype= H
physics = S
sprpriority = 0
anim = 888
ctrl = 0

[State 0, Explod]
type = stopsnd
trigger1 = time = 0
channel = 3

[State 0, Explod]
type = explod
trigger1 = time%30 = 1
anim = 701
sprpriority = 0
pos = -2-6*(name = "nightwolf"||name = "johnny cage"||name = "jax"),0
scale = const(size.xscale),const(size.yscale)
ownpal = 0
bindtime = -1
facing = -1
removetime = 30
shadow = -1,-1,-1








;------------------------
; fatal - supercombo finish
;------------------------
[Statedef 3200]
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 2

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

[State 200, 7]
type = playsnd
trigger1 = time = 30
value = 20,4
;volumescale = 200

[State 200, 7]
type = playsnd
trigger1 = time = 30
value = 1,0
channel = 3

[State 1200, chg]
type = veladd
trigger1 = anim = 3200 && animelem = 2
x = 11

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = S, HA
hitflag = MAFD
sparkno = -1
p1stateno = 3201
p2stateno = 3203
hitsound   = 5,100
p2facing = 1

[Statedef 3201]
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3201
sprpriority = 2

[State 200, 7]
type = sprpriority
trigger1 = animelem = 3 || animelem = 23
value = 0

[State 200, 7]
type = sprpriority
trigger1 = animelem = 14
value = 2

[State 200, 7]
type = posadd
trigger1 = time = 1 || animelem = 14 || animelem = 23
x = 10

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 30,6
volumescale = 200

[State 200, 7]
type = playsnd
trigger1 = time = 30
value = 30,9
channel = 0

[State 200, 7]
type = playsnd
trigger1 = time = 60
value = 14,10
channel = 3
volumescale = 200

[State 1200, BoltFat]
type = Hitdef
trigger1 = animelem = 6 || animelem = 10
attr = S, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3204
hitsound   = s30,10
sprpriority = 0
p2sparpriority = 1
envshake.time = 6
envshake.freq = 110
envshake.ampl = 4
numhits = 0

[State 1200, BoltFat]
type = Hitdef
trigger1 = animelem = 17 || animelem = 20
attr = S, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3205
hitsound   = s30,10
sprpriority = 2
p2sparpriority = 1
envshake.time = 6
envshake.freq = 110
envshake.ampl = 4
numhits = 0

[State 0, Explod]
type = explod
trigger1 = 1
anim = 3010
sprpriority = 3-4*(random%2)
scale = 0.3,0.3
ownpal = 1
pos = -10,-100
random = 30,40
postype = p1
vel = 0.5*(random%7-random%7),-3
accel = 0,0.02
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 4
trans = addalpha
alpha = 160,256

[State 0, Explod]
type = explod
trigger1 = time%3 = 0
anim = 1005
sprpriority = 2-2*(random%2)
scale = 0.6,0.8
ownpal = 1
pos = -10,-90
random = 12,40
postype = p2
vel = 0.3*(random%7-random%7),-5
accel = 0,0.02
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3

[State 0, hlp]
type = helper
trigger1 = movecontact = 2
trigger1 = animelemno(0) = 10 || animelemno(0) = 20
stateno = 7400
pos = -13,-100
postype = p2
facing = -1

[State 200, 7]
type = changestate
trigger1 = time > 120 && animtime = 0
value = 3202

[Statedef 3202]
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3202
sprpriority = 2

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 30,6
volumescale = 200

[State 200, 7]
type = null;playsnd
trigger1 = time < 2
value = 30,7
volumescale = 200

[State 200, 7]
type = stopsnd
trigger1 = time = 7
channel = 0

[State 0, Explod]
type = explod
trigger1 = time < 40
anim = 3010
sprpriority = 3-2*(random%2)
scale = 0.3,0.3
ownpal = 1
pos = -10,-110
random = 30,50
postype = p1
vel = -5-0.5*(random%7-random%7),-3
accel = 0,0.02
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3

[State 0, Explod]
type = explod
trigger1 = 1
anim = 1005
sprpriority = 4
scale = 1,0.3
ownpal = 1
pos = 60+8*time,0
random = 40,6
postype = p1
vel = -6-0.3*(random%7-random%7),-1
accel = 0.02,0.02
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1

[State 0, Explod]
type = explod
trigger1 = 1
anim = 1005
sprpriority = 3
scale = 0.6,0.8
ownpal = 1
pos = 80+8*time,-80
random = 12,40
postype = p1
vel = -3,0.3*(random%7-random%7)
accel = 0.02,0
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1


[State 200, 7]
type = targetstate
trigger1 = time = 0
value = 3206

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = f5,21

[State 200, 7]
type = playsnd
trigger1 = time = 50
value = 30,11
volumescale = 200

[State 200, 7]
type = playsnd
trigger1 = animelem = 3
value = f20,0

[State 200, 7]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1


;-------------------------------

[Statedef 3203]; p2 stumbled
type    = S
movetype= H
physics = S
sprpriority = 1
anim = 21238
ctrl = 0

[State 200, 7]
type = playsnd
trigger1 = time = 3
value = 3,0 + 2*(random%2)
channel = 3

[State 200, 7]
type = playsnd
trigger1 = time = 4
value = 3,12
channel = 3

[Statedef 3204]; p2 hit 1
type    = S
movetype= H
physics = S
sprpriority = 1
anim = 5011
ctrl = 0

[State 200, 7]
type = envcolor
trigger1 = time = 0
value = 255,255,255
time = 1

[Statedef 3205]; p2 hit 2
type    = S
movetype= H
physics = S
sprpriority = 1
anim = 5001
ctrl = 0

[State 200, 7]
type = envcolor
trigger1 = time = 0
value = 255,255,255
time = 1

[Statedef 3206]; p2 dies
type    = S
movetype= H
physics = N
velset = -8,0
anim = 888
ctrl = 0

[State 200, 7]
type = envcolor
trigger1 = time = 0 || time = 4
value = 255,255,255
time = 2

[State 200, 7]
type = playsnd
trigger1 = time = 2
value = 4,1
channel = 3

[State 200, 7]
type = envshake
trigger1 = time = 0
time = 60
ampl = 2
freq = 90

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 5030
bindtime = 12
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
vel = -8,0
accel = -0.125,0
ownpal = 0
ignorehitpause = 1
removetime = 90
shadow = -1,-1,-1

[State 200, 7]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 200, 7]
type = velset
trigger1 = time = 12
x = 0


[State 200, 7]
type = envshake
trigger1 = time = 60
time = 32
ampl = 8
freq = 90

[State 200, 7]
type = null;playsnd
trigger1 = time = 60
value = 3,8
channel = 3

[State 200, 7]
type = null;playsnd
trigger1 = time = 60
value = 3,11
channel = 3

[State 200, 7]
type = lifeadd
trigger1 = time = 60
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 61
value = 5150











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
sprpriority = 0

[State 430, 31]
type = changeanim
trigger1 = Time < 60
value = anim
elem = animelemno(0)

[State 430, 31]
type = changeanim
trigger1 = Time = 60
value = 3700

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 3


[State 430, 31]
type = stopsnd
trigger1 = anim = 3700 && animelem = 3
channel = -1

[State 430, 31]
type = playsnd
trigger1 = anim = 3700 && animelem = 2
value = 30, 12
volumescale = 200

[State 430, 31]
type = playsnd
trigger1 = anim = 3700 && animelem = 3
value = f5, 50
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = anim = 3700 && animelem = 10
anim = 3701
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
ownpal = 0
ignorehitpause = 1
removetime = -1
shadow = -1,-1,-1


[State 9130, SetFatal]
type = Varset
trigger1 = anim = 3700 && animelem = 10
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

[State 0, Explod]
type = Explod
trigger1 = anim = 3700 && animelem = 2
anim = 3702
pos = 20,-170
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = -2
ownpal = 1
ignorehitpause = 1
removetime = -1

[State 200, 7]
type = selfstate
trigger1 = time = 300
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

[State 0, Explod]
type = Explod
trigger1 = animtime = 0
anim = anim
ID = 3777
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
ownpal = 0
ignorehitpause = 1
persistent = 0
removetime = -1
shadow = -1,-1,-1

[State 9130, SetFatal]
type = Varset
trigger1 = animtime = 0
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
add = -90,6,-69
color = 0
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 40
add = -60,4,-46
color = 90
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 30
add = -30,2,-23
color = 160
time = 10

[State 430, 31]
type = playsnd
trigger1 = Time = 30
value = 31,0
volumescale = 200
channel = 3

[State 430, 31]
type = playsnd
trigger1 = Time = 50
value = f5,51

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 4

[State 9130, SetFatal]
type = envshake
trigger1 = time = 90
time = 90
ampl = 2
freq = 90


[State 9130, SetFatal]
type = changestate
trigger1 = time = 180
value = 3801

[Statedef 3801]; dragon attacks
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3801

[State 430, 31]
type = playsnd
trigger1 = Time = 0
value = f5,52
channel = 1
volumescale = 200
loop = 1


[State 430, 31]
type = playsnd
trigger1 = animelem = 5
value = 31,1
volumescale = 200
channel = 3

[State 9130, SetFatal]
type = envshake
trigger1 = animelem = 5
time = 16
ampl = 3
freq = 90

[State 430, 31]
type = playsnd
trigger1 = animelem = 6
value = f5,151


[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
p2stateno = 3803
hitsound = s31,3
p2facing = 1
sprpriority = 5
envshake.time = 70
envshake.ampl = 6
envshake.freq = 70
ground.cornerpush.veloff = -25

[State 430, 31]
type = targetbind
trigger1 = movehit
pos = 100,0
time = 12
persistent = 0

[State 430, 31]
type = helper
trigger1 = movehit
pos = 100,-70
postype = p1
stateno = 7440 + 2*(target,selfanimexist(5812) = 0)
persistent = 0



[State 430, 31]
type = helper
trigger1 = movehit = 2
pos = 0,-80
postype = p2
stateno = 7450

[State 430, 31]
type = helper
trigger1 = movehit = 2 || movehit = 12 || movehit = 22
trigger1 = target,selfanimexist(5812) = 1
pos = 0,-80
postype = p2
stateno = 7460

[State 430, 31]
type = helper
trigger1 = movehit = 2
trigger1 = target,selfanimexist(5812) = 0
pos = 0,-80
postype = p2
stateno = 6900


[State 430, 31]
type = helper
trigger1 = movehit = [2,7]
trigger1 = target,selfanimexist(5812) = 1
pos = 90,-80
stateno = 7470
facing = 1-2*(gametime%2 = 0)


[State 430, 31]
type = playsnd
trigger1 = movehit = 2
value = 30,7
volumescale = 200


[State 430, 31]
type = sprpriority
trigger1 = movehit = 40
value = 1

[State 200, 7]
type = selfstate
trigger1 = time = 120
value = 3802


[Statedef 3802]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3802
sprpriority = 1

[State 430, 31]
type = playsnd
trigger1 = time = 3
value = 31,2
channel = 3

[State 430, 31]
type = changeanim
trigger1 = time = 47
value = 0


[State 430, 31]
type = palfx
trigger1 = Time = 47
add = -90,6,-69
color = 0
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 57
add = -60,4,-46
color = 90
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 67
add = -30,2,-23
color = 160
time = 10

[State 430, 31]
type = playsnd
trigger1 = Time = 37
value = f5,51

[State 200, 7]
type = selfstate
trigger1 = time = 77
value = 0
ctrl = 1

[Statedef 3803]; p2 dead
type    = S
movetype= H
physics = N
sprpriority = 0
anim = 888
ctrl = 0
facep2 = 1

[State 200, 7]
type = playsnd
trigger1 = time = 3
value = 4,1
channel = 3


[State 0, Explod]
type = explod
trigger1 = time = 0
anim = 5812+(selfanimexist(5813) = 1)
sprpriority = 0+2*(selfanimexist(5813) = 1)
pos = 0,0
scale = const(size.xscale),const(size.yscale)
ownpal = 0
bindtime = 12
shadow = -1,-1,-1
persistent = 0

[State 200, 7]
type = playsnd
trigger1 = time = 85 && selfanimexist(5813) = 1
value = f7,0

[State 200, 7]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 200, 7]
type = lifeadd
trigger1 = time = 90
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 91
value = 5150


;========================================================

;-------------------------------------
; Hara-kiri
;-------------------------------------

[Statedef 3500]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 1

[State 430, 31]
type = changeanim
trigger1 = Time = 0
value = 3500
elem = animelemno(0)

[State 430, 31]
type = changeanim
trigger1 = Time = 60
value = 3100

[State 430, 31]
type = turn
trigger1 = Time = 60 && p2dist x < 0


[State 0, Explod]
type = playsnd
trigger1 = anim = 3100 && animelem = 2
value = 1,0
channel = 3

[State 0, Explod]
type = playsnd
trigger1 = time = 90
value = 30,4
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = time = 90
ID = 301
anim = 3501
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 2
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = changeanim
trigger1 = time >= 105
value = 3502

[State 0, Explod]
type = Explod
trigger1 = time = 90
anim = 3501
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 2
ownpal = 1
removeongethit = 1

[State 200, 7]
type = posadd
trigger1 = time = 105
x = 20

[State 0, Explod]
type = Explod
trigger1 = time = 105
anim = 3503
ID = 301
bindtime = -1
removetime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 2
ownpal = 1
removeongethit = 1

[State 200, 7]
type = playsnd
trigger1 = time = 105
value = 30,6
volumescale = 200

[State 0, Explod]
type = playsnd
trigger1 = time = 97
value = 30,6
volumescale = 200

[State 0, Explod]
type = explod
trigger1 = time = 105
anim = 3103
;scale = const(size.xscale), const(size.yscale)
sprpriority = 4
ownpal = 1
bindtime = 1
pos = -6,4

[State 0, Explod]
type = explod
trigger1 = time = 105
anim = 3104
scale = 0.8, 0.7
pos = -6,-60
facing = -1
sprpriority = 3
ownpal = 1
bindtime = 1
vel = 0,-2
accel = 0,0.02

[State 200, 7]
type = playsnd
trigger1 = time = 115
value = 30,7
volumescale = 200

[State 0, Explod]
type = removeexplod
trigger1 = time = 220
ID = 301

[State 0, Explod]
type = Explod
trigger1 = time = 220
anim = 3504
ID = 301
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 2
ownpal = 1
removeongethit = 1

[State 0, Explod]
type = Explod
trigger1 = time = 269
anim = anim
bindtime = 1
removetime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 0
ownpal = 1
shadow = -1,-1,-1


[State 0, Explod]
type = playsnd
trigger1 = time = 115
value = 4,1
channel = 3


[State 0, Explod]
type = envshake
trigger1 = time = 105
time = 40
freq = 90
ampl = 4


[State 9130, SetFatal]
type = Varset
trigger1 = time = 268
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
p2stateno = 3599

[State 200, 7]
type = playsnd
trigger1 = time = 280
value = 30,13

[State 3010, 1]
type = lifeadd
trigger1 = time = 300
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 300
value = 5150


[Statedef 3599]
type    = S
movetype= I
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
facep2 = 1

[State 430, 31]
type = changeanim
trigger1 = time = 1 && anim != [180,189]
value = 0

[State 200, 7]
type = varset
trigger1 = 1
v = 4
value = 6

[State 200, 7]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 200, 7]
type = posset
trigger1 = anim = 0
y = var(57)

[State 200, 7]
type = selfstate
trigger1 = time = 330
value = 180
ctrl = 1