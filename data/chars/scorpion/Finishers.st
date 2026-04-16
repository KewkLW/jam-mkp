;-------FATAL 1
[Statedef 3000]
type    = S
movetype= A
physics = S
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
type = selfstate
trigger1 = time = 30
value = 3001


[Statedef 3001] ; Fire breath
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3000
sprpriority = 1

[State 0, Explod]
type = Explod
trigger1 = anim = 3001 && animelemno(0) = 3;[2,3]
anim = 3006
pos = 44*const(size.xscale),-96*const(size.yscale)
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
scale = 0.4,0.3
bindtime = 1
vel = 6+0.4*(random%6-random%6),4+0.4*(random%6-random%6)
accel = -0.03,0.02
random = 6,0
sprpriority = 3-4*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = anim = 3001 && animelemno(0) = 3;[2,3]
anim = 3006
pos = 44*const(size.xscale),-96*const(size.yscale)
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
scale = 0.4,0.3
bindtime = 1
vel = 7+0.4*(random%6-random%6),1.5+0.4*(random%6-random%6)
accel = -0.03,-0.02
random = 6,0
sprpriority = 3-4*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = anim = 3001 && animelem = 2
anim = 1901
pos = 44*const(size.xscale),-96*const(size.yscale)
scale = 0.8,0.8
bindtime = 1
sprpriority = 2
ownpal = 1

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = S, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3002
hitsound   = -1
p2facing = 1

[State 0, Explod]
type = Explod
trigger1 = time = 210
anim = 3002
ID = 3333
bindtime = 1
scale = const(size.xscale), const(size.yscale)
sprpriority = 1
ownpal = 0
persistent = 0

[State 0, Explod]
type = screenbound
trigger1 = movecontact
value = 0
movecamera = 0,0

[State 0, Explod]
type = varset
trigger1 = anim = 888
v = 26
value = 1
persistent = 0

[State 9251, skull]
type = Helper
trigger1 = anim = 3000 && animelem = 2
stateno = 3003
ownpal = 1
persistent = 0

[State 200, 7]
type = changeanim
trigger1 = time = 100
value = 3001

[State 200, 7]
type = changeanim
trigger1 = time = 210
value = 888

[State 9251, skeleton]
type = Helper
trigger1 = movecontact
postype = p1
pos = p2dist x,3
stateno = 3004
ownpal = 1
persistent = 0
size.xscale = 1+0.12*(enemy,authorname = "boss")
size.yscale = 1+0.12*(enemy,authorname = "boss")

[State 1200, play]
type = playsnd
trigger1 = time = 0
value = 30,0
volumescale = 200

[State 1200, play]
type = playsnd
trigger1 = anim = 3001 && animelem = 2
value = 30,1
volumescale = 200

[State 200, 7]
type = changestate
trigger1 = time > 220
value = 0
ctrl = 1
;-------------------------------



[Statedef 3002]; p2 burns
type    = S
movetype= H
physics = N
sprpriority = 0
anim = 21238
ctrl = 0

[State 200, 7]
type = playsnd
trigger1 = time = 3
value = 4,1
channel = 3

[State 430, 31]
type = changeanim
trigger1 = time = 0 && selfanimexist(5720)
value = 5720

[State 867033, 1]
type = Posadd
trigger1 = time%2 = 0 && time < 49
y = -4 + 8*(time%4 = 2)

[State 200, 7]
type = varset
trigger1 = time = 49
v = 26
value = 1

[State 200, 7]
type = posadd
trigger1 = time = [50,90]
x = -2

[State 200, 7]
type = lifeadd
trigger1 = time = 89
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 90
value = 5150
;---------------------------

[Statedef 3003];     skull!!!
type    = S
movetype= I
physics = S
anim = 3003
sprpriority = 2
ctrl = 0

[State 0, skullfire]
type = Explod
trigger1 = time = 15
anim = 1900
ID = 303
pos = -10,-121
bindtime = 1
scale = 0.5,0.3
sprpriority = 3
removetime = -1
ownpal = 1

