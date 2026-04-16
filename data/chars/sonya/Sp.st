[Statedef 1000]   ;Fireball
type    = S
movetype= I
physics = S
juggle  = 2
velset = 0,0
anim = 1000
ctrl = 0
sprpriority = 2

[State 1200, open]
type = statetypeset
trigger1 = AnimElem = 4 
movetype = A

[State 1000, 7]
type = playsnd
trigger1 = Time = 0
value = 4,17
volumescale = 200
channel = 0


[State a1200, 2at]
type = Explod
trigger1 = time = 0
anim = 1001
scale = const(size.xscale),const(size.yscale)
sprpriority  = 4
bindtime = -1
ownpal = 1
removeongethit = 1

[State 0, Helper]
type = Helper
trigger1 = time = 14
helpertype = normal ;player
stateno = 1001
pos = 100*const(size.xscale),-88*const(size.yscale)
ownpal = 1
;size.xscale = 0.76
;size.yscale = 0.76

[State 1000, 7]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

[Statedef 1001]   ;fireball itself
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 1002
ctrl = 0
sprpriority = 2

[State 1000, 7]
type = velset
trigger1 = time > 1
x = 8

[State 1000, 7]
type = playsnd
trigger1 = Time = 0
value = 4,6
volumescale = 50

[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact
attr = S, NP
damage    = 190, 30
animtype = Light
air.animtype = Back
projremove = 1
guardflag = HL
pausetime = 0,2
sparkno = -1
guard.sparkno = -1
hitsound   = S4,18
guardsound = S4,19
ground.type = High
ground.slidetime = 20
ground.hittime  = 15
ground.velocity = -15,0
air.velocity = -4,-5
yaccel = 0.5
guard.dist = 90
air.fall = 1
fall.recover = 0
air.juggle = 3
kill       = (root,Var(9) = 0)
fall.kill  = (root,Var(9) = 0)
guard.kill = (root,Var(9) = 0)
p2stateno = 21238
hitonce = 1

[State 0, Explod]
type = Explod
trigger1 = frontedgedist > -90
anim = 1003
pos = 0,0
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 2
scale = 0.03,0.1
sprpriority = 3
ownpal = 1

[State 1000, 7]
type = envshake
trigger1 = moveguarded
ampl = 3
freq = 60
time = 16
ignorehitpause = 1

[State 1000, 7]
type = selfState
trigger1 = movecontact
value = 1002
ignorehitpause = 1

[State 1000, 7]
type = destroyself
trigger1 = frontedgedist < -100

[Statedef 1002]   ;fireball hits
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 1010
ctrl = 0
sprpriority = 4

[State 1000, 7]
type = playsnd
trigger1 = Time = 0
value = 4,8
;volumescale = 200

[State 1000, 7]
type = targetvelset
trigger1 = time < 12 && target,stateno = [150,159]
x = -2
ignorehitpause = 1

[State 0, Explod]
type = posset
trigger1 = time < 12 && target,movetype = H
x = target,pos x

[State 1000, 7]
type = targetvelset
trigger1 = target,stateno = 21239
x = -4*ifelse(target,vel x < 0, 1, -1)
ignorehitpause = 1

[State 0, Projectile]
type = helper
trigger1 = time < 12 && time%2 = 0
stateno = 1004
facing = -1
ownpal = 1
size.xscale = 0.67
size.xscale = 0.67

[State 0, Projectile]
type = helper
trigger1 = time < 12 && time%2 = 1
stateno = 1005
ownpal = 1
size.xscale = 0.67
size.xscale = 0.67

[State 1000, 7]
type = destroyself
trigger1 = animtime = 0

[Statedef 1003]   ;fireball flies back
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
ctrl = 0
sprpriority = 2

[State 1000, 7]
type = turn
trigger1 = Time = 0

[State 1000, 7]
type = posadd
trigger1 = Time = 0
x = 10

[State 1000, 7]
type = velset
trigger1 = time > 0
x = 8

[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact
attr = S, HP
damage    = 190, 30
affectteam = F
animtype = Light
air.animtype = Back
projremove = 1
hitflag = HAF
guardflag = HL
pausetime = 0,2
sparkno = -1
guard.sparkno = -1
hitsound   = S4,18
guardsound = S4,19
ground.type = High
ground.slidetime = 20
ground.hittime  = 15
ground.velocity = -15,0
air.velocity = -4,-5
yaccel = 0.5
guard.dist = 90
air.fall = 1
fall.recover = 0
air.juggle = 3
kill       = (enemy,Var(9) = 0)
fall.kill  = (enemy,Var(9) = 0)
guard.kill = (enemy,Var(9) = 0)
p2stateno = 21238
hitonce = 1

[State 1000, 7]
type = envshake
trigger1 = moveguarded
ampl = 3
freq = 60
time = 16
ignorehitpause = 1

[State 0, Explod]
type = Explod
trigger1 = frontedgedist > -90
anim = 1003
pos = 0,0
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 2
scale = 0.03,0.1
sprpriority = 3
ownpal = 1

[State 1000, 7]
type = selfState
trigger1 = movecontact
value = 1002
ignorehitpause = 1

[State 1000, 7]
type = destroyself
trigger1 = frontedgedist < -100

[Statedef 1004]     ;blob 1
type    = A
movetype= I
physics = N
juggle  = 2
velset = 0,0
anim = 1011
ctrl = 0

[State 1000, 7]
type = veladd
trigger1 = time = 0
x = 1+0.5*(random%7)
y = -4-0.8*(random%7)

[State 1000, 7]
type = veladd
trigger1 = time > 0
y = 0.4

[State 0, Explod]
type = Explod
trigger1 = pos y > root,var(57)-6
anim = 1012
pos = 0,20
postype = p1  ;p2,front,back,left,right
facing = 1-2*(random%2)
bindtime = 1
random = 4,6
scale = const(size.xscale),const(size.yscale)
sprpriority = -2
ownpal = 1
persistent = 0

[State 0, Explod]
type = destroyself
trigger1 = pos y > root,var(57)-6

[Statedef 1005]     ;blob 2
type    = A
movetype= I
physics = N
juggle  = 2
velset = 0,0
anim = 1011
ctrl = 0

[State 1000, 7]
type = veladd
trigger1 = time = 0
x = 0.3+0.5*(random%7)
y = -5-0.8*(random%7)

[State 1000, 7]
type = veladd
trigger1 = time > 0
y = 0.4

[State 0, Explod]
type = Explod
trigger1 = pos y > root,var(57)-6
anim = 1012
pos = 0,20
postype = p1  ;p2,front,back,left,right
facing = 1-2*(random%2)
bindtime = 1
random = 4,6
scale = const(size.xscale),const(size.yscale)
sprpriority = -2
ownpal = 1
persistent = 0

[State 0, Explod]
type = destroyself
trigger1 = pos y > root,var(57)-6

;---------------------------------------

[Statedef 1100]
type    = S
movetype= A
physics = N
juggle  = 0
velset = 0,0
ctrl = 0
anim = 1100
sprpriority = 3
facep2 = 1

[State 800, 2]
type = posadd
Triggerall = p2dist x > 20
trigger1 = time = 1
trigger2 = animelem = 2
x = 20

[State 800, 2]
type = posadd
trigger1 = animelem = 3
trigger2 = animelem = 4
x = 10

[State 800, 2]
type = posadd
Trigger1 = animelem = 13 || animelem = 14
x = -20

[State 800, 2]
type = playsnd
Trigger1 = Animelem = 3
value = f5,15

[State 800, 1]
type = HitDef
Trigger1 = !movecontact
trigger1 = abs(p2dist y) < 20
damage = 0;(p2stateno = 9010)
pausetime = 0,0
attr = S, NT          ;Attributes: Standing, Normal Throw
hitflag = MAF          ;Affect only ground people who are not being hit
guardflag = L
priority = 1, Miss    ;Throw has low priority, must be miss or dodge type.
hitsound = 5,140
guardsound = 5,14
sparkno = -1          ;No spark
guard.sparkno = -1
sprpriority = 2      ;Draw in front of p2
p2facing = 1       ;Force p2 to face KFM
;p1stateno = 1101       ;On success, KFM changes to state 810
;p2stateno = 1102       ;If hit, p2 changes to state 820 in KFM's cns
ground.hittime = 12
ground.slidetime = 12
ground.cornerpush.veloff = -5
guard.dist = 130
fall = 1
fall.recover = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
hitonce = 1

[State 820, 1]
type = selfstate
Trigger1 = movehit
value = 1101

[State 800, 2]
type = statetypeset
Trigger1 = moveguarded || p2dist x < 0
value = S
movetype = I

[State 820, 1]
type = null;width
Trigger1 = moveguarded
value = 0,58

[State 800, 2]
type = ChangeState
Trigger1 = Animtime = 0
value = 0
ctrl = 1

;-------------

[Statedef 1101]
type    = S
movetype= A
physics = N
anim = 1101
sprpriority = 2

[State 820, 1]
type = targetstate
Trigger1 = time = 0
value = 1102

[State -2, 34]
type = Playsnd
trigger1 = time = 0
value = f5,141

[State -2, 34]
type = Playsnd
trigger1 = animelem = 3
value = f5,156

[State 810, Bind 7]
type = TargetBind
trigger1 = time = 0
pos = -40, 0
time = 30

[State 5110, 4]
type = varset
trigger1 = time = 0
v = 11
value = 0

[State 5110, 4]
type = varset
trigger1 = time = [2,12]
trigger1 = target,var(21) <= 2
v = 11
value = 1;350-250*(target,var(21) > 2)

[State 5110, 4]
type = targetlifeadd
trigger1 = animelem = 6 && var(11) = 1
value = -250
kill = 0

[State 5110, 4]
type = targetlifeadd
trigger1 = animelemtime(6) = 1 && target,life = 1
trigger1 = var(9) = 0 || var(19) > 0
value = -1

[State -2, 34]
type = Playsnd
trigger1 = animelem = 6
value = 4,21
volumescale = 200

[State 820, 4351]
type = playerpush
Trigger1 = 1
value = 0

[State 810, State End]
type = ChangeState
trigger1 = Animtime =  0
value = 0
ctrl = 1

;-------------

[Statedef 1102]
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 1

[State -2, 34]
type = selfstate
trigger1 = time = 1 && gethitvar(isbound) = 0
value = 21239

[State 820, invoff]
type = varset
Trigger1 = time = 0
v = 17
value = 0

[State 820, 1]
type = ChangeAnim2
Trigger1 = Time = 0
value = 1102

[State 820, 1]
type = screenbound
Trigger1 = 1
value = 0
movecamera = 1,0

[State -2, 34]
type = Playsnd
trigger1 = time = 3
value = 3,0+2*(random%2)
channel = 3

[State 820, 4351]
type = posAdd
Trigger1 = anim = 1102 && animtime = 0
x = 70
persistent = 0

[State 820, 4351]
type = lifeAdd
Trigger1 = anim = 1102 && animtime = 0
value = -100
kill = 0

[State 821, 4] ;Hit ground
type = changeState
trigger1 = anim = 1102 && animtime = 0
value = 32

[Statedef 32]; fall
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 2
anim = 5140

[State 820, 4351]
type = varadd
Trigger1 = time = 0
v = 21
value = 1

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = time > 0 && prevstateno = 26
value = 5110

[State -2, 34]
type = Playsnd
trigger1 = time = 1
value = 3,0+2*(random%2)
channel = 3

[State -2, 34]
type = Playsnd
trigger1 = time = 1
value = f7,1

[State 820, 1]
type = envshake
Trigger1 = Time = 1
ampl = 8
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

[State 821, 4] ;Hit ground
type = changeanim
trigger1 = time > 0
value = 5160
persistent = 0

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = pos y >= var(57) && vel y > 0
value = 5110

;=====================================

[Statedef 1200]; square wave punch
type    = A
movetype= A
physics = N
juggle  = 1
anim = 1200
Velset = 0, -12
ctrl = 0

[State 2000, 2]
type = velset
trigger1 = animelem = 3
x = 10
y = 0

[State 2000, 2]
type = playerpush
trigger1 = animelemtime(4) > 0 && p2dist x > 0
value = 0

[State 2000, 4]
type = selfstate
trigger1 = animtime = 0 || movehit = 6
value = 1201

[State 2000, 0.5]
type = Playsnd
trigger1 = anim = 1200 && animelem = 3
value = 4,15
channel = 3

[State 2000, 0.5]
type = Playsnd
trigger1 = time = 1
value = 4,9
channel = 0

[State 1050, 4]
type = HitDef
trigger1 = !movecontact
attr = A, SA
damage    = 240,40
p2facing = 1
animtype  = Light
air.animtype  = Back
hitflag = AF
guardflag = A
priority = 7,hit
pausetime = 6, 2
sparkno = -1
guard.sparkno = -1
sparkxy = 18,-60
hitsound   = 5,0
guardsound = 5,14
ground.type = High
ground.slidetime = 20
ground.hittime  = 20
ground.velocity = -5,-5
air.velocity = -5,-5
yaccel = 0.5
guard.slidetime = 10              ;Values for guarded attack (def: ground.slidetime)
guard.ctrltime = 5               ;Time to regain control after guard (def: guard.slidetime)
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
hitonce = 1

[State 2000, 2]
type = changeanim
trigger1 = movehit
value = 610
elem = 3
ignorehitpause = 1

[State 1040, 0.erf7]
type = envshake
trigger1 = movecontact
ampl = 3
freq = 60
time = 16
ignorehitpause = 1
persistent = 0

[State 1040, 0.erf7]
type = VelSet
trigger1 = movehit
X = 0

[Statedef 1201]; square wave cancel
type    = A
movetype= I
physics = N
juggle  = 1
Velset = 0, 2
ctrl = 0
facep2 = 1

[State 2000, 2]
type = changeanim
trigger1 = 1
value = 1200


[State 2000, 2]
type = veladd
trigger1 = time > 0
y = 0.5

[State 2000, 4]
type = selfstate
trigger1 = pos y > var(57)
value = 52
anim = 47

;========================================
; bicycle kick
;------------------------

[StateDef 1300]
type    = A
movetype= A
physics = N
juggle  = 4
ctrl = 0
anim = 1300
velset = 0,0

[State 107, explod]
type = Explod
trigger1 = time = 1 && numexplod(7082) = 0
anim = 888
id = 7082
removetime = 60
removeongethit = 1

[State 1000, Bounf]
type = velset
trigger1 = animelem = 4
x = 4
y = -2

[State 1000, Bounf]
type = veladd
trigger1 = animelemtime(4) > 0 && time < 20
y = -0.75

[State 1000, Bounf]
type = velset
trigger1 = time = 20
x = 4
y = -11

[State 1000, Bounf]
type = veladd
trigger1 = time > 20
y = 0.625

[State -2, 34]
type = Playsnd
trigger1 = time = 0 && enemy,gethitvar(yvel) > -10
value = 14,2
channel = 3

[State 1000, bber]
type = PlaySnd
trigger1 = Time = 3
value = 4, 20
;volumescale = 200
channel = 0

[State 1000, 10]
type = HitDef
trigger1 = !movecontact
attr = A, NA
animtype  = light
damage    = 220, 30
guardflag = HL
hitflag = HAF
pausetime = 0,2
sparkno = -1
guard.sparkno = -1
hitsound   = 5,101
guardsound = 5,14 
p2facing = 1
ground.type = High
ground.slidetime = 12
ground.hittime  = 12
ground.velocity = 0,-3
air.velocity = 0,-3
air.hittime = 12
yaccel = 0.625
fall = 0
fall.recover = 0
air.fall = 1
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
guard.dist = 90
p2stateno = 1310
hitonce = 1
priority = 8,miss

[State 1000, Bounf]
type = playerpush
trigger1 = time > 8 && time < 20
value = 0


[State 1000, Bounf]
type = statetypeset
trigger1 = p2dist x < 0
trigger2 = time > 20
movetype = I


[State 1000, Bounf]
type = selfstate
trigger1 = Movehit
value = 1301

[State 1000, Bounf]
type = selfstate
trigger1 = Moveguarded
value = 1302


[State 1000, BounceOff]
type = selfState
trigger1 = pos y >= var(57) && vel y > 0
value = 52
ctrl = 1
anim = 0


[StateDef 1301]; hit
type    = A
movetype= A
physics = N
ctrl = 0
velset = 3,-3

[State 1000, Bounf]
type = changeanim
trigger1 = time = 40
value = 1301

[State 1000, Bounf]
type = posadd
trigger1 = time = 40
y = 20

[State 1000, Bounf]
type = velset
trigger1 = anim = 1300 && time = 30
x = 1
y = 0.5

[State 1000, Bounf]
type = velset
trigger1 = anim = 1301 && animelem = 4
x = 0
y = 2


[State 1000, Bounf]
type = veladd
trigger1 = anim = 1301
y = 0.5

[State 1000, Bounf]
type = playerpush
trigger1 = anim = 1300
value = 0

[State 1000, Bounf]
type = selfstate
trigger1 = time < 30
trigger1 = numtarget = 0
value = 1302

[State 1000, Bounf]
type = targetbind
trigger1 = time = 1
trigger2 = time < 30
trigger2 = animelem = 6 || animelem = 9
pos = 16,0
time = 1

[State 1000, Bounf]
type = targetvelset
trigger1 = time < 30
trigger1 = animelem = 6 || animelem = 9
y = -3

[State 1000, Bounf]
type = playsnd
triggerall = time < 35
trigger1 = animelem = 6
trigger2 = animelem = 9
value = f5,104
volumescale = 200

[State 0, Explod]
type = Envshake
trigger1 = time = 0
freq = 60
ampl = 4
time = 40

[State 1000, Bounf]
type = selfstate
trigger1 = pos y > var(57)
value = 52
anim = 47

[StateDef 1302]; guarded
type    = A
movetype= I
physics = N
ctrl = 0
velset = 0.515,-5

[State 1000, Bounf]
type = targetvelset
trigger1 = target,hitover = 0
x = -2

[State 1000, Bounf]
type = veladd
trigger1 = time > 0
y = 0.25

[State 0, Explod]
type = Envshake
trigger1 = time = 0
freq = 70
ampl = 3
time = 15

[State 1000, BounceOff]
type = selfState
trigger1 = pos y >= var(57) && vel y > 0
value = 52
anim = 47

[Statedef 1310]
type    = A
movetype= H
physics = N
ctrl = 0
velset = 0,0
anim = 21238
facep2 = 1

[State 820, 4351]
type = varadd
Trigger1 = time = 0
v = 20
value = floor(100*gethitvar(damage)/lifemax)

[State 820, 4351]
type = varadd
Trigger1 = time = 0
v = 21
value = 1

[State 240, 1.5]
type = Playsnd
triggerall = anim = 21238 && enemy,numexplod(321) > 0
trigger1 = time%6 = 0
value = 0,33+random%2
volumescale = 60

[State 240, 3]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0

[State 240, 3]
type = velset
trigger1 = time = 0
y = -3

[State 240, 3]
type = veladd
trigger1 = 1
y = ifelse(anim = 21238, 0.5, 0.625)

[State 240, 3]
type = changeanim
trigger1 = time > 30 && gethitvar(isbound) = 0
value = 5035
persistent = 0

[State 240, 3]
type = changeanim
trigger1 = anim = 5035 && animtime = 0
value = 5050

[State 240, 3]
type = velset
trigger1 = anim = 5035
x = -4
y = -6
persistent = 0

[State 240, 3]
type = selfState
trigger1 = pos y > var(57) && vel y > 0
value = 5110

;==============================================================

[StateDef 1999]
type    = U
movetype= H
physics = N
ctrl = 0

[State 1000, 7]
type = removeexplod
trigger1 = time = 0
ID = 1010

[State 1000, BounceOff]
type = selfState
trigger1 = prevstateno != 1999
value = 1999


[State 1000, BounceOff]
type = selfState
trigger1 = anim = 1002
value = 1003

[State 1000, BounceOff]
type = destroyself
trigger1 = ishelper && root,stateno >= 0

[State 1000, BounceOff]
type = selfState
trigger1 = time = 30 || animtime = 0
value = 0
ctrl = 1

;-----

[Statedef 2111];fake jump
type    = S
physics = S
anim = 0
ctrl = 0
sprpriority = 1

[State 40, jumpup]
type = PlaySnd
trigger1 = time = 2 && numexplod(7082) = 0
value = 3, 9
channel = 3

[State 40, 4]
type = VelSet
trigger1 = Time = 2
x = const(velocity.jump.fwd.x)
y = const(velocity.jump.y)

[State 40, 6]
type = ChangeState
trigger1 = Time = 2
value = 50
ctrl = 1

[StateDef 2112]; fake walk
type    = S
movetype= I
physics = N
ctrl = 0
anim = 20
velset = 3,0

[State -1]
type = selfState
value = 1200
trigger1 = var(50) = 1 && p2life > 2
triggerall = roundstate = 2
triggerall = time = 3 && random%12 < AILevel

[State -1]
type = selfState
value = 1100
trigger1 = var(50) = 1 && p2life > 2
triggerall = roundstate = 2
triggerall = time > 8 && time < 16 && random%12 < AILevel

[State -1]
type = selfState
value = 210
trigger1 = var(50) = 1 && p2life > 2
triggerall = roundstate = 2
triggerall = time > 16 && random%8 < AILevel

[State -1]
type = selfState
value = 20
trigger1 = var(50) != 1
trigger2 = roundstate != 2
trigger3 = time = 30
trigger4 = time > 7
trigger4 = p2statetype != A || p2movetype != H
ctrl = 1