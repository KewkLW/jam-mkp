;---------------------------------------;
;	-	 Fatality 1	 -	;
;-------------Shock Therapy-------------;

[Statedef 3000]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0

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
trigger1 = time = 0
V = 4
value = 1

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = A, HA
hitflag = MAFD
sparkno = -1
p1stateno = 3001
p2stateno = 3002
hitsound   = 5,141
sprpriority = 0
p2sprpriority = 2
p2facing = -1


[State 200, 7]
type = selfstate
trigger1 = time = 250
value = 0
ctrl = 1

[Statedef 3001]; rise p2
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 3001
sprpriority = 0

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 30, 0
volumescale = 200

[State 430, 31]
type = playsnd
trigger1 = time = 18
value = 30, 1
volumescale = 200
loop = 1
channel = 0

[State 430, 31]
type = playsnd
trigger1 = time = 6 || time = 70
value = 20, 8

[State 430, 31]
type = playsnd
trigger1 = time = 100 && var(11) > 6
trigger2 = time = 160 && var(11) > 9
value = 20,0
volumescale = 80+60*(time > 120)

[State 430, 31]
type = varset
trigger1 = time = 0
v = 11
value = 0

[State 430, 31]
type = varadd
triggerall = time > 18
trigger1 = var(50) = 0 && command = "fatal1-1"
trigger2 = var(50) = 1 && random%21 < AILevel
v = 11
value = 1

[State 9130, SetFatal]
type = targetbind
trigger1 = animelemno(0) = 1
pos = 40, -20

[State 9130, SetFatal]
type = targetbind
trigger1 = animelemno(0) = 2
pos = 60, -40

[State 9130, SetFatal]
type = targetbind
trigger1 = animelemno(0) = 3
pos = 80, -80

[State 9130, SetFatal]
type = targetbind
trigger1 = animelemno(0) = 4
pos = 75, -125

[State 9130, SetFatal]
type = targetbind
trigger1 = time >= 18
pos = 65, -140

[State 9130, SetFatal]
type = envshake
trigger1 = time > 18 && time%30 = 20
freq = 110
ampl = 4+2*(var(11) > 6)
time = 30

[State 0, Explod]
type = Explod
trigger1 = time > 18
anim = 800
pos = 0,-140
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-1-0.3*(random%7)
accel = 0,0.02
random = 120,12
scale = 1,1
sprpriority = 3-2*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
triggerall = time > 18
trigger1 = ifelse(var(11) > 6, (time%6 = 0),(time%16 = 0))
anim = 801
ID = 303
pos = 0,-145
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = -1
random = 100,6
;scale = 0.5,0.5
sprpriority = 4
ownpal = 1

[State 0, Explod]
type = explod
trigger1 = time > 18
anim = 803
pos = -50,-150
scale = 0.3,0.3
bindtime = 1
vel = 0.3*(random%7-random%7),-3-random%5
accel = 0,0.5
ownpal = 1


[State 0, Explod]
type = explod
trigger1 = time > 18
anim = 803
pos = 50,-150
scale = 0.3,0.3
bindtime = 1
vel = 0.3*(random%7-random%7),-3-random%5
accel = 0,0.5
ownpal = 1

[State 430, 31]
type = selfstate
trigger1 = time = 160 && var(11) <= 9
value = 3003

[State 430, 31]
type = selfstate
trigger1 = time = 220
value = 3005

[Statedef 3002];p2 caught
type    = S
movetype= H
physics = S
velset = 0,0
anim = 21238
sprpriority = 2
ctrl = 0

[State 9125, 2.6]
type = playsnd
trigger1 = time = 0
value = 3,12
channel = 3

[State var]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 9125, 0.3]
type = angledraw
trigger1 = time < 4
value = -16

[State 9125, 0.3]
type = angledraw
trigger1 = time = [4,8)
value = 0

[State 9125, 0.3]
type = angledraw
trigger1 = time = [8,12)
value = 30

[State 9125, 0.3]
type = angledraw
trigger1 = time = [12,18)
value = 60

[State 9125, 0.3]
type = angledraw
trigger1 = time >= 18
value = 80