[State 0, skullfire]
type = modifyExplod
trigger1 = anim = 3004
trigger2 = anim = 3005
triggerall = animelemno(0) = 1
ID = 303
pos = 11,-115
postype = p1

[State 0, skullfire]
type = modifyExplod
trigger1 = anim = 3004 && animelemno(0) = 2
ID = 303
pos = 23,-114
postype = p1

[State 0, skullfire]
type = modifyExplod
trigger1 = anim = 3004 && animelemno(0) = 3
ID = 303
pos = 35,-107
postype = p1

[State 0, skullfire]
type = modifyExplod
trigger1 = anim = 3005 && animelemno(0) = 2
ID = 303
pos = 0,-121
postype = p1

[State 0, skullfire]
type = modifyExplod
trigger1 = anim = 3005 && animelemno(0) = 3
ID = 303
pos = -8,-121
postype = p1

[State 0, skullfire]
type = modifyExplod
trigger1 = anim = 3005 && animelemno(0) = 4
ID = 303
pos = -8,-122
postype = p1

[State 200, 7]
type = changeanim
trigger1 = root,anim = 3001
value = 3004
persistent = 0

[State 200, 7]
type = changeanim
trigger1 = root,anim = 888
value = 3005
persistent = 0

[State 200, 7]
type = palfx
trigger1 = time = 0
time = 99999
add = 22,-48,-75
sinadd = 22,-48,-75,8

[Statedef 3004];     skeleton burns
type    = S
movetype= I
physics = S
anim = 888
sprpriority = 0
ctrl = 0

[State 1200, play]
type = playsnd
trigger1 = time = 60
value = f5,39
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 3007
pos = 0,-80
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
scale = 0.5,0.5
bindtime = 2
vel = 0.5*(random%6-random%6),-4-(random%7)
random = 40,60
sprpriority = 2-4*(random%2)
ownpal = 1

[State 1200, play]
type = playsnd
trigger1 = time = 0
value = 30,2
volumescale = 200

[State 1601, Hit]
type = changeanim
trigger1 = time = 50
value = 3008

[State 0, Explod]
type = Explod
trigger1 = anim = 3008
anim = 3009
scale = const(size.xscale),const(size.yscale)
postype = p1
bindtime = -1
sprpriority = 1
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3008 && animtime > -12
trigger2 = time > 6 && anim = 888
anim = 3006
pos = 6,-90
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
scale = 0.4,0.4
bindtime = 1
vel = 0.4*(random%7-random%7),-4
accel = 0,0.02
random = 30,60
sprpriority = 2-4*(random%2)
ownpal = 1

[State 10000, rakieta]
type = changestate
trigger1 = anim = 3008 && animtime = 0
value = 3005
;-------------------------

[Statedef 3005];     skeleton explodes
type    = S
movetype= I
physics = S
anim = 888
ctrl = 0

[State 1200, play]
type = envcolor
trigger1 = time = 0 || time = 6
value = 255,255,255
time = 4

[State 0, Explod]
type = Explod
trigger1 = time < 30
anim = 3007
pos = 8,-91
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
vel = (1-2*(random%2))*(5+random%7), (1-2*(random%2))*(5+random%7)
;scale = 0.6,0.6
bindtime = 3
sprpriority = 2-4*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time < 12
anim = 3011
pos = 8,-91
facing = 1-2*(random%2)
;vfacing = 1-2*(random%2)
vel = (1-2*(random%2))*(3+random%7), (1-2*(random%2))*(3+random%7)
scale = 0.6,0.6
bindtime = 1
sprpriority = 2-4*(random%2)
ownpal = 1

[State 0, Explod]
type = Envshake
trigger1 = time = 3
freq = 90
ampl = 7
time = 50

[State 1200, play]
type = playsnd
trigger1 = time = 4
value = 20,29
;volumescale = 200

[State 1200, play]
type = playsnd
trigger1 = time < 4
value = 30,22
volumescale = 200

[State 9251, skeleton]
type = Helper
trigger1 = time = 0
postype = p1
pos = 25, -130
stateno = 3008

