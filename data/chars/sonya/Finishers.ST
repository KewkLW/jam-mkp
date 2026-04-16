;---------------------------------------;
;	-	 Fatality 1	 -	;
;---------------------------------------;
;--------- - sadistic cupid - ----------;
;---------------------------------------;

[Statedef 3000]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
sprpriority = 2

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

[State 0, Explod]
type = Explod
trigger1 = anim = 3000 && animelem = 4
anim = 3002
scale = const(size.xscale),const(size.yscale)
bindtime = -1
sprpriority = 3
ownpal = 1

[State 1200, Za]
type = helper
trigger1 = anim = 3000 && animelem = 4
stateno = 3001
pos = 0,-106
ownpal = 1
size.xscale = 0.5
size.yscale = 0.5

[State 430, 31]
type = playsnd
trigger1 = anim = 3000 && animelem = 9
value = 5, 1
channel = 3

[State 430, 31]
type = changeanim
trigger1 = time = 300
value = 3001

[State 200, 7]
type = selfstate
trigger1 = anim = 3001 && AnimTime = 0
value = 0
ctrl = 1

[Statedef 3001]; baloon
type    = S
movetype= I
physics = N
ctrl = 0
velset = 1.125,0
anim = 3010
sprpriority = 0

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 5,3
volumescale = 200

[State 200, 7]
type = selfstate
trigger1 = root,anim = 3000 && root,Animelem = 10
value = 3002

[Statedef 3002]; b-baloon!
type    = S
movetype= I
physics = N
ctrl = 0
velset = 6,0
sprpriority = 0

[State 430, 31]
type = veladd
trigger1 = time > 0
x = -0.25
y = 0.1625*ifelse(vel x > 0, -1, 1)

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 3011
bindtime = 1
vel = 0,0
random = 12,12
scale = 0.5,0.5
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = 4-2*(random%2)
ownpal = 1

[State 200, 7]
type = selfstate
trigger1 = vel x < -5
value = 3003

[Statedef 3003];b-b-baloon!!
type    = S
movetype= A
physics = N
ctrl = 0
velset = -6,0
sprpriority = 2

[State 430, 31]
type = veladd
trigger1 = time > 0
x = 0.4
y = 0.12

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 3011
bindtime = 1
vel = 0,0
random = 12,12
scale = 0.5,0.5
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = 4-2*(random%2)
ownpal = 1

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 5, 4
volumescale = 200

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = A, HA
hitflag = MAFD
sparkno = -1
p1stateno = 3004
p2stateno = 3010
p2facing = 1
hitsound   = s4,18
sprpriority = 5
palfx.add = 40,-120,30
palfx.time = 9999

[Statedef 3004]; hits
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 3012
sprpriority = 5

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 5, 5
channel = 0

[State 0, Explod]
type = angledraw
trigger1 = anim = 3012
scale = 1.5-0.1*sin(12*time),2-0.1*sin(12*time)

[State 0, Explod]
type = angledraw
trigger1 = anim = 3013
scale = 2,2

[State 0, Explod]
type = posset
trigger1 = time = 0
y = root,var(57)

[State 0, Explod]
type = targetbind
trigger1 = time = 0
pos = 0,0
time = 4

[State 430, 31]
type = changeanim
trigger1 = Time = 90
value = 3013

[State 0, Explod]
type = targetstate
trigger1 = anim = 3013
value = 3011
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = anim = 3013 && animelem = 2
value = 5, 6
channel = 0

[State 430, 31]
type = playsnd
trigger1 = anim = 3013 && animelem = 4
value = 5, 8
volumescale = 200

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animelem = 3; && target,authorname = "boss"
stateno = 7440
pos = 0,-50

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animelem = 4
stateno = 7440
pos = 0,-20

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animelem = 5
stateno = 7450
pos = 0,-20

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animelem = 5
stateno = 7460
pos = 0,-6

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animelemno(0) = 4
stateno = 6909-random%2
pos = 0,-70

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animelemno(0) = 5
stateno = 6909-random%2
pos = 0,-40

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animelemno(0) = 6
stateno = 6909-random%2
pos = 0,-10

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animelemno(0) = 7
stateno = 6909-random%2
pos = 0,-2