[State 0, PalFX]
type = PalFX
trigger1 = time = 18
time = 9999
add = -80,-80,-80;-60*(enemy,var(46) > 0)-80*(enemy,var(46) = 1)
sinadd = -80,-80,-80,8
color = 30

[State 9125, 2.6]
type = playsnd
trigger1 = time = 60
value = 4,1
channel = 3

[Statedef 3003]; drop p2
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
sprpriority = 0

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 30, 2
volumescale = 200
channel = 0

[State 0, Explod]
type = removeexplod
trigger1 = time = 0
ID = 303

[State 9130, SetFatal]
type = targetstate
trigger1 = time = 0
value = 3004

[State 9130, SetFatal]
type = changeanim
trigger1 = time = 0
value = 25
elem = 5

[State 810, Bind 7]
type = TargetBind
trigger1 = animelem = 5
pos = 15, -147
time = 4

[State 810, Bind 7]
type = Turn
trigger1 = animelem = 6

[State 810, Bind 7]
type = TargetBind
trigger1 = animelem = 6
pos = -13, -135
time = 4

[State 810, Bind 7]
type = TargetBind
trigger1 = animelem = 7
pos = -3, -93
time = 4

[State 810, Bind 7]
type = TargetBind
trigger1 = animelem = 8
pos = 30, 0
time = 1

[State 430, 31]
type = helper
trigger1 = time = 14
pos = 30,0
stateno = 3006

[State 9130, SetFatal]
type = playerpush
trigger1 = 1
value = 0

[State 200, 7]
type = selfstate
trigger1 = anim = 25 && animtime = 0
value = 0
ctrl = 1

[Statedef 3004]; p2 drops down
type    = S
movetype= H
physics = S
velset = 0,0
anim = 21238
sprpriority = 2
ctrl = 0

[State 0, PalFX]
type = PalFX
trigger1 = time = 0
time = 99999
add = -90,-90,-90
color = 0

[State 9125, 0.3]
type = angledraw
trigger1 = time = 0
value = 0

[State var]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 430, 31]
type = lifeadd
trigger1 = time = 0
value = -9999

[State 9125, 0.3]
type = changeanim
trigger1 = time = 0
value = 5170

[State 9125, 0.3]
type = selfstate
trigger1 = time > 12 && gethitvar(isbound) = 0
value = 5110

[Statedef 3005]; destroy p2
type    = S
movetype= A
physics = N
ctrl = 0
anim = 888
velset = 0,0
sprpriority = 0

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 30, 2
volumescale = 200
channel = 0

[State 180, 461]
type = Playsnd
trigger1 = time = 12
value = 22,3
volumescale = 200

[State 430, 31]
type = playsnd
trigger1 = time = 3
value = 20, 13
volumescale = 200

[State 1350, 323]
type = PalFX
trigger1 = time = 0
time = 30
add = 20+140*(var(46)>0)+90*(var(46)=1),100,160
sinadd = -120,-120,-120,8
color = 0

[State 9130, SetFatal]
type = envshake
trigger1 = time = 0
freq = 90
ampl = 9
time = 90

[State 9130, SetFatal]
type = envcolor
trigger1 = time = 0 || time = 12 || time = 24
value = 255,255,255
time = 6

[State 0, Explod]
type = helper
trigger1 = time = 0
stateno = 7441
pos = 0,-145

[State 0, Explod]
type = helper
trigger1 = time = 1
stateno = 7481
pos = -30,-145

[State 0, Explod]
type = helper
trigger1 = time = 2
stateno = 7481
pos = -30,-145
facing = 1

[State 0, Explod]
type = helper
trigger1 = time = 3
stateno = 7471
pos = 0,-145

[State 0, Explod]
type = helper
trigger1 = time = 7
stateno = 7482
pos = 0,-145

[State 0, Explod]
type = helper
trigger1 = time = 12
stateno = 7485
pos = -10,-145

[State 9130, SetFatal]
type = targetstate
trigger1 = time = 1
value = 3008

[State 0, Explod]
type = helper
trigger1 = time = 3
stateno = 3007
pos = 0,-145

[State 9130, SetFatal]
type = varset
trigger1 = time = 0
v = 26
value = 1