[State 9251, skeleton]
type = Helper
trigger1 = time = [1,2]
postype = p1
pos = 5, -25
stateno = 3006

[State 9251, skeleton]
type = Helper
trigger1 = time = [2,3]
postype = p1
pos = 0, -60
stateno = 3006

[State 9251, skeleton]
type = Helper
trigger1 = time = [3,4]
postype = p1
pos = -10, -100
stateno = 3006
facing = -1

[State 9251, skeleton]
type = Helper
trigger1 = time = [4,5]
postype = p1
pos = -35, -105
stateno = 3006
facing = -1

[State 9251, skeleton]
type = Helper
trigger1 = time = [0,11]
postype = p1
pos = 22, -98
stateno = 3007
facing = 1-2*(time%2 = 0)

[Statedef 3006];     big bone
type    = S
movetype= I
physics = N
anim = 3010
sprpriority = 2
ctrl = 0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3011
ID = 303
scale = const(size.xscale),const(size.yscale)
postype = p1
bindtime = -1
sprpriority = 3
ownpal = 1
removetime = -1

[State 1200, play]
type = veladd
trigger1 = time = 0
x = 0.3+0.5*(random%7-random%7)
y = -5-random%7

[State 1200, play]
type = veladd
trigger1 = time > 0
y = 0.4

[State 1200, play]
type = changestate
trigger1 = pos y > root,var(57) && vel y > 0
value = 3009

[Statedef 3007];     small bone
type    = S
movetype= I
physics = N
anim = 3012
sprpriority = 1
ctrl = 0

[State 1200, play]
type = veladd
trigger1 = time = 0
x = 0.5+0.5*(random%7-random%7)
y = -5-random%7

[State 1200, play]
type = veladd
trigger1 = time > 0
y = 0.4

[State 1200, play]
type = changestate
trigger1 = pos y > root,var(57) && vel y > 0
value = 3009

[Statedef 3008];     head
type    = S
movetype= I
physics = N
anim = 3013
sprpriority = 2
ctrl = 0

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 3007
pos = 0,0
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
scale = 0.5,0.5
bindtime = 6
vel = 0,-1
accel = 0,0.02
random = 20,20
sprpriority = 3-2*(random%2)
ownpal = 1

[State 0, Explod]
type = angledraw
trigger1 = 1
value = 6*time

[State 1200, play]
type = veladd
trigger1 = time = 0
x = -0.5
y = -6-random%7

[State 1200, play]
type = veladd
trigger1 = time > 0
y = 0.4

[State 1200, play]
type = changestate
trigger1 = pos y > root,var(57) && vel y > 0
value = 3009

[Statedef 3009];     fall down
type    = S
movetype= I
physics = N
sprpriority = 3
ctrl = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3010 && gametime%3 = 0
anim = 3007
pos = 0,0
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
scale = 0.5,0.5
bindtime = -1
vel = 0,-1
accel = 0,0.02
random = 20,20
sprpriority = 4-2*(random%2)
ownpal = 1

[State 0, Explod]
type = varset
trigger1 = vel x = 0 && anim != 3013
v = 11
value = animelemno(0)
persistent = 0

[State 0, Explod]
type = changeanim
trigger1 = vel x = 0 && anim != 3013
value = anim
elem = var(11)

[State 0, Explod]
type = removeExplod
trigger1 = time = 0 
anim = 303

[State 0, Explod]
type = Explod
trigger1 = anim = 3013 && gametime%4 = 0
anim = 3014+random%5
scale = const(size.xscale),const(size.yscale)
postype = p1
bindtime = -1
sprpriority = 4
removetime = 4
ownpal = 1

[State 1200, play]
type = playsnd
trigger1 = time = 0
value = f5,328 - random%9


[State 0, Explod]
type = posset
trigger1 = time = 0
y = root,var(57)

[State 0, Explod]
type = velmul
trigger1 = time = 0
y = -0.36

[State 0, Explod]
type = veladd
trigger1 = time > 0 && pos y < root,var(57) - 3
y = 0.4