[State 430, 31]
type = helper
trigger1 = anim = 3013 && animtime = 0
stateno = 7444
pos = 0,6

[State 0, Explod]
type = Explod
trigger1 = anim = 3013 && animelem = 4
anim = 3020 + (root,numexplod(123) > 0) + 2*(root,numexplod(321) > 0)
bindtime = 1
shadow = -1,-1,-1
sprpriority = 3
ownpal = 1

[State 430, 31]
type = sprpriority
trigger1 = anim = 3013 && animelem = 7
value = 0

[State 430, 31]
type = destroyself
trigger1 = anim = 3013 && animtime = 0

[Statedef 3010]; p2 caught
type    = S
movetype= H
physics = S
velset = 0,0
ctrl = 0
anim = 21238


[State 0, Explod]
type = angledraw
trigger1 = 1
value = -12

[State 9125, 2.6]
type = playsnd
trigger1 = time = 3
value = 3,12
channel = 3

[Statedef 3011];p2 dies
type    = S
movetype= H
physics = S
velset = 0,0
ctrl = 0

[State 0, Explod]
type = envshake
trigger1 = time = 0
ampl = 3
freq = 70
time = 30

[State 0, Explod]
type = changeanim
trigger1 = time = [4,8)
value = 10
elem = 1

[State 0, Explod]
type = angledraw
trigger1 = anim != 10 && time = [4,8)
value = -12
scale = 1,0.8

[State 0, Explod]
type = changeanim
trigger1 = time = [8,12)
value = 10
elem = 2

[State 0, Explod]
type = angledraw
trigger1 = anim != 10 && time = [8,12)
value = -12
scale = 1,0.7

[State 9125, 2.6]
type = playsnd
trigger1 = time = 4
value = 4,1
channel = 3

[State 9125, 0.3]
type = varset
trigger1 = time = 11
v = 26
value = 1

[State 9125, 2.6]
type = lifeadd
trigger1 = time = 16
value = -9999

[State 9125, 2]
type = Selfstate
trigger1 = Time = 17
value = 5150

;---------------------------------------;
;	-	 Fatality 2	 -	;
;---------------------------------------;
;---------- - kiss of death - ----------;
;---------------------------------------;

[Statedef 3100]
type    = S
movetype= A
physics = S
juggle  = 1
velset = 0,0
ctrl = 0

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
trigger1 = 1
V = 4
value = 1

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelem = 4
anim = 3101
bindtime = -1
sprpriority = 4
ownpal = 1

[State 430, 31]
type = playsnd
trigger1 = anim = 3100 && animelem = 3
value = 5, 2

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelemno(0) = [6,10]
anim = 3104
pos = 26*const(size.xscale),-102*const(size.yscale)
postype = p1
random = 12,4
bindtime = 3
scale = 0.5,0.5
vel = 2,-3+0.3*(random%7-random%7)
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = -2
ignorehitpause = 1


[State 430, 31]
type = playsnd
trigger1 = anim = 3100 && animelem = 10
value = 5, 9
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelem = 11
anim = 3102
pos = 37*const(size.xscale),-87*const(size.yscale)
bindtime = 20
vel = 2,0
accel = -0.02,0
sprpriority = 4
ownpal = 1
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelem = 12
anim = 3103
pos = 37*const(size.xscale),-87*const(size.yscale)
bindtime = 1
vel = 1,0
accel = -0.02,0
sprpriority = 3
ownpal = 1
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = anim = 3100 && animelemno(0) = [11,12]
anim = 3104
pos = 40*const(size.xscale),-88*const(size.yscale)
postype = p1
random = 20,4
bindtime = 2
scale = 0.5,0.5
vel = 3,-1+0.3*(random%7-random%7)
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = -2
ignorehitpause = 1