[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3002
ID = 3666
bindtime = -1
sprpriority = 0
shadow = -1,-1,-1
persistent = 0

[State 200, 7]
type = selfstate
trigger1 = time = 90
value = 0
ctrl = 1

[Statedef 3006]; smoke
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 888

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 800
pos = 0,-6
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-1-0.3*(random%7)
accel = 0,0.02
random = 120,12
scale = 1,1
sprpriority = 5-5*(random%2)
ownpal = 1


[Statedef 3007]; bones
type    = A
movetype= I
anim = 888


[State 6500, arm]
type = helper
trigger1 = time < 4
stateno = 7473

[State 6500, bone]
type = helper
trigger1 = 1
stateno = 6907

[State 6500, flesh]
type = helper
trigger1 = 1
stateno = 7475

[State 6500, meat]
type = helper
trigger1 = 1
stateno = 7483

[State 6500, gut]
type = helper
trigger1 = 1
stateno = 7480

[State 6500, vel]
type = destroyself
trigger1 = time = 8

[Statedef 3008]; p2 gone
type    = S
movetype= H
physics = S
anim = 888
ctrl = 0

[State var]
type = posset
trigger1 = time = 0
y = var(57)

[State var]
type = stopsnd
trigger1 = time = 1
channel = 3

[State var]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State var]
type = lifeadd
trigger1 = time = 3
value = -9999

[State end]
type = selfstate
trigger1 = time > 3
value = 5150


;---------------------------------------;
;	-	 Fatality 2	 -	;
;------------Electro-cute:3-------------;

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

[State 430, 31]
type = changeanim
trigger1 = Time = 30
value = 3100

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 1


[State 180, 461]
type = Playsnd
trigger1 = time = 30
value = 20,11
volumescale = 200

[State 180, 461]
type = Playsnd
trigger1 = anim = 3100 && animelem = 3
value = 21,0 + random%5
channel = 3

[State 180, 461]
type = Playsnd
trigger1 = anim = 3100 && animelemtime(5) = 40
value = 20,9
volumescale = 90

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelem = 3
anim = 3102
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 3
ownpal = 1
removeongethit = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelem = 5
anim = 3106
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 1
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelem = 5
anim = 3103
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 2
ownpal = 1
removetime = 90
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelemtime(5) = 70
anim = 3104
pos = -10,-110
postype = p2
facing = -1
bindtime = -1
sprpriority = 4
ownpal = 1
persistent = 0

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = A, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3102
hitsound   = s20,1
sprpriority = 0
p2facing = 1
envshake.time = 30
envshake.ampl = 4
envshake.freq = 110

[State 0, Explod]
type = Explod
trigger1 = target,stateno = [3102,3103]
anim = 800
pos = -8,-60
postype = p2
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-1-0.3*(random%7)
accel = 0,0.02
random = 50,120
scale = 0.6,1
sprpriority = 2-2*(random%2)
ownpal = 1

[State 0, Explod]
type = helper
trigger1 = target,stateno = 3102 && target,time = 30
stateno = 3101
pos = 8,0
postype = p2
ownpal = 1
persistent = 0
size.xscale = 0.92+0.2*(enemy,authorname = "boss")
size.yscale = 0.92+0.2*(enemy,authorname = "boss")

[State 1200, BoltFat]
type = targetbind
trigger1 = movecontact
pos = 123+30*(p2name = "sindel"),0
time = 1
persistent = 0

[State 9130, SetFatal]
type = envcolor
trigger1 = target,stateno = 3102 && time%8 = 0 && random%3 = 0
value = 255,255,255
time = 1

[State 200, 7]
type = changeanim
trigger1 = time = 220
value = 3101


[State 200, 7]
type = selfstate
trigger1 = anim = 3101 && animtime = 0
value = 0
ctrl = 1

[Statedef 3101]; skeleton
type    = S
movetype= I
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 888
sprpriority = 0

[State 430, 31]
type = changeanim
trigger1 = Time = 90
value = 3105


[State 180, 461]
type = Playsnd
trigger1 = anim = 3105 && animelem = 5
value = 30,3

[State 1350, 323]
type = PalFX
trigger1 = time = 0
time = 60
add = 60,60,60
sinadd = 60,60,60,8