[State 0, Explod]
type = velset
trigger1 = vel y > 0 && pos y > root,var(57)
x = 0
y = 0

[State 1200, play]
type = playsnd
trigger1 = vel x = 0
value = f5,328 - random%9
persistent = 0

[State 0, Explod]
type = posset
trigger1 = vel x = 0
y = root,var(57) +(random%3-random%3)
persistent = 0





;================================

;-------FATAL 2
[Statedef 3100]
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

[State 9130, SetFatal]
type = Varset
trigger1 = time = 1
V = 4
value = 1

[State 1200, chg]
type = selfstate
trigger1 = time = 30
value = 3101

;==============================
[Statedef 3101]     ; hand from hell
type    = S
movetype= I
physics = S
juggle  = 2
velset = 0,0
anim = 3100
sprpriority = 0
ctrl = 0

[State 9251, net]
type = Helper
trigger1 = animelem = 4
postype = p1
ID = 303
pos = 0,0
stateno = 3102
ownpal = 1
persistent = 0

[State 1000, 7]
type = Changeanim
trigger1 = Animelemno(0) = 5 && numhelper(303) > 0
value = anim
elem = 5

[State 10000, open]
type = PlaySnd
trigger1 = time = 0
value = 30,0
volumescale = 200

[State 1000, 7]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

[Statedef 3102]     ;hand itself
type    = S
movetype= A
physics = N
juggle  = 7
velset = 0,0
anim = 888
sprpriority = 3
ctrl = 0

[State 1000, 7]
type = changeanim
trigger1 = time = 30
value = 3101

[State 1000, 7]
type = posadd
trigger1 = time = 0
x = p2dist x -60


[State 10000, open]
type = envshake
trigger1 = time = 0 || animelemtime(16) = 60
time = 60
freq = 90
ampl = 3

[State 0, Explod]
type = Explod
trigger1 = anim = 3101
anim = 3102
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 4
ownpal = 1
persistent = 0

[State 10000, open]
type = PlaySnd
trigger1 = time = 0 || animelemtime(16) = 60
value = 30,15
volumescale = 200

[State 10000, open]
type = PlaySnd
trigger1 = animelem = 4
value = 30,16

[State 10000, open]
type = PlaySnd
trigger1 = animelem = 12
value = 30,6
volumescale = 60

[State 10000, open]
type = PlaySnd
trigger1 = animelem = 11
value = 20,34
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = animelemno(0) = [12,15]
trigger2 = animelemtime(16) = [0,12]
anim = 3006
pos = 60,-100
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
scale = 0.7,0.6
vel = (random%6-random%6),-3
accel = 0,0.04
random = 20,40
sprpriority = 2-4*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = animelemno(0) = [12,15]
trigger2 = animelemtime(16) = [0,12]
anim = 3006
pos = 60,-30
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
scale = 0.7,0.6
vel = (random%6-random%6),1.5
accel = 0,-0.02
random = 20,40
sprpriority = 2-4*(random%2)
ownpal = 1

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = S, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3103
hitsound   = 5,141
p2facing = 1
p1sprpriority = 3

[State 0, Explod]
type = Explod
trigger1 = animelemno(0) = [11,15]
trigger2 = animelemtime(16) = [0,12]
anim = 3007
pos = 60,-80
postype = p1  ;p2,front,back,left,right
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
scale = 0.5,0.5
vel = 0.3*(random%6-random%6),-3 -0.5*(random%5)
accel = 0,0.02
random = 30,90
sprpriority = 2-4*(random%2)
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = anim = 3101 && animelemtime(16) < 0
anim = 499
pos = 0,0
postype = p1  ;p2,front,back,left,right
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
;scale = 0.5,0.5
vel = 0,-2
accel = 0,0.02
random = 90,12
sprpriority = 5-3*(random%2)
ownpal = 1
trans = add
alpha = 60,256

[State 1000, 7]
type = destroyself
trigger1 = animtime = 0