[State 430, 31]
type = playsnd
trigger1 = anim = 3100 && animelem = 11
value = 5, 10
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 3102
anim = 3103
pos = p2dist x+10,-70
scale = 0.5,1
;vel = 3,0
;accel = -0.04,0
bindtime = 4
sprpriority = 3
ownpal = 1
ignorehitpause = 1
persistent = 0

[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = s30,999
p2stateno = 3102
p2facing = 1

[State 3000, 2]
type = Helper
trigger1 = movecontact = 2
ID = 3102
pos = 0,0
postype = P2
stateno = 3101
helpertype = normal
ownpal = 1
persistent = 0
size.xscale = 1+0.12*(target,authorname = "boss")
size.yscale = 1+0.12*(target,authorname = "boss")

[State 3000, 3]
type = changeanim
trigger1 = movecontact = 180
value = 3001

[State 3000, 3]
type = selfState
trigger1 = anim = 3001 && AnimTime = 0
value = 0
ctrl = 1


[Statedef 3101];skelet
type    = S
movetype= I
physics = N
anim = 3105
velset = 0,0
sprpriority = 2
ctrl = 0


[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 5, 7
volumescale = 200

[State 430, 31]
type = playsnd
trigger1 = time = 12
value = 5, 11
loop = 1
volumescale = 60

[State 0, Explod]
type = changeanim
trigger1 = time < 8
trigger2 = time > 90
value = anim

[State 0, Explod]
type = posadd
trigger1 = animelem = 2
x = -1

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 3104
pos = -10-5*(animelemno(0) = 2),-82-5*(animelemno(0) = 2)
postype = p1
random = 12,40
bindtime = 3
scale = 0.67,0.67
vel = -6+4*(time > 70),-1*(time > 70)+0.5*(random%7-random%7)
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = 4-6*(random%2)
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = time < 70
anim = 3104
pos = -8,-60
postype = p1
random = 12,90
bindtime = 3
scale = 0.67,0.67
vel = -4,0.3*(random%7-random%7)
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
sprpriority = 4-6*(random%2)
ignorehitpause = 1

[Statedef 3102];p2
type    = S
movetype= H
physics = N
juggle  = 1
velset = 0,0
anim = 5001
sprpriority = 1
ctrl = 0
facep2 = 1

[State 430, 31]
type = playsnd
trigger1 = time = 1
value = 4, 1
channel = 3

[State 0, Explod]
type = Explod
trigger1 = time = 1
anim = 5724
scale = const(size.xscale), const(size.yscale)
bindtime = 20
vel = -9,0
removetime = 180
sprpriority = 3
ownpal = 0



[State 0, Explod]
type = explod
trigger1 = time < 12 && !selfanimexist(5724)
anim = 5006
sprpriority = 3
bindtime = 1
vel = -8,0
pos = -20,-60
scale = 1.2*const(size.xscale),0.03*const(size.yscale)
random = 20,120
ownpal = 0
removetime = 60

[State 0, Explod]
type = explod
trigger1 = time < 12 && !selfanimexist(5724)
anim = 5006
sprpriority = 3
bindtime = 3
vel = -8,0
pos = -30,-60
scale = 1.2*const(size.xscale),0.03*const(size.yscale)
random = 20,120
ownpal = 0
removetime = 60

[State 867033, 3]
type = palfx
trigger1 = time = 0
add = -60,-60,-60
time = 9999

[State 430, 31]
type = posadd
trigger1 = time = 12
x = -30

[State 867033, 3]
type = varset
trigger1 = time = 0
v = 26
value = 1

[State 867033, 3]
type = lifeadd
trigger1 = time = 25
value = -9999

[State 867033, 3]
type = changeState
trigger1 = time = 26
value = 5150



;---------------------------------------;
;	-	 Fatality 3	 -	;
;---------------------------------------;
;---------- - mk4 leg split - ----------;
;---------------------------------------;

[Statedef 3200]
type    = S
movetype= A
physics = S
juggle  = 1
velset = 0,0
ctrl = 0

[State 430, 31]
type = changeanim
trigger1 = Time < 30
value = anim
elem = animelemno(0)

[State 430, 31]
type = changeanim
trigger1 = Time = 30
value = 3200

[State 9130, SetFatal]
type = Varset
trigger1 = 1
V = 4
value = 1

[State 9130, SetFatal]
type = posset
trigger1 = time = 0
y = var(57)

[State 430, 31]
type = playsnd
trigger1 = anim = 3200 && animelem = 4
value = f5, 156


[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = 5,140
p1stateno = 3201
p2stateno = 3202
p2facing = 1

[State 3000, 3]
type = selfState
trigger1 = time = 300
value = 0
ctrl = 1


[Statedef 3201]; grab v1
type    = S
movetype= A
physics = N
anim = 1101
sprpriority = 2

[State -2, 34]
type = Playsnd
trigger1 = time = 0
value = f5,141

[State -2, shift phase1]
type = selfstate
trigger1 = time = 0
trigger1 = target,selfanimexist(5813) = 1
value = 3220

[State -2, shift phase2]
type = selfstate
trigger1 = time = 0
trigger1 = target,selfanimexist(5811) = 1
value = 3210

[State -2, 34]
type = Playsnd
trigger1 = animelem = 3
value = f5,155

[State 810, Bind 7]
type = TargetBind
trigger1 = time = 0
pos = 0, 0
time = 30

[State 810, State End]
type = turn
trigger1 = Animtime =  0

[State 810, State End]
type = posadd
trigger1 = Animtime =  0
x = -40

[State -2, 34]
type = Playsnd
trigger1 = animelem = 6
value = 5,12
volumescale = 200
persistent = 0


[State -2, 34]
type = helper
trigger1 = animelem = 6
pos = -80,-6
stateno = 7440
persistent = 0

[State -2, 34]
type = helper
trigger1 = animelem = 6
pos = -80,-6
stateno = 7450
persistent = 0


[State -2, 34]
type = helper
trigger1 = time = [34,36]
pos = -80,-6
stateno = 7470

[State -2, 34]
type = helper
trigger1 = time = [34,36]
pos = -80,-6
stateno = 7470
facing = -1

[State -2, 34]
type = changeanim
trigger1 = animelem = 7 && time < 102
value = anim
elem = 6

[State -2, 34]
type = helper
trigger1 = animelem = 7
pos = -80,4
stateno = 7444
persistent = 0

[State -2, 34]
type = Playsnd
trigger1 = animelem = 6
value = 4,21
volumescale = 200
persistent = 0

[State 810, State End]
type = ChangeState
trigger1 = Animtime = 0
value = 0
ctrl = 1

;-------------

[Statedef 3202]; p2 head first
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 1

[State 820, 1]
type = ChangeAnim2
Trigger1 = Time = 0
value = 3201

[State 820, 1]
type = screenbound
Trigger1 = 1
value = 0
movecamera = 1,0

[State -2, 34]
type = Playsnd
trigger1 = time = 2
value = 3,8
channel = 3


[State -2, 34]
type = Playsnd
trigger1 = time = 3
value = 3,11
channel = 3

[State 820, 1]
type = envshake
Trigger1 = anim = 3201 && animelem = 12
ampl = 8
freq = 90
time = 60

[State -2, 34]
type = Playsnd
trigger1 = anim = 3201 && animelem = 12
value = f5,0

[State 821, 4] ;Hit ground
type = changeState
trigger1 = time = 100
value = 3203

[Statedef 3203]; p2 head smashed
type    = S
movetype= H
physics = N
velset = 0,0
sprpriority = 2

[State 820, 1]
type = screenbound
Trigger1 = 1
value = 0
movecamera = 1,0

[State 820, 1]
type = varset
Trigger1 = Time = 0
v = 26
value = 1

[State 0, Explod]
type = Explod
trigger1 = time = 1
anim = 702
pos = 200,0
facing = -1
bindtime = 1
removetime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 4
shadow = 0,0,0

[State 820, 1]
type = posadd
Trigger1 = Time = 2
x = 80

[State -2, 34]
type = Playsnd
trigger1 = time = 2
value = f7,0
channel = 3

[State 820, 1]
type = envshake
Trigger1 = time = 2
ampl = 4
freq = 70
time = 12

[State 820, 1]
type = lifeadd
Trigger1 = Time = 2
value = -9999

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = time > 2
value = 5150

;--------------
[Statedef 3210]; grab v2
type    = S
movetype= A
physics = N
anim = 1101
sprpriority = 2

[State -2, 34]
type = targetstate
trigger1 = time = 0
value = 3211

[State 820, 1]
type = posadd
Trigger1 = time%3 = 0 && time = [20,60]
x = -4+8*(time%6 = 3)

[State -2, 34]
type = changeanim
trigger1 = time < 40
value = anim

[State -2, 34]
type = Playsnd
trigger1 = animelem = 3
value = f5,156

[State 810, Bind 7]
type = TargetBind
trigger1 = time < 40
pos = 0, 0
time = 30

[State 810, State End]
type = turn
trigger1 = Animtime =  0

[State 810, State End]
type = posadd
trigger1 = Animtime =  0
x = -40

[State -2, 34]
type = helper
trigger1 = animelem = 2
pos = 92,-70
stateno = 7450
persistent = 0


[State -2, 34]
type = Playsnd
trigger1 = time = 30
value = 5,7

[State -2, 34]
type = Playsnd
trigger1 = animelem = 2
value = 5,0
volumescale = 200

[State -2, 34]
type = helper
trigger1 = time%16 = 6 && animelemno(0) = [3,6]
pos = 92,-70
stateno = 7460

[State -2, 34]
type = changeanim
trigger1 = animelem = 7 && time < 142
value = anim
elem = 6

[State -2, 34]
type = helper
trigger1 = target,stateno = 3213
pos = 20,4
postype = p2
stateno = 7444
persistent = 0

[State 810, State End]
type = ChangeState
trigger1 = Animtime = 0
value = 0
ctrl = 1

;-------------

[Statedef 3211]; p2 goes up
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 1

[State 820, 1]
type = ChangeAnim2
Trigger1 = Time < 40
value = 3202

[State 820, 1]
type = screenbound
Trigger1 = 1
value = 0
movecamera = 1,0

[State 0, Explod]
type = Explod
trigger1 = animelem = 2
anim = 5812
pos = -92,0
bindtime = 1
removetime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
shadow = -1,-1,-1

[State -2, 34]
type = Playsnd
trigger1 = animelem = 2
value = 3,0 + 2*(random%2)
channel = 3

[State -2, 34]
type = Playsnd
trigger1 = time = 3
value = 3,8
channel = 3

[State -2, 34]
type = Playsnd
trigger1 = time = 20
value = 3,12
channel = 3

[State 820, 4351]
type = posAdd
Trigger1 = anim = 3202 && animelem = 7
x = 40
persistent = 0

[State 821, 4] ;Hit ground
type = changeState
trigger1 = anim = 3202 && animelem = 7
value = 3212

[Statedef 3212]; p2 goes down
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 2

[State -2, 34]
type = Playsnd
trigger1 = time = 0
value = f7,1

[State 820, 1]
type = envshake
Trigger1 = Time = 0
ampl = 4
freq = 90
time = 16

[State 820, 1]
type = veladd
Trigger1 = Time = 0
x = 3
y = -6

[State 820, 1]
type = veladd
Trigger1 = Time > 0
y = 0.5

[State 820, 1]
type = ChangeAnim2
Trigger1 = vel y >= 3
value = 3202
elem = 8

[State 821, 4] ;Hit ground
type = changeState
trigger1 = pos y > var(57) && vel y > 0
value = 3213

[Statedef 3213]; p2 dies??
type    = S
movetype= H
physics = N
velset = 0,0
sprpriority = 2

[State 820, 1]
type = varset
Trigger1 = Time = 0
v = 26
value = 1

[State 0, Explod]
type = Explod
trigger1 = time = 1
anim = 5811
bindtime = 1
removetime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 4
shadow = 0,0,0

[State 820, 1]
type = posadd
Trigger1 = Time = 2
x = 80

[State -2, 34]
type = Playsnd
trigger1 = time = 2
value = f7,0

[State 820, 1]
type = envshake
Trigger1 = time = 2
ampl = 4
freq = 70
time = 12

[State 820, 1]
type = lifeadd
Trigger1 = Time = 2
value = -9999

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = time > 2
value = 5150

;--------------
[Statedef 3220]; grab v3
type    = S
movetype= A
physics = N
anim = 3210
sprpriority = 2

[State -2, 34]
type = targetstate
trigger1 = time = 0
value = 3221

[State 820, 1]
type = posadd
Trigger1 = time%3 = 0 && time = [44,84]
x = -4+8*(time%6 = 3)

[State -2, 34]
type = Playsnd
trigger1 = time = 50
value = 5,7

[State -2, 34]
type = Playsnd
trigger1 = animelem = 6
value = 5,0
volumescale = 200


[State -2, 34]
type = Playsnd
trigger1 = animelem = 5
value = f5,151

[State 810, Bind 7]
type = TargetBind
trigger1 = animelemno(0) = 1
pos = 92, 0
time = 1

[State 810, Bind 7]
type = TargetBind
trigger1 = animelemno(0) = 2
pos = 88, -36
time = 1

[State 810, Bind 7]
type = TargetBind
trigger1 = animelemno(0) = 3
pos = 100, -70
time = 1

[State 810, Bind 7]
type = TargetBind
trigger1 = animelemno(0) = 4
pos = 95, -120
time = 1

[State 810, Bind 7]
type = Targetstate
trigger1 = animelem = 5
value = 3222

[State 810, Bind 7]
type = TargetBind
trigger1 = animelem = 5
pos = 35, -108
time = 1

[State -2, 34]
type = helper
trigger1 = animelem = 5
stateno = 7440
pos = 35,-108

[State -2, 34]
type = helper
trigger1 = animelem = 6
;pos = 35,-110
stateno = 31;7450
persistent = 0

[State -2, 34]
type = helper
trigger1 = animelem = 6
pos = 75,-110
stateno = 7150
persistent = 0

[State -2, 34]
type = helper
trigger1 = animelem = 6
pos = -30,-110
stateno = 7150
facing = -1
persistent = 0

[State -2, 34]
type = helper
trigger1 = target,stateno = 3223
pos = 85,5
postype = p2
stateno = 7443
persistent = 0

[State -2, 34]
type = helper
trigger1 = target,stateno = 3223
pos = 390,0
postype = p2
facing = -1
stateno = 7443
persistent = 0

[State 810, State End]
type = ChangeState
trigger1 = Animtime = 0
value = 0
ctrl = 1

;-------------

[Statedef 3221]; p2 caught!
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 1
anim = 21238

[State 820, 1]
type = screenbound
Trigger1 = 1
value = 0
movecamera = 0,0

[State 0, Explod]
type = Explod
trigger1 = time = 30
anim = 5813
ID = 302
pos = 0,40000
bindtime = 1
removetime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 4

[State 820, 1]
type = angledraw
Trigger1 = time = [12,18)
value = -12

[State 820, 1]
type = angledraw
Trigger1 = time = [18,24)
value = -50

[State 820, 1]
type = angledraw
Trigger1 = time >= 24
value = -102

[State -2, 34]
type = Playsnd
trigger1 = time = 2
value = 3,8
channel = 3

[State -2, 34]
type = Playsnd
trigger1 = time = 3
value = 3,12
channel = 3

[Statedef 3222]; p2 ripped!
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 1

[State 820, 1]
type = envshake
Trigger1 = Time = 0
ampl = 6
freq = 70
time = 16

[State 820, 1]
type = angledraw
Trigger1 = time = 0
value = -102

[State 820, 1]
type = screenbound
Trigger1 = 1
value = 0
movecamera = 0,0


[State 820, 4351]
type = envcolor
Trigger1 = time = 0
value = 255,255,255
time = 4

[State 820, 4351]
type = changeanim
Trigger1 = time = 1
value = 5813

[State 820, 4351]
type = changeanim
Trigger1 = time > 1
value = 5813
elem = animelemno(100)

[State 820, 4351]
type = posAdd
Trigger1 = time = 2
x = -90

[State 0, Explod]
type = Explod
trigger1 = time = 1
anim = 5811
ID = 303
pos = 40,0
facing = -1
vfacing = -1
vel = 5,-4
accel = 0,0.5
bindtime = 1
removetime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
shadow = -1,-1,-1

[State -2, 34]
type = Playsnd
trigger1 = time = 2
value = 4,1
channel = 3


[State 820, 4351]
type = velAdd
Trigger1 = time = 2
x = -5
y = -3

[State 820, 4351]
type = velAdd
Trigger1 = time > 2
y = 0.5

[State 821, 4] ;Hit ground
type = changeState
trigger1 = time = 30
value = 3223

[Statedef 3223]; p2 dies
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 2

[State 820, 1]
type = screenbound
Trigger1 = 1
value = 0
movecamera = 0,0

[State -2, 34]
type = Playsnd
trigger1 = time = 0 || time = 7
value = f7,1

[State 820, 1]
type = envshake
Trigger1 = Time = 0
ampl = 3
freq = 70
time = 16

[State 820, 1]
type = posset
Trigger1 = Time = 0
y = var(57)

[State 820, 1]
type = modifyexplod
Trigger1 = Time = 0
ID = 302
pos = 0,0
postype = p1
bindtime = 1

[State 820, 1]
type = removeexplod
Trigger1 = Time = 0
ID = 303

[State 820, 1]
type = varset
Trigger1 = Time = 0
v = 26
value = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 5811
pos = 410,0
facing = -1
bindtime = 1
removetime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 4
shadow = 0,0,0

[State 820, 1]
type = posadd
Trigger1 = Time = 20
x = p2dist x - 70

[State 820, 1]
type = lifeadd
Trigger1 = Time = 20
value = -9999

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = time > 20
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
trigger1 = anim = 3700 && animelem = 3
value = f5, 50
volumescale = 200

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
type = selfstate
trigger1 = time = 240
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
add = -81,-75,-60
color = 0
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 40
add = -54,-50,-40
color = 60
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 30
add = -27,-25,-20
color = 120
time = 10

[State 430, 31]
type = playsnd
trigger1 = Time = 50
value = f5,51

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 4

[State 0, Explod]
type = playsnd
trigger1 = anim = 3800 && animelem = 2
value = 5,13
volumescale = 200

[State 9130, SetFatal]
type = changestate
trigger1 = time = 120
value = 3801

[Statedef 3801]
type    = A
movetype= A
physics = N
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
type = veladd
trigger1 = animelem = 3
x = 6
y = -6

[State 430, 31]
type = playsnd
trigger1 = animelem = 2
value = f5,15

[State 430, 31]
type = playsnd
trigger1 = time = 2
value = 300,0
channel = 3
volumescale = 60

[State 430, 31]
type = veladd
trigger1 = animelemtime(3) > 0
y = 0.3


[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = 5,0
p1stateno = 3802
p2stateno = 3805
p2facing = 1

[State 200, 7]
type = selfstate
trigger1 = time = 100
value = 3803

[Statedef 3802]
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
anim = 3802
sprpriority = 2

[State 0, TargetBind]
type = TargetBind
trigger1 = 1
time = 1
pos = 60,20

[State 430, 31]
type = veladd
trigger1 = time > 0
y = 0.5

[State 2, Upperblood]
type = Helper
trigger1 = time = 3
ID = 28
stateno = 7150
pos = 100, -80
postype = p1
persistent = 0
ignorehitpause = 1



[State 430, 31]
type = playsnd
trigger1 = animelem = 6
value = f5,18
volumescale = 70

[State 200, 7]
type = selfstate
trigger1 = pos y > var(57) + 30
value = 3803


[Statedef 3803]
type    = S
movetype= A
physics = S
juggle  = 2
ctrl = 0
anim = 3803
velset = 0,0
sprpriority = 4


[State 0, TargetBind]
type = TargetBind
trigger1 = time = 0
time = 30
pos = 10,0

[State 0, TargetBind]
type = Targetstate
trigger1 = time = 0
value = 3806

[State 430, 31]
type = posadd
trigger1 = time = 0
x = 30

[State 430, 31]
type = posset
trigger1 = time = 0
y = var(57)

[State 2, Upperblood]
type = Helper
trigger1 = animelem = 3
ID = 28
stateno = 7460
pos = 40, -6
postype = p1

[State 2, Upperblood]
type = Helper
trigger1 = animelem = 3
ID = 28
stateno = 7470
pos = 40, -12
facing = 1-2*(random%2)
postype = p1

[State 430, 31]
type = playsnd
trigger1 = animelem = 3
value = f5,16

[State 200, 7]
type = selfstate
trigger1 = time = 180
value = 3804

[Statedef 3804]
type    = S
movetype= I
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3804
sprpriority = 2

[State ]
type = Helper
trigger1 = time = 0
helpertype = Normal
stateno = 7444
pos = 40, 4
postype = p1
ignorehitpause = 1
ownpal = 1

[State 430, 31]
type = posadd
trigger1 = anim = 3804 && animelem = 3
x = -20

[State 430, 31]
type = changeanim
trigger1 = time = 30
value = 0

[State 430, 31]
type = palfx
trigger1 = Time = 30
add = -81,-75,-60
color = 0
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 40
add = -54,-50,-40
color = 60
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 50
add = -27,-25,-20
color = 120
time = 10

[State 430, 31]
type = playsnd
trigger1 = Time = 20
value = f5,51

[State 200, 7]
type = selfstate
trigger1 = time = 60
value = 0
ctrl = 1

[Statedef 3805]
type    = A
movetype= H
physics = N
juggle  = 2
ctrl = 0
velset = 0,0

[State 430, 31]
type = changeanim
trigger1 = 1
value = 5050

[State 0, Explod]
type = playsnd
trigger1 = time = 2
value = 4,1
channel = 3

[Statedef 3806]
type    = S
movetype= H
physics = S
juggle  = 2
ctrl = 0
velset = 0,0

[State 430, 31]
type = envshake
trigger1 = time = 0
freq = 70
time = 12
ampl = 7

[State 430, 31]
type = envshake
trigger1 = time%18 = 12
freq = 90
time = 12
ampl = 3

[State 430, 31]
type = playsnd
trigger1 = time%18 = 12
value = 3,0 + 2*(random%2)
channel = 3

[State 430, 31]
type = changeanim
trigger1 = time%18 = 12
value = 5170

[State 430, 31]
type = changeanim
trigger1 = time%18 = 0
value = 5140

[State 3010, 1]
type = lifeadd
trigger1 = time = 180
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 181
value = 5150