[State 1350, 323]
type = PalFX
trigger1 = time > 60 && time%50 = 0
time = 8
add = 30,30,30
sinadd = 30,30,30,4

[State 0, lgh]
type = playsnd
trigger1 = time > 60 && time%50 = 0
value = 10,0 + random%3
volumescale = 90

[State 0, Explod]
type = Explod
trigger1 = anim = 888
anim = 800
pos = -8,-70
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-1-0.3*(random%7)
accel = 0,0.02
random = 40,110
scale = 0.6,1
sprpriority = 2-2*(random%2)
ownpal = 1
trans = addalpha
alpha = 256,256

[State 9130, SetFatal]
type = envcolor
trigger1 = time = 90
value = 255,255,255
time = 4

[State 0, Explod]
type = sprpriority
trigger1 = animelem = 4
value = 1

[State 0, Explod]
type = Explod
trigger1 = animelemno(0) = [1,2]
anim = 800
pos = -8,-60
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-1-0.3*(random%7)
accel = 0,0.02
random = 50,120
scale = 0.6,1
sprpriority = 2-2*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = animelemno(0) = [4,5]
anim = 800
pos = 0,-40
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-1-0.3*(random%7)
accel = 0,0.02
random = 40,80
scale = 0.6,1
sprpriority = 2-2*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = animelemno(0) = [7,8]
anim = 800
pos = -14,-20
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-1-0.3*(random%7)
accel = 0,0.02
random = 30,40
scale = 0.6,1
sprpriority = 2-2*(random%2)
ownpal = 1

[State 0, Explod]
type = helper
trigger1 = time%50 = [0,2]
trigger1 = animelemno(0) = 8
stateno = 1020
pos = -14-(random%7-random%7),-30-3*(random%7-random%7)
size.xscale = 0.3
size.yscale = 0.3
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time%50 = 0
trigger1 = animelemno(0) = 8
anim = 901 + 2*(random%3)
pos = -27,3
postype = p1
facing = -1
bindtime = -1
scale = 0.5,0.5
sprpriority = 4
ownpal = 1

[Statedef 3102];p2
type    = S
movetype= H
physics = N
juggle  = 1
velset = 0,0
anim = 5001
sprpriority = 2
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
trigger1 = time%2 = 0
y = -4 + 8*(time%4 = 2)

[State 867033, 3]
type = palfx
trigger1 = time = 0 && !selfanimexist(5721)
add = 60,60,120
sinadd = 255,255,255,12
color = 0
time = 9999

[State 867033, 3]
type = palfx
trigger1 = time = 0 && selfanimexist(5721)
add = -200,-200,-200
color = 0
time = 9999

[State 0, Explod]
type = Explod
trigger1 = time = 0 && selfanimexist(5721)
anim = 5721
scale = const(size.xscale), const(size.yscale)
bindtime = -1
removetime = 60
sprpriority = 3
ownpal = 1
removeongethit = 1

[State 867033, 3]
type = changeState
trigger1 = time = 60
value = 3103

[Statedef 3103];p2dies
type    = S
movetype= H
physics = N
juggle  = 1
velset = 0,0
sprpriority = -1
ctrl = 0

[State 1350, 323]
type = PalFX
trigger1 = time = 0
time = 9999
add = 60,60,60
sinadd = 80,80,80,8
color = 0

[State 867033, 3]
type = changeanim
trigger1 = time < 60
value = anim
elem = animelemno(0)

[State 867033, 3]
type = changeanim
trigger1 = time = 60
value = 888

[State 867033, 3]
type = varset
trigger1 = time = 60
v = 26
value = 1

[State 867033, 3]
type = lifeadd
trigger1 = time = 60
value = -9999

[State 867033, 3]
type = selfState
trigger1 = time = 61
value = 5150





;---------------------------------------;
;	-	 Fatality 3	 -	;
;-Mighty-Morphin-Power...nah, forget it-;

[Statedef 3200]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 0

[State 430, 31]
type = changeanim
trigger1 = ifelse(anim = 0, animtime = 0, time = 0)
value = 0

[State 430, 31]
type = palfx
trigger1 = Time > 30 && time%12 = 0 && random%3 > 0
add = 80,80,80
sinadd = 80,80,80,12
time = 8

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 1