[Statedef 3103]; p2 dies
type    = S
movetype= H
physics = N
sprpriority = 1
ctrl = 0


[State 200, 7]
type = varset
trigger1 = time = 3
v = 26
value = 1

[State 210, 1]
type = Playsnd
trigger1 = time = 1
value = 4,1
channel = 3

[State 200, 7]
type = lifeadd
trigger1 = time = 4
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 5
value = 5150



;==========================================================================
;-------FATAL 3
[Statedef 3200]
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

[State 9130, SetFatal]
type = Varset
trigger1 = time = 1
V = 4
value = 1

[State 1200, chg]
type = selfstate
trigger1 = time = 30
value = 3201

;=======
[Statedef 3201] ; slice fatal
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3200
sprpriority = 2

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3201
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 1
ownpal = 1

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = S, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3204
hitsound   = s30,31
p2facing = 1
numhits = 0
envshake.time = 8
envshake.freq = 110
envshake.ampl = 6


[State 1200, play]
type = playsnd
trigger1 = animelem = 2
value = 20,0
volumescale = 200

[State 200, 7]
type = changestate
trigger1 = movehit
value = 3202

[Statedef 3202] ; 2nd strike
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
sprpriority = 2

[State 9251, blood]
type = Helper
trigger1 = time = 1
stateno = 7410
pos = -31, -100
postype = p2
facing = -1
persistent = 0

[State 9251, skull]
type = varset
trigger1 = movehit
v = 11
value = p2dist x
persistent = 0

[State 1200, play]
type = playsnd
trigger1 = animelem = 6
value = 30,29
volumescale = 60

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact && time > 3
attr = S, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3205
hitsound   = s20,4
p2facing = 1
numhits = 0
envshake.time = 8
envshake.freq = 110
envshake.ampl = 6

[State 9251, blood]
type = Helper
trigger1 = movehit
stateno = 7150
pos = var(11), -70
persistent = 0

[State 9251, blood]
type = Helper
triggerall = target,stateno = 3205
trigger1 = target,time = 1
stateno = 3203
pos = var(11), -70

[State 9251, blood]
type = Helper
triggerall = target,stateno = 3206
trigger1 = target,time = 1
stateno = 7450
pos = var(11), -80-10*(enemy,authorname = "boss")

[State 9251, blood]
type = Helper
triggerall = target,stateno = 3206
trigger1 = target,time = 15 || target,time = 30
stateno = 7460
pos = var(11), -80-10*(enemy,authorname = "boss")

[State 9251, blood]
type = Helper
trigger1 = gametime%22 = 0 && animelemno(0) = 8
stateno = 7202
pos = -46, -30

[State 9251, blood]
type = Helper
trigger1 = target,stateno = 3207
stateno = 7443
pos = 20, 0
postype = p2
persistent = 0

[State 200, 7]
type = varset
trigger1 = animtime = -1
v = 26
value = 1

[State 0, Explod]
type = Explod
trigger1 = animtime = 0
anim = 181
bindtime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
shadow = -1,-1,-1
ownpal = 0

[State 0, Explod]
type = Explod
trigger1 = animtime = 0
anim = 3300
bindtime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 1
shadow = -1,-1,-1
ownpal = 0

[State 200, 7]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1
;-------------------------------

[Statedef 3203]; blood of p2
type    = S
movetype= I
physics = N
sprpriority = 0
velset = 0,0
anim = 888
ctrl = 0

[State 9251, blood]
type = Helper
trigger1 = time = 0 || time = 15
stateno = 7430
pos = 0, 0
facing = -1

[State 200, 7]
type = posadd
trigger1 = time > 15 && p2stateno != 5150
x = p2dist x
y = p2dist y

[State 9251, blood]
type = Helper
trigger1 = time = 60 || time = 90 || time = 150 || time = 210 || time = 300 
stateno = 7460
pos = 12, -6

[Statedef 3204]; p2 stumble
type    = S
movetype= H
physics = N
sprpriority = 0
velset = 0,0
anim = 21238
ctrl = 0
facep2 = 1

