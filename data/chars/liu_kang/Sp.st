[Statedef 1000]   ;Fireball
type    = S
movetype= I
physics = S
juggle  = 2
velset = 0,0
anim = 1000
ctrl = 0
sprpriority = 1

[State 1200, open]
type = statetypeset
trigger1 = AnimElem = 3 
movetype = A

[State -2, 34]
type = Playsnd
trigger1 = time = 1
value = 14,0
channel = 3
;volumescale = 90

[State a1200, 2at]
type = Explod
trigger1 = animelem = 3
anim = 1001
ID = 1001
scale = const(size.xscale),const(size.yscale)
sprpriority  = 2
bindtime = -1
ownpal = 1
removeongethit = 1

[State 0, Helper]
type = Helper
trigger1 = animelem = 3
helpertype = normal
stateno = 1001
ID = 1001
;pos = 9*const(size.xscale),-107*const(size.yscale)
ownpal = 1
size.xscale = 0.8
size.yscale = 0.8

[State 1200, open]
type = changeanim
trigger1 = p2bodydist x < 60 && animelemtime(3) = 18 && helper(1001),stateno = 1003
value = anim
elem = 4
persistent = 0

[State 1000, 7]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

[Statedef 1001]   ;high fireball itself
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 1002
ctrl = 0
sprpriority = 2