[State 0, lgh]
type = Explod
trigger1 = gametime%50 = 16
trigger2 = gametime%50 = 46
anim = 900 + random%5
scale = const(size.xscale),const(size.yscale)
sprpriority = 3
bindtime = -1
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, lgh]
type = Explod
trigger1 = time > 60 && time%20 = 10
anim = 911
scale = const(size.xscale),const(size.yscale)
sprpriority = -2
facing = 1-2*(random%2)
bindtime = 1
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, lgh]
type = playsnd
trigger1 = gametime%50 = 16
trigger2 = gametime%50 = 46
value = 10,0 + random%3
volumescale = 200

[State 0, lgh]
type = playsnd
trigger1 = time = 60
value = 20,14
volumescale = 200

[State 0, lgh]
type = playsnd
trigger1 = time = 70
value = 22,0 + 3*(random%2)
volumescale = 200

[State 0, lgh]
type = playsnd
trigger1 = time = 110
value = 22,1 + (random%2)
volumescale = 200


[State 0, lgh]
type = playsnd
trigger1 = time = 110
value = 20,11
volumescale = 200

[State 200, 7]
type = changestate
trigger1 = time = 120
value = 3201

[Statedef 3201]; moves to p2
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 0

[State 0, lgh]
type = playsnd
trigger1 = time = 0
value = 20,10
channel = 0
loop = 1
volumescale = 80


[State 430, 31]
type = palfx
trigger1 = Time = 0
add = 0,0,0
sinadd = 255,255,255,50
time = 12


[State 430, 31]
type = palfx
trigger1 = Time = 12
add = 255,255,255
;sinadd = -255,-255,-255,120
time = 30

[State 430, 31]
type = trans
trigger1 = Time = [12,22]
trans = addalpha
alpha = 200,256

[State 430, 31]
type = trans
trigger1 = Time = [22,32]
trans = addalpha
alpha = 100,256

[State 430, 31]
type = trans
trigger1 = Time = [32,42]
trans = addalpha
alpha = 40,256

[State 430, 31]
type = changeanim
trigger1 = Time = 42
value = 888

[State 200, 7]
type = velset
trigger1 = time > 60
x = 2

[State 0, lgh]
type = Explod
trigger1 = gametime%6 = 0
anim = 900 + random%5
scale = const(size.xscale),const(size.yscale)
sprpriority = 3
bindtime = -1
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time%12 = 0
anim = 801
pos = 0,-80
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = -1
random = 70,40
sprpriority = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time%12 = 6
anim = 801
pos = 0,-80
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = -1
random = 40,80
sprpriority = 0
ownpal = 1

[State 0, lgh]
type = playsnd
trigger1 = gametime%24 = 0 && random%3 > 0
value = 22,0 + random%4
volumescale = 60

[State 9130, SetFatal]
type = envcolor
trigger1 = time%12 = 0 && random%3 > 0
value = 255,255,255
time = 4

[State 200, 7]
type = selfstate
trigger1 = p2dist x < 2
value = 3202

[Statedef 3202]; shocks p2
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 9000
sprpriority = 0

[State 0, lgh]
type = Explod
trigger1 = gametime%7 = 0 && time < 161
anim = 900 + random%5
scale = const(size.xscale),const(size.yscale)
sprpriority = 5
bindtime = 1
ownpal = 1
removeongethit = 1
ignorehitpause = 1


[State 9130, SetFatal]
type = envcolor
trigger1 = time%12 = 0 && random%3 > 0 && time < 160
value = 255,255,255
time = 4

[State 0, lgh]
type = playsnd
trigger1 = gametime%24 = 0 && random%3 > 0 && time < 160
value = 22,1 + (random%2)
volumescale = 60

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = A, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3204
hitsound   = s30,0
sprpriority = 0
p2facing = 1
envshake.time = 160
envshake.ampl = 6
envshake.freq = 90
palfx.add = -100+220*(var(46)>0)+120*(var(46) = 1),60,120
palfx.sinadd = 120,120,120,12
palfx.color = 0
palfx.time = 9999

[State 0, lgh]
type = playsnd
trigger1 = time = 7 || time = 50 || time = 80
value = 20,8
volumescale = 200