[State 200, 7]
type = playsnd
trigger1 = time = 2
value = 3,8
channel = 3

[State 200, 7]
type = velset
trigger1 = time > 0
x = -1



[Statedef 3205]; p2 dies?
type    = A
movetype= H
physics = N
sprpriority = 0
velset = 0,0
anim = 21238
ctrl = 0

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = 4,1
channel = 3

[State 200, 7]
type = changestate
trigger1 = selfanimexist(5810)
value = 3206

[State 867033, 1]
type = Posadd
trigger1 = time%2 = 0
y = -4 + 8*(time%4 = 2)

[State 200, 7]
type = changeanim2
trigger1 = time < 30
value = 5070

[State 200, 7]
type = veladd
trigger1 = time = 30
value = -4,-2

[State 200, 7]
type = lifeadd
trigger1 = time = 31
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 32
value = 5050

[Statedef 3206]; p2 torso
type    = A
movetype= H
physics = N
sprpriority = 3
velset = 0,0
anim = 5810
ctrl = 0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 5812 + (selfanimexist(5813) = 1)
pos = -5,0
bindtime = 1
scale = const(size.xscale), const(size.yscale)
sprpriority = 3
ownpal = 0
shadow = -1,-1,-1

[State 200, 7]
type = veladd
trigger1 = time = 2
x = 4
y = -8

[State 200, 7]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0

[State 200, 7]
type = veladd
trigger1 = time > 2
y = 0.5

[State 200, 7]
type = changestate
trigger1 = pos y > var(57)+50 && vel y > 0
value = 3207

[Statedef 3207]; diz time, u die 4 real
type    = A
movetype= H
physics = N
sprpriority = 4
velset = 0,0
anim = 5811
ctrl = 0

[State 867033, 1]
type = Posset
trigger1 = time = 0
y = var(57)

[State 0, Explod]
type = Explod
trigger1 = time = 1
anim = anim
bindtime = 1
scale = const(size.xscale), const(size.yscale)
sprpriority = 4
ownpal = 0
shadow = -1,-1,-1

[State 200, 7]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 200, 7]
type = playsnd
trigger1 = time = 0
value = f7,1

[State 200, 7]
type = envshake
trigger1 = time = 0
freq = 70
time = 12
ampl = 4

[State 200, 7]
type = lifeadd
trigger1 = time = 2
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 3
value = 5150

;============================================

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
type = changestate
trigger1 = Time = 60
value = 3702

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 3

[Statedef 3702]; friendship scorpion
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3700
sprpriority = 2


[State 430, 31]
type = stopsnd
trigger1 = anim = 3700 && animelem = 5
channel = -1

[State 430, 31]
type = playsnd
trigger1 = anim = 3700 && animelem = 5
value = f5, 50
volumescale = 200
channel = 0

[State 430, 31]
type = playsnd
trigger1 = anim = 3700 && animelemtime(5) = 54
value = 30, 0
volumescale = 200
channel = 0

[State 430, 31]
type = playsnd
trigger1 = anim = 3700 && animelemtime(5) = 50
value = 20, 36

[State 0, Explod]
type = Explod
trigger1 = anim = 3700 && animelem = 5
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
trigger1 = anim = 3700 && animelemtime(5) = 54
anim = 3702
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 1
facing = -1
pos = -5,0
ownpal = 1
ignorehitpause = 1
removetime = -1
shadow = -1,-1,-1

[State 0, Explod]
type = Explod
trigger1 = anim = 3700 && animelemtime(5) = 54
anim = 3703
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 2
facing = -1
pos = -5,0
ownpal = 1
ignorehitpause = 1

[State 9130, SetFatal]
type = Varset
trigger1 = anim = 3700 && animelem = 5
V = 26
value = 1

[State 3010, 1]
type = HitDef
trigger1 = !movecontact && animelemtime(5) > 54
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = -1
p2stateno = 3710
p2facing = 1

[State 430, 31]
type = playsnd
trigger1 = movehit > 60 && time%16 = 2
value = f5,320 + random%3
;volumescale = 200