[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact
attr = S, NP
damage    = 220*ifelse(root,numexplod(1444) > 0,0.5,1), 30
animtype = back
air.animtype = Back
projremove = 1
hitflag = HAF
guardflag = HL
pausetime = 0,2
sparkno = -1
guard.sparkno = -1
hitsound   = S20,1
guardsound = S20,2
ground.type = High
ground.slidetime = 20
ground.hittime  = 15
ground.velocity = -4,0
air.velocity = -3.5,-6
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

[State 1000, 7]
type = playsnd
trigger1 = Time = 0
value = 20,0
volumescale = 200

[State 0, BindToRoot]
type = BindToRoot
trigger1 = animelemtime(3) < 0
time = 1
facing = 1
pos = 9*root,const(size.xscale),-109*root,const(size.yscale)

[State 1000, 7]
type = varset
trigger1 = movehit
v = 11
value = 1
ignorehitpause = 1

[State 1000, 7]
type = selfState
trigger1 = movecontact
value = 1003
ignorehitpause = 1

[State 1000, 7]
type = posadd
trigger1 = animelem = 3
x = 120*const(size.xscale)

[State 1000, 7]
type = ChangeState
trigger1 = Animelem = 3
value = 1002

[State 1000, 7]
type = destroyself
trigger1 = root,stateno != 1000

[Statedef 1002]   ;fireball flies
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
ctrl = 0
sprpriority = 2


[State 1000, 7]
type = posadd
trigger1 = anim = 1002 && animelem = 4
x = 57*const(size.xscale)

[State 1000, 7]
type = posadd
trigger1 = anim = 1006 && animelem = 3
x = 100*const(size.xscale)

[State 1000, 7]
type = velset
trigger1 = anim = 1002 && animelemtime(5) >= 0
trigger2 = anim = 1006 && animelemtime(3) >= 0
x = 8



[State 0, Explod]
type = Explod
trigger1 = anim = 1002 && animelem = 5
trigger2 = anim = 1006 && animelem = 3
anim = 1003
pos = 2*const(size.xscale),0
scale = 0.8*const(size.xscale),const(size.yscale)
ID = 1010
bindtime = -1
removetime = -1
ownpal = 1


[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact && anim = 1002
attr = S, NP
damage    = 220*ifelse(root,numexplod(1444) > 0,0.5,1), 30
animtype = back
air.animtype = Back
projremove = 1
hitflag = MAFD
guardflag = HL
pausetime = 0,2
sparkno = -1
guard.sparkno = -1
hitsound   = S20,1
guardsound = S20,2
ground.type = High
ground.slidetime = 20
ground.hittime  = 15
ground.velocity = -4,0
air.velocity = -3.5,-6
yaccel = 0.5
guard.dist = 120
air.fall = 1
fall.recover = 0
air.juggle = 3
kill       = (root,Var(9) = 0)
fall.kill  = (root,Var(9) = 0)
guard.kill = (root,Var(9) = 0)
p2stateno = 21238
hitonce = 1

[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact && anim = 1006
attr = S, HP
damage    = 220, 30
affectteam = F
animtype = back
air.animtype = Back
projremove = 1
hitflag = MAFD
guardflag = HL
pausetime = 0,2
sparkno = -1
guard.sparkno = -1
hitsound   = S20,1
guardsound = S20,2
ground.type = High
ground.slidetime = 20
ground.hittime  = 15
ground.velocity = -4,0
air.velocity = -3.5,-6
yaccel = 0.5
guard.dist = 120
air.fall = 1
fall.recover = 0
air.juggle = 3
kill       = (enemy,Var(9) = 0)
fall.kill  = (enemy,Var(9) = 0)
guard.kill = (enemy,Var(9) = 0)
p2stateno = 21238
hitonce = 1

[State 1000, 7]
type = varset
trigger1 = movehit
v = 11
value = 1
ignorehitpause = 1

[State 1000, 7]
type = selfState
trigger1 = movecontact
value = 1003
ignorehitpause = 1


[State 1000, 7]
type = removeexplod
trigger1 = frontedgedist < -90
ID = 1010

[State 1000, 7]
type = destroyself
trigger1 = frontedgedist < -100

[Statedef 1003]   ;fireball hits
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 888
ctrl = 0
sprpriority = 2

[State 1000, 7]
type = removeexplod
trigger1 = time = 0
ID = 1010

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1004
pos = 0,0
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 12
sprpriority = 4
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = var(11) = 1
anim = 1005
pos = 8,0
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
vel = 0.1*(random%7-random%7),-5
accel = 0,0.02
bindtime = 3
scale = 0.6*const(size.xscale),0.8*const(size.yscale)
random = 6,12
sprpriority = 2-4*(random%2)
ownpal = 1

[State 0, Explod]
type = posset
trigger1 = target,movetype = H
x = target,pos x

[State -2, 34]
type = Posadd
trigger1 = time = 1 && numtarget = 0
x = 30

[State 0, Explod]
type = targetvelset
trigger1 = time < 12
trigger1 = target,stateno = [150,159]
x = -2

[State 0, Explod]
type = Envshake
trigger1 = time = 0
freq = 90
ampl = 4
time = 12

[State 1000, 7]
type = destroyself
trigger1 = time = 26


[Statedef 1004]   ;fireball flies back
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 1006
ctrl = 0
sprpriority = 2

[State 1000, 7]
type = turn
trigger1 = time = 3

[State 0, Explod]
type = Explod
trigger1 = time = 2
anim = 1007
pos = 0,0
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 4
ownpal = 1

[State 1000, 7]
type = selfState
trigger1 = time = 8
value = 1002

;-----------------------------------


;=========================
[Statedef 1010]   ;low Fireball
type    = S
movetype= I
physics = S
juggle  = 2
velset = 0,0
anim = 1010
ctrl = 0
sprpriority = 1

[State 1200, open]
type = statetypeset
trigger1 = AnimElem = 2
value = C 
movetype = A

[State -2, 34]
type = Playsnd
trigger1 = time = 1
value = 14,0
channel = 3

[State a1200, 2at]
type = Explod
trigger1 = animelem = 3
anim = 1011
scale = const(size.xscale),const(size.yscale)
sprpriority  = 2
bindtime = -1
ownpal = 1
removeongethit = 1

[State 0, Helper]
type = Helper
trigger1 = animelem = 3
helpertype = normal
stateno = 1011
ID = 1001
ownpal = 1
size.xscale = 0.8
size.yscale = 0.8

[State 1200, open]
type = changeanim
trigger1 = p2bodydist x < 60 && animelemtime(3) = 18 && helper(1001),stateno = 1003
value = anim
elem = 4
persistent = 0

[State 1000, 7]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

[Statedef 1011]   ;low fireball itself
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 1002
ctrl = 0
sprpriority = 2

[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact
attr = S, NP
damage    = 220*ifelse(root,numexplod(1444) > 0,0.5,1), 30
animtype = back
air.animtype = Back
hitflag = MAFD
guardflag = HL
pausetime = 0,2
sparkno = -1
guard.sparkno = -1
hitsound   = S20,1
guardsound = S20,2
ground.type = High
ground.slidetime = 20
ground.hittime  = 15
ground.velocity = -4,0
air.velocity = -3.5,-6
yaccel = 0.5
guard.dist = 125
air.fall = 1
fall.recover = 0
kill       = (root,Var(9) = 0)
fall.kill  = (root,Var(9) = 0)
guard.kill = (root,Var(9) = 0)
p2stateno = 21238
hitonce = 1

[State 1000, 7]
type = playsnd
trigger1 = Time = 0
value = 20,0
volumescale = 200

[State 0, BindToRoot]
type = BindToRoot
trigger1 = animelemtime(3) < 0
time = 1
facing = 1
pos = 48*root,const(size.xscale),-60*root,const(size.yscale)

[State 1000, 7]
type = varset
trigger1 = movehit
v = 11
value = 1
ignorehitpause = 1

[State 1000, 7]
type = selfState
trigger1 = movecontact
value = 1003
ignorehitpause = 1

[State 1000, 7]
type = posadd
trigger1 = animelem = 3
x = 120*const(size.xscale)

[State 1000, 7]
type = ChangeState
trigger1 = Animelem = 3
value = 1002

[State 1000, 7]
type = destroyself
trigger1 = root,stateno != 1010

[Statedef 1020]   ;air Fireball
type    = A
movetype= I
physics = N
juggle  = 2
velset = 0,0
anim = 1020
ctrl = 0
sprpriority = 2

[State 1200, open]
type = statetypeset
trigger1 = AnimElem = 3 
movetype = A

[State 1200, open]
type = veladd
trigger1 = AnimElemtime(6) > 0
trigger2 = animelemtime(4) > 6 && helper(1001),stateno = 1003
trigger3 = anim = 41
y = 0.5

[State a1200, 2at]
type = Explod
trigger1 = animelem = 4
anim = 1021
pos = 0,-10
scale = const(size.xscale),const(size.yscale)
sprpriority  = 3
bindtime = -1
ownpal = 1
removeongethit = 1

[State 0, Helper]
type = Helper
trigger1 = animelem = 4
helpertype = normal
stateno = 1021
ID = 1001
ownpal = 1
size.xscale = 0.6
size.yscale = 0.6

[State 1000, 7]
type = changeanim
trigger1 = animelemno(0) = 7 && vel y > 0 && pos y > var(57)-9
value = 41

[State 1000, 7]
type = selfState
trigger1 = pos y >= var(57)
value = 52


[Statedef 1021]   ;air fireball itself
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 1002
ctrl = 0
sprpriority = 1

[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact
attr = S, NP
damage    = 220*ifelse(root,numexplod(1444) > 0,0.5,1), 30
animtype = back
air.animtype = Back
projremove = 1
hitflag = HAF
guardflag = HL
pausetime = 0,2
sparkno = -1
guard.sparkno = -1
hitsound   = S20,1
guardsound = S20,2
ground.type = High
ground.slidetime = 20
ground.hittime  = 15
ground.velocity = -4,0
air.velocity = -3.5,-6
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

[State 1000, 7]
type = playsnd
trigger1 = Time = 0
value = 20,0
volumescale = 200

[State 0, BindToRoot]
type = BindToRoot
trigger1 = animelemtime(3) < 0
time = 1
facing = 1
pos = 68*root,const(size.xscale),-120*root,const(size.yscale)

[State 1000, 7]
type = varset
trigger1 = movehit
v = 11
value = 1
ignorehitpause = 1

[State 1000, 7]
type = selfState
trigger1 = movecontact
value = 1003
ignorehitpause = 1

[State 1000, 7]
type = posadd
trigger1 = animelem = 3
x = 120*const(size.xscale)

[State 1000, 7]
type = ChangeState
trigger1 = Animelem = 3
value = 1002

[State 1000, 7]
type = destroyself
trigger1 = root,stateno != 1020


;========================================
; Flying kick
;------------------------

[StateDef 1100]
type    = A
movetype= A
physics = N
juggle  = 4
ctrl = 0
anim = 1100

[State 107, explod]
type = Explod
trigger1 = time = 1 && numexplod(7082) = 0
anim = 888
id = 7082
removetime = 60
removeongethit = 1

[State 1000, Bounf]
type = veladd
trigger1 = time = 0
x = 10
y = -32/ifelse(p2dist x < 90, 8, (p2dist x/10) - 1)

[State 1000, Bounf]
type = veladd
trigger1 = animelemtime(2) > 6 && p2dist x <= 60
trigger2 = animelemtime(3) > 0
y = 0.625

[State -2, 34]
type = Playsnd
trigger1 = time = 2
value = 14,1
channel = 3

[State 1000, bber]
type = PlaySnd
trigger1 = Time = 0
value = 20, 3
volumescale = 200
channel = 0

[State 1000, 10]
type = HitDef
trigger1 = !movecontact
;trigger1 = p2statetype != C || p2stateno = [120,159]
attr = S, SA
animtype  = back
damage    = 260, 40
guardflag = HL
hitflag = HAF
pausetime = 2,2
sparkno = -1
guard.sparkno = -1
hitsound   = 5,0
guardsound = 5,14 
ground.type = High
ground.slidetime = 12
ground.hittime  = 12
ground.velocity = -6,-3
air.velocity = -6,-3
air.hittime = 12
yaccel = 0.25
fall = 1
fall.recover = (enemy,authorname = "boss")
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
guard.dist = 160
hitonce = 1

[State 1000, Bounf]
type = playerpush
trigger1 = animelemtime(4) < 0
value = 0

[State 1000, Bounf]
type = selfstate
trigger1 = Movecontact
value = 1101

[State 1000, BounceOff]
type = playsnd
trigger1 = pos y >= var(57) && vel y > 0
value = f20,0

[State 1000, BounceOff]
type = selfState
trigger1 = pos y >= var(57) && vel y > 0
value = 52
anim = 0


[StateDef 1101]; hit
type    = A
movetype= I
physics = N
ctrl = 0
anim = 1101
velset = 0,0

[State 1000, Bounf]
type = posadd
trigger1 = time = 0
x = 10

[State 0, Explod]
type = Envshake
trigger1 = time = 0
freq = 90
ampl = 2
time = 16

[State 1000, BounceOff]
type = playsnd
trigger1 = animtime = 0
value = f20,0

[State 1000, BounceOff]
type = selfState
trigger1 = animtime = 0
value = 52
anim = 0


;========================================
; bicycle kick
;------------------------

[StateDef 1200]
type    = A
movetype= A
physics = N
juggle  = 4
ctrl = 0
velset = 8,-3.5
anim = 1200

[State -2, 34]
type = Posadd
trigger1 = time = 0
y = -10

[State 0, ex]
type = Explod
trigger1 = time = 0
ID = 1400
anim = 888
removetime = 150
ignorehitpause = 1

[State 107, explod]
type = Explod
trigger1 = time = 0 && numexplod(7082) = 0
anim = 888
id = 7082
removetime = 60
removeongethit = 1

[State 620, 145]
type = varset
trigger1 = 1
v = 47
value = 0
ignorehitpause = 1

[State 8000, Power bloker]
type = Explod
trigger1 = time = 0
anim = 888
pos = 0,0
postype = p1
ID = 7080
sprpriority  = 1
removetime = 120
ignorehitpause = 1

[State -2, 34]
type = Playsnd
trigger1 = time = 0
value = 14,2
channel = 3

[State 1000, Bounf]
type = veladd
trigger1 = 1
y = 0.1875

[State 1000, bber]
type = PlaySnd
trigger1 = Time = 0
value = 20, 4
channel = 0

[State 1000, 10]
type = HitDef
trigger1 = !movecontact
attr = S, NA
animtype  = light
damage    = 200, 20
guardflag = HL
hitflag = MAF
pausetime = 2,2
sparkno = -1
guard.sparkno = -1
hitsound   = 5,103
guardsound = 5,14 
ground.type = High
ground.slidetime = 12
ground.hittime  = 12
ground.velocity = -5,0
air.velocity = -5,0
air.hittime = 12
yaccel = 0.5
fall = 0
fall.recover = 0
air.fall = 1
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
guard.dist = 80
;p2stateno = 1210+2*(p2statetype = A)
p2facing = 1
hitonce = 1
priority = 2,miss

[State 1000, Bounf]
type = playerpush
trigger1 = anim = 1200
value = 0

[State 1000, Bounf]
type = selfstate
trigger1 = Movehit
value = 1201

[State 1000, Bounf]
type = selfstate
trigger1 = Moveguarded
value = 1202

[State 1000, BounceOff]
type = selfState
trigger1 = pos y > var(57) && vel y > 0
value = 52
anim = 0


[StateDef 1201]; hit
type    = A
movetype= A
physics = N
ctrl = 0
velset = 5,0
facep2 = 1

[State 1000, Bounf]
type = targetstate
trigger1 = time = 0
value = 1210+2*(p2statetype = A)

[State 620, 145]
type = varset
trigger1 = pos y > var(57) && vel y > 0
v = 47
value = 0
ignorehitpause = 1

[State 1000, Bounf]
type = playerpush
trigger1 = time < 60 && enemy,backedgebodydist >= 40
value = 0

[State 1000, Bounf]
type = changeanim
trigger1 = time = 0
value = 1201
elem = animelemno(0)

[State 1000, Bounf]
type = velset
trigger1 = time = 60
trigger2 = frontedgedist < 30
x = 0

[State 1000, Bounf]
type = veladd
trigger1 = time > 60
y = 0.25

[State 1000, Bounf]
type = posset
trigger1 = time = 0 && target,stateno = [1210,1211]
y = var(57) - 12

[State 1000, Bounf]
type = targetbind
trigger1 = time < 60 && target,stateno = [1210,1211]
pos = 48,12
time = 1

[State 1000, Bounf]
type = targetbind
trigger1 = time < 60 && target,stateno = 1212
pos = p2dist x,p2dist y
time = 1

[State 1000, Bounf]
type = selfstate
trigger1 = time < 60 && !numtarget
value = 1202

[State 1000, Bounf]
type = playsnd
trigger1 = animelemtime(3) = 3 && time <= 60
value = s20,5
volumescale = 200

[State 1000, Bounf]
type = playsnd
trigger1 = animtime = 0 && time <= 60
value = s20,6
volumescale = 200

[State 0, Explod]
type = Envshake
trigger1 = time = 0
freq = 60
ampl = 4
time = 60

[State 1000, BounceOff]
type = selfState
trigger1 = pos y > var(57) && vel y > 0
value = 52
anim = 0

[StateDef 1202]; guarded
type    = A
movetype= I
physics = N
ctrl = 0
velset = -1,-5
facep2 = 1

[State 1000, Bounf]
type = veladd
trigger1 = time > 0
y = 0.25

[State 1000, BounceOff]
type = playsnd
trigger1 = pos y > var(57) && vel y > 0
value = f20,0

[State 1000, BounceOff]
type = selfState
trigger1 = pos y > var(57) && vel y > 0
value = 52
anim = 0

[Statedef 1210]; hit ground
type    = U
movetype= H
physics = N
ctrl = 0
velset = 0,0
anim = 21238

[State 820, 4351]
type = null;varadd
Trigger1 = time = 0
v = 21
value = 1

[State 240, 3]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0

[State 240, 3]
type = velset
trigger1 = time > 0
x = -5

[State 240, 3]
type = posset
trigger1 = statetype = S || statetype = C
y = var(57)

[State 240, 1.5]
type = Playsnd
triggerall = enemy,numexplod(321) > 0
trigger1 = time%10 = 0
value = 0,33+random%2
volumescale = 60

[State 240, 3]
type = changeState
trigger1 = Time > 10 && gethitvar(isbound) = 0
value = 1211

[Statedef 1211]
type    = U
movetype= H
physics = N
velset = -3,0
ctrl = 0

[State 240, 3]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0

[State 240, 3]
type = selfState
trigger1 = pos y < var(57)
value = 5050

[State 240, 3]
type = selfState
trigger1 = time = 10 && alive = 0
value = 21299

[State 240, 3]
type = selfState
trigger1 = time > 21
value = 0
ctrl = 1

[Statedef 1212]
type    = A
movetype= H
physics = N
ctrl = 0
velset = 0,0
anim = 21238

[State 820, 4351]
type = null;varadd
Trigger1 = time = 0
v = 21
value = 1

[State 820, 4351]
type = varset
Trigger1 = time = 0
v = 11
value = 0

[State 240, 1.5]
type = Playsnd
triggerall = anim = 21238 && enemy,numexplod(321) > 0
trigger1 = time%10 = 0
value = 0,33+random%2
volumescale = 60

[State 240, 3]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0


[State 240, 3]
type = velset
trigger1 = time > 0
x = -5

[State 240, 3]
type = null;posset
trigger1 = time = 0 && pos y -var(57) > -32
y = var(57) - 32

[State 240, 3]
type = null;posset
trigger1 = time = 0 && pos y -var(57) < -44
y = var(57) - 44


[State 240, 3]
type = velset
trigger1 = anim != 21238
x = 0

[State 240, 3]
type = varadd
trigger1 = time > 10 && gethitvar(isbound) = 0
v = 11
value = 1

[State 240, 3]
type = changeanim
trigger1 = time > 10 && var(11) >= 12
value = 5035
persistent = 0

[State 240, 3]
type = changeanim
trigger1 = anim = 5035 && animtime = 0
value = 5050

[State 240, 3]
type = veladd
trigger1 = anim != 21238
y = 0.5

[State 1000, BounceOff]
type = selfState
trigger1 = pos y >= var(57) && vel y > 0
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
value = 1004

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