[State 0, lgh]
type = stopsnd
trigger1 = time = 160
channel = 0

[State 0, Explod]
type = Explod
trigger1 = time < 160
anim = 800
pos = 0,-70
postype = p2
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-1-0.3*(random%7)
accel = 0,0.02
random = 40,110
scale = 0.6,1
sprpriority = 2-2*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time%9 = 0 && time < 160
anim = 801
pos = 0,-70
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = -1
random = 20,80
sprpriority = 6
ownpal = 1

[State 1200, BoltFat]
type = targetbind
trigger1 = movecontact
pos = 0,0
persistent = 0


[State 200, 7]
type = helper
trigger1 = gametime%3 = 0 && time < 160
stateno = 1020
pos = 0,-90
size.xscale = 0.6
size.yscale = 0.6

[State 200, 7]
type = helper
trigger1 = time = 171
stateno = 3203
postype = p2

[State 200, 7]
type = null;varset
trigger1 = time = 0
v = 26
value = 1

[State 200, 7]
type = posadd
trigger1 = time = 200
x = -160

[State 200, 7]
type = selfstate
trigger1 = time = 250
value = 1101

[Statedef 3203]; smoke
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 888


[State 0, lgh]
type = playsnd
trigger1 = time = 0
value = 20,17
;volumescale = 200
loop = 1

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 800
pos = 4,-6
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0,-2-0.3*(random%7)
accel = 0,0.02
random = 40,20
scale = 1,1
sprpriority = 5-7*(random%2)
ownpal = 1

[Statedef 3204];p2
type    = S
movetype= H
physics = N
juggle  = 1
velset = 0,0
anim = 5300
sprpriority = 1
ctrl = 0

[State 430, 31]
type = playsnd
trigger1 = time = 7
value = 4, 1
channel = 3
volumescale = 200

[State 430, 31]
type = changeanim
trigger1 = time%8 = 0 && time < 160
value = 5300
elem = 2

[State 430, 31]
type = changeanim
trigger1 = time%8 = 4 && time < 160
value = 2455

[State 867033, 1]
type = Posadd
trigger1 = time%4 = 0
x = -4 + 8*(time%8 = 4)



[State 867033, 3]
type = palfx
trigger1 = time = 160
add = -140,-140,-140
color = 0
time = 9999

[State 430, 31]
type = changeanim
trigger1 = time = 160
value = 2455
elem = 2

[State 430, 31]
type = changeanim
trigger1 = time = 164
value = 2455
elem = 3

[State 430, 31]
type = changeanim
trigger1 = time = 167
value = 2455
elem = 4

[State 430, 31]
type = changeanim
trigger1 = time = 170 && selfanimexist(2456)
value = 888

[State 430, 31]
type = varset
trigger1 = time = 169 && selfanimexist(2456)
v = 26
value = 1

[State 430, 31]
type = explod
trigger1 = time = 170 && selfanimexist(2456)
anim = 2456
scale = const(size.xscale),const(size.yscale)
sprpriority = 2
removetime = -1

[State 867033, 1]
type = lifeadd
trigger1 = time = 170
value = -9999

[State 867033, 3]
type = veladd
trigger1 = time = 170 && !selfanimexist(2456)
y = 3

[State 867033, 3]
type = selfState
trigger1 = time = 170
value = 5050 + 60*selfanimexist(2456)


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
type = playsnd
trigger1 = anim = 3700 && animelemtime(3) = 66
value = f5, 50
volumescale = 200
persistent = 0

[State 430, 31]
type = stopsnd
trigger1 = anim = 3700 && animelem = 3
channel = -1


[State 0, Explod]
type = Explod
trigger1 = anim = 3700 && animelem = 3
anim = 3701
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
ownpal = 0
ignorehitpause = 1
removetime = -1
shadow = -1,-1,-1

[State 0, Explod]
type = Explod
trigger1 = anim = 3700 && animelemtime(3) = 12
anim = 3702
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 2
ownpal = 1
ignorehitpause = 1

[State 9130, SetFatal]
type = Varset
trigger1 = anim = 3700 && animelem = 3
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