[State 2, Upperblood]
type = null;playsnd
trigger1 = time = 100
value = f1,0+random%3
persistent = 0
ignorehitpause = 1

[State 200, 7]
type = selfstate
trigger1 = time > 200
value = 0
ctrl = 1




;---------------------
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
trigger1 = time = 90
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 91
value = 5150

;-------------------------

[Statedef 3710]; p2 shakes
type    = S
movetype= H
physics = N
sprpriority = 0
anim = 5000
ctrl = 0
facep2 = 1

[State 200, 7]
type = playsnd
trigger1 = time = 3
value = 4,1
channel = 3

[State 430, 31]
type = changeanim
trigger1 = time = 0 && selfanimexist(5720)
value = 5720

[State 430, 31]
type = changeanim
trigger1 = animtime = -1
value = anim
elem = animelemno(0)

[State 867033, 1]
type = Posadd
trigger1 = time%2 = 0
y = -6 + 12*(time%4 = 2)
x = -2

[State 0, Explod]
type = Explod
trigger1 = time = 50
anim = 100
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
vel = -7,0
facing = -1
ownpal = 0
ignorehitpause = 1
removetime = 300
shadow = -1,-1,-1

[State 200, 7]
type = lifeadd
trigger1 = time = 50
value = -9999

[State 200, 7]
type = varset
trigger1 = time = 49
v = 26
value = 1

[State 200, 7]
type = selfstate
trigger1 = time = 51
value = 5150


;===========================================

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
trigger1 = Time < 30
value = anim
elem = animelemno(0)

[State 9130, SetFatal]
type = changestate
trigger1 = time = 30
value = 3801


;--------------------------------
[Statedef 3801]; animality: scorpion
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0

[State 430, 31]
type = changeanim
trigger1 = Time < 30
value = anim
elem = animelemno(0)

[State 430, 31]
type = changeanim
trigger1 = Time = 30
value = 3800

[State 430, 31]
type = palfx
trigger1 = Time = 32
add = 108,66,-100
color = 0
time = 16

[State 430, 31]
type = palfx
trigger1 = Time = 20
add = 81,44,-75
color = 50
time = 16

[State 430, 31]
type = palfx
trigger1 = Time = 10
add = 54,22,-50
color = 100
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 0
add = 27,11,-25
color = 200
time = 10

[State 430, 31]
type = playsnd
trigger1 = Time = 20
value = f5,51

[State 9130, SetFatal]
type = changestate
trigger1 = time = 90
value = 3802

[Statedef 3802]; scorpio attacks
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3801
sprpriority = 2

[State 430, 31]
type = playsnd
trigger1 = Time = 0
value = f5,52
channel = 1
volumescale = 200
loop = 1

[State 430, 31]
type = playsnd
trigger1 = time = 2
value = f5,154

[State 430, 31]
type = playsnd
trigger1 = movehit
value = 30,14
persistent = 0

[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = s20,4
p2stateno = 3804
ground.cornerpush.veloff = -35
p2facing = 1
envshake.freq = 110
envshake.ampl = 5
envshake.time = 16

[State 2, Upperblood]
type = Helper
trigger1 = movehit
stateno = 7150
pos = 90,-80
postype = p1
ignorehitpause = 1
persistent = 0

[State 2, Upperblood]
type = targetbind
trigger1 = movehit
time = 3
pos = 100,0
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = target,stateno = 3806
value = 30, 17
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = target,stateno = 3806
value = 20, 17
persistent = 0

[State 0, Explod]
type = Explod
triggerall = target,stateno = 3804
trigger1 = gametime%4 = 0
anim = 499
pos = 0,-80
postype = p2
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0.2*(random%6-random%6),-1.4
accel = 0,0.01
random = 6,30
removetime = -2
scale = 0.6,1
sprpriority = 3-4*(random%3=0)
ownpal = 1

[State 2, blood]
type = helper
trigger1 = target,stateno = 3806
stateno = 7442
pos = 0,-50
postype = p2
persistent = 0

[State 2, blood]
type = helper
trigger1 = target,stateno = 3806
stateno = 7471
pos = 0,-50
postype = p2
persistent = 0

[State 2, blood]
type = helper
trigger1 = target,stateno = 3806
stateno = 7482
pos = 0,-80
postype = p2
persistent = 0

[State 2, blood]
type = helper
trigger1 = target,stateno = 3806
stateno = 7481
pos = 0,-90
postype = p2
persistent = 0

[State 2, blood]
type = helper
trigger1 = target,stateno = 3806
stateno = 7481
pos = 0,-90
postype = p2
facing = -1
persistent = 0

[State 2, blood]
type = helper
trigger1 = target,stateno = 3806
stateno = 7483-3*(random%3 = 0)
pos = 0,-60
postype = p2
facing = 1

[State 2, blood]
type = helper
trigger1 = target,stateno = 3806
stateno = 7475
pos = 0,-70
postype = p2
facing = -1

[State 2, blood]
type = helper
trigger1 = target,stateno = 3806
stateno = 6907
pos = 0,-70
postype = p2

[State 200, 7]
type = selfstate
trigger1 = time = 200
value = 3803

[Statedef 3803]; scorpio morph back
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
anim = 3802

[State 430, 31]
type = changeanim
trigger1 = animTime = 0
value = 0

[State 430, 31]
type = palfx
trigger1 = Time = 21
add = 108,66,-100
color = 0
time = 16

[State 430, 31]
type = palfx
trigger1 = Time = 37
add = 81,44,-75
color = 50
time = 12

[State 430, 31]
type = palfx
trigger1 = Time = 49
add = 54,22,-50
color = 100
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 59
add = 27,11,-25
color = 200
time = 10

[State 430, 31]
type = playsnd
trigger1 = Time = 14
value = f5,51

[State 200, 7]
type = selfstate
trigger1 = time = 70
value = 0
ctrl = 1


[Statedef 3804]; p2 poisoned
type    = S
movetype= H
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 21238

[State 2, 1]
type = velset
trigger1 = time > 3
x = -2

[State 2, Upperblood]
type = playsnd
trigger1 = time = 2
value = 3,0 + 2*(random%2)
channel = 3

[State 430, 31]
type = changestate
trigger1 = time = 60
value = 3805

[Statedef 3805]; p2 shakes
type    = S
movetype= H
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 5300

[State 2, Upperblood]
type = palfx
trigger1 = time > 0
add = -3*time,-time,-5*time
color = 60
time = 9999

[State 2, Upperblood]
type = playsnd
trigger1 = time = 0
value = 4,1
channel = 3

[State 430, 31]
type = changeanim
trigger1 = time = 0 && anim = 5300
value = 5720

[State 430, 31]
type = changeanim
trigger1 = time%4 = 0 && anim = 5300
value = 5300
elem = 1+random%4

[State 430, 31]
type = angledraw
trigger1 = time%8 < 4
scale = (0.8 + 0.2*(random%7)), 1

[State 430, 31]
type = angledraw
trigger1 = time%8 = 4
scale = 1, 1

[State 430, 31]
type = posadd
trigger1 = time%2 = 0
x = (2 + 2*(time > 12) + 2*(time > 26) + 2*(time > 40))*(1-2*(time%4 = 2))

[State 430, 31]
type = stopsnd
trigger1 = time = 60
channel = 3

[State 430, 31]
type = changestate
trigger1 = time = 60
value = 3806

[Statedef 3806]; p2 dies
type    = S
movetype= H
physics = S
ctrl = 0
velset = 0,0
anim = 888

[State 2, blood]
type = envshake
trigger1 = time = 0
time = 30
ampl = 6
freq = 90

[State 2, blood]
type = envcolor
trigger1 = time = 0 || time = 7
time = 3
value = 255,255,255

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = f5, 35
volumescale = 200

[State 430, 31]
type = stopsnd
trigger1 = time = 9
channel = 3

[State 430, 31]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 3010, 1]
type = lifeadd
trigger1 = time = 11
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 12
value = 5150