[State 200, 7]
type = helper
trigger1 = anim = 3700 && animelemtime(3) = 24
stateno = 3710
ownpal = 1


[State 0, lgh]
type = playsnd
trigger1 = anim = 3700 && animelemtime(3) = 6
value = 20,1
volumescale = 70

[State 200, 7]
type = selfstate
trigger1 = time = 240
value = 0
ctrl = 1

[Statedef 3710]; yo kidd wazzup
type    = S
movetype= I
physics = N
ctrl = 0
velset = 0,0
anim = 3703
sprpriority = 2

[State 0, lgh]
type = playsnd
trigger1 = time = 0
value = 20,5

[State 0, lgh]
type = playsnd
trigger1 = time = 7
value = 22,1+random%2
volumescale = 60

[State 0, lgh]
type = playsnd
trigger1 = animelem = 3
value = 20,3
volumescale = 60

[State 430, 31]
type = envshake
trigger1 = time = 0
time = 30
ampl = 7
freq = 70

[State 200, 7]
type = helper
trigger1 = time < 5
stateno = 1020
pos = 97,0
ownpal = 1

[State 430, 31]
type = envcolor
trigger1 = time = 0
time = 7
value = 255,255,255

[State 430, 31]
type = playsnd
trigger1 = animelem = 6
value = 31, 0

[State 2, mugen 1.0]
type = remappal
trigger1 = animelem = 6
source = 1,1 
dest = 1,1 + ifelse(random%2 = 0, random%12, 3)

[State 0, Explod]
type = Explod
trigger1 = animelem = 6
anim = 3704
pos = 110,-107
bindtime = 1
scale = 0.76,0.76
facing = facing
sprpriority = 12
ontop = 1
ownpal = 1
removetime = 120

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
trigger1 = time = 60
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 61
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
trigger1 = anim = 3800 && animelem = 6
add = 255,255,255
sinadd = -255,-255,-255,90
time = 30

[State 430, 31]
type = playsnd
trigger1 = Time = 50
value = 20,2
volumescale = 80

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 4

[State 9130, SetFatal]
type = changestate
trigger1 = time = 120
value = 3801

[Statedef 3801]; eel attacks p2!
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 3,0
anim = 3801

[State 430, 31]
type = playsnd
trigger1 = Time = 0
value = f5,52
channel = 1
volumescale = 200
loop = 1

[State 430, 31]
type = changeanim
trigger1 = anim = 3801 && p2dist x < 90
value = 3802

[State 430, 31]
type = veladd
trigger1 = anim = 3802 && animelem = 4
x = 3
y = -4

[State 430, 31]
type = playsnd
trigger1 = anim = 3801 && animelem = 2
value = 30,5
volumescale = 70

[State 430, 31]
type = playsnd
trigger1 = anim = 3802 && animelem = 4
value = 30,4

[State 430, 31]
type = veladd
trigger1 = anim = 3802 && animelemtime(4) > 0
y = 0.3


[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = 5,141
p1stateno = 3802
p2stateno = 3804
p2facing = 1


[Statedef 3802]; eel chokes p2!
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3803
sprpriority = 2


[State 430, 31]
type = posset
trigger1 = time = 0
y = var(57)

[State 0, TargetBind]
type = TargetBind
trigger1 = time = 0
time = 26
pos = -16,0

[State 430, 31]
type = playsnd
trigger1 = animelem = 4
value = 30,6
volumescale = 200

[State 430, 31]
type = playsnd
trigger1 = animelemtime(4) = 1
value = 20,9
volumescale = 60
persistent = 0

[State 0, TargetBind]
type = Targetstate
trigger1 = animelemtime(4) = 1
value = 3805

[State 0, TargetBind]
type = TargetBind
trigger1 = animelemtime(4) = 1
time = 1
pos = -2-14*(target,selfanimexist(21243) = 0),0

[State 430, 31]
type = palfx
trigger1 = animelemtime(4) = 1
add = 60,60,60
sinadd = 60,60,60,4
time = 8

[State 0, Explod]
type = Explod
trigger1 = animelemtime(4) > 0 && time%2 = 0
anim = 800
pos = 0,-90
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0.3*(random%7-random%7),-2
accel = 0,0.02
random = 12,40
scale = 1,1
sprpriority = 3-4*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = animelemtime(3) > 0 && time%25 = 12
anim = 801
pos = 0,-85
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
random = 20,40
scale = 1,1
sprpriority = 4
ownpal = 1

[State 200, 7]
type = selfstate
trigger1 = time = 120
value = 3803

[Statedef 3803]; eel jumps away
type    = S
movetype= I
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3804
sprpriority = 2

[State 0, Explod]
type = Explod
trigger1 = time < 60 && time%3 = 0
anim = 800
pos = -3,-120
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 0.2*(random%7-random%7),-3
accel = 0,0.02
random = 6,12
scale = 1,1
sprpriority = 3-4*(random%2)
ownpal = 1

[State 0, Explod]
type = playsnd
trigger1 = time = 4
value = 30,7
volumescale = 200

[State 0, Explod]
type = playsnd
trigger1 = time = 1
value = f5,0

[State 430, 31]
type = helper
trigger1 = Time = 4
stateno = 7440
pos = 0,-120

[State 430, 31]
type = helper
trigger1 = Time = [6,9]
stateno = 7470
pos = 0,-120
facing = 1

[State 430, 31]
type = helper
trigger1 = Time = [6,9]
stateno = 7470
pos = 0,-120
facing = -1

[State 430, 31]
type = helper
trigger1 = Time = 0 || time = 7 || time = 14
stateno = 7460
pos = 0,-120


[State 430, 31]
type = posadd
trigger1 = animelem = 2
x = 10
y = -40

[State 430, 31]
type = veladd
trigger1 = animelem = 2
x = 6
y = 3

[State 430, 31]
type = sprpriority
trigger1 = animelem = 2
value = 0

[State 430, 31]
type = playsnd
trigger1 = animelem = 3
value = f5,191
volumescale = 200

[State 430, 31]
type = posset
trigger1 = animelem = 3
y = var(57)

[State 430, 31]
type = velset
trigger1 = animelem = 3
x = 0
y = 0


[State 430, 31]
type = palfx
trigger1 = Time = 90
sinadd = 255,255,255,240
time = 30

[State 200, 7]
type = selfstate
trigger1 = time = 120
value = 1101

[Statedef 3804]
type    = S
movetype= H
physics = S
anim = 5010
ctrl = 0
velset = 0,0

[State 430, 31]
type = changeanim
trigger1 = animtime = -1
value = anim
elem = animelemno(0)

[State 0, Explod]
type = playsnd
trigger1 = time = 1
value = 3,11
channel = 3


[Statedef 3805]
type    = S
movetype= H
physics = S
juggle  = 2
ctrl = 0
velset = 0,0

[State 430, 31]
type = playsnd
trigger1 = Time = 0
value = 3,0 + 2*(random%2)
channel = 3

[State 430, 31]
type = palfx
trigger1 = Time = 0
add = 200,200,200
sinadd = -240,-240,-240,8;-180,-120,8
color = 0
time = 12

[State 430, 31]
type = posadd
trigger1 = time = 4
y = -4

[State 430, 31]
type = posadd
trigger1 = time = 8
y = 4

[State 0, AngleDraw]
type = AngleDraw
trigger1 = time < 3
scale = 0.8,1

[State 0, AngleDraw]
type = AngleDraw
trigger1 = time = [3,5]
scale = 0.76,1

[State 0, AngleDraw]
type = AngleDraw
trigger1 = time > 5
scale = 1,1

[State 430, 31]
type = envshake
trigger1 = time = 16
freq = 110
time = 12
ampl = 7

[State 430, 31]
type = changeanim
trigger1 = time = 0
value = 21243
elem = 2

[State 430, 31]
type = changeanim
trigger1 = time > 0
value = anim
elem = animelemno(0)

[State 3010, 1]
type = lifeadd
trigger1 = time = 16
value = -9999

[State 430, 31]
type = posadd
trigger1 = time = 16
x = ifelse(anim != 21243,-13,3)

[State 430, 31]
type = palfx
trigger1 = Time = 16
add = -90,-90,-90
color = 90
time = 9999

[State 200, 7]
type = selfstate
trigger1 = time = 16
value = 6004