;=====================================

[Statedef 1000]   ;Knife toss
type    = S
movetype= I
physics = S
juggle  = 2
velset = 0,0
anim = 1000
ctrl = 0
sprpriority = 0

[State 0, Explod]
type = playsnd
trigger1 = animelem = 2
value = 20,1
channel = 0

[State 0, Explod]
type = Explod
trigger1 = animelem = 2
anim = 1001
bindtime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 1
ownpal = 1
removeongethit = 1

[State 0, Helper]
type = statetypeset
trigger1 = animelem = 5
movetype = A

[State 0, Helper]
type = Helper
trigger1 = animelem = 7
helpertype = normal
stateno = 1001
ID = 1001
pos = 72*const(size.xscale),-100*const(size.yscale)
ownpal = 1

[State 1000, 7]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

[Statedef 1001]   ;knife itself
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
trigger1 = time > 2
x = 8

[State 1000, 7]
type = playsnd
trigger1 = Time%6 = 0
value = 20,4
volumescale = 60 

[State 0, Explod]
type = Explod
trigger1 = animelem = 2
anim = 1003
ID = 1001
bindtime = -1
removetime = -1
sprpriority = 3
ownpal = 1

[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact
trigger1 = p2statetype != C || p2stateno = [120,159]
attr = S, NP
damage    = 190, 30
animtype = Light
air.animtype = Back
projremove = 1
guardflag = HL
pausetime = 0,0
sparkno = -1
guard.sparkno = -1
hitsound   = 5,106
guardsound = 5,14
ground.type = High
ground.slidetime = 20
ground.hittime  = 15
ground.velocity = -15,0
air.velocity = -4,-5
yaccel = 0.5
guard.dist = 80
air.fall = 1
fall.recover = 0
air.juggle = 3
kill       = (root,Var(9) = 0)
fall.kill  = (root,Var(9) = 0)
guard.kill = (root,Var(9) = 0)
ground.cornerpush.veloff = 0
p2stateno = 21238
p2facing = 1
hitonce = 1

[State 1000, 7]
type = changeState
trigger1 = movehit
value = 1002
ignorehitpause = 1

[State 1000, 7]
type = changeState
trigger1 = moveguarded
value = 1003
ignorehitpause = 1

[State 0, Explod]
type = removeExplod
trigger1 = frontedgedist < -100
trigger2 = time < 4 && root,stateno != 1000
ID = 1001

[State 1000, 7]
type = destroyself
trigger1 = frontedgedist < -120
trigger2 = time < 4 && root,stateno != 1000

[Statedef 1002]   ;knife hits
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 888
ctrl = 0
sprpriority = 3

[State 0, Explod]
type = removeExplod
trigger1 = time = 0
ID = 1001

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1007
pos = 6,-4
bindtime = -1
removetime = 24-12*(target,statetype = A)
sprpriority = -2
shadow = -1,-1,-1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1008
pos = 0,10
bindtime = -1
removetime = 24-12*(target,statetype = A)
sprpriority = -2
shadow = -1,-1,-1

[State 1000, 7]
type = playsnd
trigger1 = Time = 0
value = 20,2
volumescale = 200

[State sound]
type = Posset
trigger1 = 1
x = target,pos x
y = target,pos y -100

[State 1000, 7]
type = helper
trigger1 = time = 0 && target,ID != root,ID
trigger1 = target,stateno = [21238,21240]
stateno = 7150
pos = 16,0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1010
bindtime = 8
sprpriority = 3
ownpal = 1

[State 1000, 7]
type = targetvelset
trigger1 = target,stateno = 21239
x = -4

[State 1000, 7]
type = destroyself
trigger1 = time = 20


[Statedef 1003]   ;knife guarded
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
ctrl = 0
sprpriority = 2
anim = 888

[State 201, 347]
type = EnvShake
trigger1 = time = 0
time = 15
freq = 60
ampl = 3 
ignorehitpause = 1
persistent = 0

[State 0, Explod]
type = removeExplod
trigger1 = time = 0
ID = 1001

[State 1000, 7]
type = playsnd
trigger1 = Time = 0
value = 20,3
volumescale = 120 

[State 1000, 7]
type = playsnd
trigger1 = Time%6 = 0
value = 20,5
volumescale = 60 

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1010
bindtime = 8
sprpriority = 3
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1005
bindtime = 2
pos = 0,0
vel = -1,-8
accel = 0,0.325
removetime = 60
sprpriority = 2

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1006
bindtime = 2
pos = 0,0
vel = -1,-7
accel = 0,0.3725
removetime = 50
sprpriority = 1

[State 1000, 7]
type = targetvelset
trigger1 = time < 12
x = -2

[State 1000, 7]
type = destroyself
trigger1 = time = 24

;--

[Statedef 1004]   ;knife flies back
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
ctrl = 0
sprpriority = 2

[State 1000, 7]
type = playsnd
trigger1 = Time%6 = 0
value = 20,5
volumescale = 60 

[State 1000, 7]
type = turn
trigger1 = time = 0

[State 1000, 7]
type = posadd
trigger1 = time = 0
x = 10

[State 1000, 7]
type = removeexplod
trigger1 = frontedgedist < -100
trigger2 = time = 0
ID = 1001


[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1003
ID = 1001
bindtime = -1
removetime = -1
sprpriority = 3
ownpal = 1

[State 1000, 7]
type = velset
trigger1 = time > 0
x = 8

[State 1200, BoltFat]
type = hitdef
trigger1 = !movecontact && time > 3
attr = S, HP
affectteam = F
damage    = 190, 30
animtype = Light
air.animtype = Back
projremove = 1
guardflag = HL
pausetime = 0,0
sparkno = -1
guard.sparkno = -1
hitsound   = 5,106
guardsound = 5,14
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
p2stateno = 1005
p2facing = 1
hitonce = 1

[State 1000, 7]
type = changeState
trigger1 = movehit
value = 1002
ignorehitpause = 1

[State 1000, 7]
type = changeState
trigger1 = moveguarded
value = 1003
ignorehitpause = 1

[State 1000, 7]
type = destroyself
trigger1 = frontedgedist < -120

[Statedef 1005];
type    = U
movetype= H
physics = N

[State 1000, 7]
type = explod
trigger1 = time = 0
anim = 888
ID = 17405
removetime = 1

[State 1000, 7]
type = changeState
trigger1 = time = 0
value = 21238
;===============================================
;Grab
;------------
[Statedef 1100]
type    = S
movetype= I
physics = S
juggle  = 5
ctrl = 0
velset = 0,0
anim = 1200
sprpriority = 2

[State 0, Helper]
type = statetypeset
trigger1 = animelem = 3&&(p2stateno != [120,159])
trigger1 = ifelse(p2statetype = A, (prevstateno != [200,221]), 1)
trigger2 = animelem = 4
movetype = A

[State 800, 1]
type = HitDef
Trigger1 = !movecontact
damage = (p2stateno = 9010)
pausetime = 0,0
attr = S, NT          ;Attributes: Standing, Normal Throw
hitflag = HA          ;Affect only ground people who are not being hit
guardflag = H
priority = 1, Miss    ;Throw has low priority, must be miss or dodge type.
hitsound = 5,141
guardsound = 5,140
sparkno = -1          ;No spark
guard.sparkno = -1
sprpriority = 2      ;Draw in front of p2
p2facing = 1       ;Force p2 to face KFM
;p1stateno = 1101       ;On success, KFM changes to state 810
;p2stateno = 1102       ;If hit, p2 changes to state 820 in KFM's cns
ground.hittime = 4
ground.slidetime = 4
fall = 1
fall.recover = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
hitonce = 1

[State 430, 4]
type = selfState
trigger1 = movehit
value = 1101

[State 0, Helper]
type = statetypeset
trigger1 = p2dist x < 0
trigger2 = moveguarded
movetype = I


[State 430, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1


;-------------

[Statedef 1101]
type    = S
movetype= A
physics = S
anim = 1201
sprpriority = 2

[State 430, 4]
type = targetState
trigger1 = time = 0
value = 1102

[State var]
type = playsnd
trigger1 = time = 0
value = 23,1
channel = 3

;-----
[State 810, Bind 0]
type = TargetBind
trigger1 = anim = 1201 && animelemno(0) = 1
pos = 49, -9
time = 1

[State 810, Bind 0]
type = TargetBind
trigger1 = anim = 1201 && animelemno(0) = 2
pos = 27, -33
time = 1

[State 810, Bind 0]
type = TargetBind
trigger1 = anim = 1201 && animelemno(0) = 3
pos = -2, -28
time = 1

[State 810, Bind 0]
type = TargetBind
trigger1 = anim = 1201 && animelemno(0) = 4
pos = 1, -29
time = 1

[State 810, Bind 0]
type = TargetBind
trigger1 = anim = 1201
trigger1 = animelemno(0) = 5 || animelemno(0) = 7
pos = 22, -44
time = 1

[State 810, Bind 0]
type = TargetBind
trigger1 = anim = 1201 && animelemno(0) = 6
pos = 33, -46
time = 1

[State 810, Bind x]
type = TargetBind
trigger1 = anim = 1202
pos = 44, -49
time = 1
persistent = 0
;--------------------


[State 5110, 4]
type = targetlifeadd
trigger1 = time > 22 && anim = 1201 && animelem = 5
value = -80
kill = (var(9) = 0)



[State 810, State End]
type = playerpush
trigger1 = 1
value = 0

[State 810, State End]
type = Changeanim
trigger1 = time > 60 && animelem = 7
triggerall = anim = 1201 && time > 0
trigger2 = target,stateno != 1102
value = 1202

[State 810, State End]
type = Targetdrop
trigger1 = anim = 1202
persistent = 0

[State 810, State End]
type = ChangeState
trigger1 = anim = 1202 && Animtime = 0
value = 0
ctrl = 1

;-------------

[Statedef 1102]
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 0
anim = 5015

[State 820, 4351]
type = varadd
Trigger1 = time = 0
v = 21
value = 1

[State 820, invoff]
type = varset
Trigger1 = time = 0
v = 17
value = 0

[State 810, End]
type = playsnd
trigger1 = time = 3
value = 3,0 + 2*(random%2)
channel = 3

[State 810, End]
type = playsnd
trigger1 = time = 4
value = 3,12
channel = 3

[State 810, End]
type = Changeanim
trigger1 = 1
value = 21238
elem = 2


[State 821, 4]
type = changeState
trigger1 = time > 0 && gethitvar(isbound) = 0
value = 1103

[Statedef 1103]
type    = A
movetype= H
physics = N
velset = -4,-4
sprpriority = 0
anim = 5035

[State 810, End]
type = posadd
trigger1 = time = 0
x = -14
y = -5

[State 810, End]
type = screenbound
trigger1 = 1
value = 1
movecamera = 1,0

[State 810, End]
type = Changeanim
trigger1 = animtime = 0
value = 5050

[State 821, 4]
type = veladd
trigger1 = 1
y = 0.5

[State 821, 4]
type = explod
trigger1 = time = 16
anim = 888
ID = 1188
removetime = -1
persistent = 0

[State 821, 4]
type = SelfState
trigger1 = vel y > 0 && pos y >= var(57)
value = 5110

;---------------------------------------;
;knife uppercut

[StateDef 1200]
type    = S
movetype= I
physics = S
juggle  = 4
velset = 0,0
ctrl = 0
anim = 1100

[State 1200, ZappySound]
type = PlaySnd
trigger1 = AnimElem = 1
value = 21, 1
volumescale = 90


[State 1200, ZappySound]
type = PlaySnd
trigger1 = AnimElem = 3
value = 21, 0
channel = 0

[State 1200, ZappySound]
type = Posadd
;trigger1 = !moveguarded
trigger1 = AnimElemno(0) = [2,8]
x = 3

[State 1200, ZappySound]
type = statetypeset
trigger1 = p2statetype != S && animelem = 5
trigger2 = animelem = 6
movetype = A

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1101
bindtime = -1
removetime = -2
scale = const(size.xscale), const(size.yscale)
sprpriority = 2
ownpal = 1
removeongethit = 1

[State 13130, BoltFat]
type = HitDef
trigger1 = !movecontact
attr = S, NA
damage    = 260, 30
animtype  = Back
hitflag = MAF
guardflag = HL
pausetime = 0,2
sparkno = -1
sparkxy = -18,-100
guard.sparkno = -1
hitsound   = s21,2
p2facing = 1
guardsound = s21,3
ground.type = High
guard.ctrltime = 20
guard.slidetime = 20
ground.slidetime = 20
ground.hittime  = 20
ground.velocity = -2,0
air.velocity = -3.5,-6
yaccel = 0.5
fall.recover = 1
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
p2stateno = 21238
priority = 1,miss
hitonce = 1

[State 2, Upperblood]
type = Helper
trigger1 = numhelper(28) < 1
trigger1 = movehit
ID = 28
stateno = 31
pos = -70, -15
postype = p2
persistent = 0
ignorehitpause = 1

[State 0, Targetstate]
type = Targetstate
trigger1 = movehit = 2 && target,stateno = 21240
trigger1 = abs(p2dist y) < 12
value = 21239
persistent = 0

[State 0, Targetstate]
type = Targetstate
trigger1 = target,stateno = 21239 && target,time = 4
value = 21239
persistent = 0

[State 0, TargetVelSet]
type = TargetVelSet
trigger1 = movehit && target,stateno = 21239
x = -6
persistent = 1
ignorehitpause = 1

[State 0, TargetVelSet]
type = TargetVelSet
trigger1 = moveguarded = [1,12]
x = -4
persistent = 1
ignorehitpause = 1

[State 1200, 10]
type = ChangeState
trigger1 = AnimTime = 0
ctrl = 1
value = 0


;====================================
[Statedef 1300]; air throw
type    = A
movetype= A
physics = N
juggle  = 0
ctrl = 0
anim = 1300

[State 800, 1]
type = HitDef
Trigger1 = !movecontact
damage = (p2stateno = 9010)
pausetime = 0,0
attr = A, NT          ;Attributes: Standing, Normal Throw
hitflag = AF          ;Affect only ground people who are not being hit
priority = 1, Miss    ;Throw has low priority, must be miss or dodge type.
hitsound = 5,141
sparkno = -1          ;No spark
sprpriority = -1      ;Draw in front of p2
p2facing = 1       ;Force p2 to face KFM
;p1stateno = 1301     ;On success, KFM changes to state 810
;p2stateno = 1302       ;If hit, p2 changes to state 820 in KFM's cns
;numhits = 0
guard.dist = 0        ;This prevents p2 from going into a guard state if close
fall = 1
fall.recover = 0
hitonce = 1
air.cornerpush.veloff = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)

[State 430, 4]
type = selfState
trigger1 = movehit
value = 1301

[State 800, 2]
type = velset
Trigger1 = time = 0
y = 0

[State 800, 2]
type = Changeanim
Trigger1 = anim = 1300 && Animtime = 0 && prevstateno != [600,621]
value = 41 + ifelse(vel x > 0, 1, 2)*(vel x != 0)
elem = 2

[State 800, 2]
type = Changeanim
Trigger1 = anim = 1300 && Animtime = 0 && prevstateno = [600,621]
value = floor(prevstateno/10)*10
elem = 4


[State 800, 2]
type = veladd
Trigger1 = time > 0
y = 0.5

[State 800, 2]
type = selfState
Trigger1 = pos y > var(57) && vel y > 0
value = 52

;-------------

[Statedef 1301]
type    = A
movetype= A
physics = N
velset = 0,0
anim = 1301
sprpriority = 2

[State 430, 4]
type = targetState
trigger1 = time = 0
value = 1302

[State 430, 4]
type = playerpush
trigger1 = 1
value = 0

[State -2, 34]
type = Posadd
trigger1 = time = 0
y = -10

[State -2, 34]
type = Posadd
trigger1 = animelemno(0) = 1 && time%3 = 0
x = -4+8*(time%6 = 3)


[State 810, Bind 7]
type = TargetBind
trigger1 = animelemno(0) = 1
pos = 14, -2
time = 1

[State 810, Bind 7]
type = TargetBind
trigger1 = animelemno(0) = 2
pos = 25, 30
time = 1

[State 810, Bind 7]
type = TargetBind
trigger1 = animelem = 3
pos = 20, 40
time = 1

[State 810, State End]
type = veladd
trigger1 = time = 18
y = 1.5

[State 810, State End]
type = veladd
trigger1 = time > 18
y = 0.5

[State 810, State End]
type = playerpush
trigger1 = 1
value = 0

[State 5110, 4]
type = targetlifeadd
trigger1 = target,stateno = 32 && target,life = 1
trigger1 = var(9) = 0; || var(19) > 0
value = -1

[State 810, State End]
type = selfState
trigger1 = pos y >= var(57) && vel y > 0
value = 52

[Statedef 1302]
type    = A
movetype= H
physics = N
sprpriority = 0
velset = 0,0

[State 810, State End]
type = changeanim
trigger1 = time < 8
value = 5030

[State 810, State End]
type = changeanim
trigger1 = time = 8
value = 5035
elem = 2

[State 810, State End]
type = changeanim
trigger1 = time = 10
value = 5050

[State 820, 4351]
type = varadd
Trigger1 = time = 0
v = 21
value = 1

[State 810, State End]
type = posadd
trigger1 = anim = 5050
x = -30
y = 20
persistent = 0

[State 810, State End]
type = veladd
trigger1 = anim = 5050
x = -6
y = 3
persistent = 0

[State 810, State End]
type = veladd
trigger1 = anim = 5050
y = 0.5


[State 5110, 4]
type = lifeadd
trigger1 = pos y >= var(57)+6 && vel y > 0
value = -160
kill = 0
persistent = 0

[State 810, State End]
type = changeState
trigger1 = pos y >= var(57)+6 && vel y > 0
value = 32

;========================================
;Kano-ball
;------------------------

[StateDef 1400]
type    = A
movetype= A
physics = N
juggle  = 4
ctrl = 0
anim = 900

[State 0, ex]
type = Explod
trigger1 = time = 0
ID = 1400
anim = 888
removetime = 80
ignorehitpause = 1

[State 1000, Bounf]
type = veladd
trigger1 = animelem = 2
x = 10
persistent = 0

[State 1000, bber]
type = PlaySnd
trigger1 = Time = 0
value = 22, 0
volumescale = 200
channel = 0

[State 1000, 10]
type = HitDef
trigger1 = p2name != "motaro"|| p2stateno = [120,159]
trigger1 = !movecontact
trigger1 = p2statetype != C || p2stateno = [120,159]
attr = S, SA
animtype  = back
damage    = 240, 50
guardflag = HL
hitflag = MAF
pausetime = 2,2
sparkno = -1
guard.sparkno = -1
hitsound   = 5,0
guardsound = 5,14 
ground.type = High
ground.slidetime = 12
ground.hittime  = 12
ground.velocity = -4,-4
air.velocity = -4,-4
air.hittime = 12
yaccel = 0.25
fall = 1
fall.recover = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
guard.dist = 120
hitonce = 1

[State 201, 347]
type = EnvShake
trigger1 = movecontact
time = 15
freq = 60
ampl = 3 
ignorehitpause = 1
persistent = 0

[State 0, Helper]
type = statetypeset
trigger1 = p2dist x < 0
movetype = I

[State 0, Helper]
type = velmul
trigger1 = p2bodydist x < 3
x = 0.5
persistent = 0

[State 1000, Bounf]
type = playerpush
trigger1 = p2name != "motaro"
value = 0

[State 1000, Bounf]
type = selfstate
trigger1 = Movehit
value = 1401

[State 1000, Bounf]
type = selfstate
trigger1 = Moveguarded
value = 1402

[State 1000, BounceOff]
type = selfState
trigger1 = Time = 32
value = 52


[StateDef 1401]; hit
type    = A
movetype= A
physics = N
ctrl = 0
velset = 0,-8
facep2 = (prevstateno = 1420)

[State 1200, ZappySound]
type = PlaySnd
trigger1 = AnimElem = 3 || animelem = 9
value = 22, 1
volumescale = 60
channel = 1

[State 1000, Bounf]
type = posadd
triggerall = time = 0
trigger1 = prevstateno = 1400
;trigger2 = prevstateno = 1410
x = 10

[State 1000, Bounf]
type = velset
trigger1 = time = 1
x = -3 - 2*(prevstateno = 1400)

[State 1000, Bounf]
type = playerpush
trigger1 = time > 3
value = 0


[State 1000, Bounf]
type = veladd
trigger1 = 1
y = 0.375

[State 1000, Bounf]
type = selfstate
trigger1 = pos y > var(57) && vel y > 0
value = 52

[StateDef 1402]; guarded
type    = A
movetype= I
physics = N
ctrl = 0
velset = -1,-8-1*(prevstateno != 1400||p2name = "motaro")
facep2 = 1
movehitpersist = 1

[State 1200, ZappySound]
type = PlaySnd
trigger1 = AnimElem = 3 || animelem = 9
value = 22, 1
volumescale = 60
channel = 1

[State 820, 1]
type = posset
Trigger1 = Time = 0
y = var(57)

[State 1000, Bounf]
type = posadd
trigger1 = time = 0
x = 12

[State 1000, Bounf]
type = playerpush
trigger1 = time > 3
value = 0

[State 1000, Bounf]
type = changeanim
trigger1 = time = 0
value = 901
elem = animelemno(0)

[State 1000, Bounf]
type = veladd
trigger1 = 1
y = 0.375

[State 1000, Bounf]
type = selfstate
trigger1 = pos y > var(57) && vel y > 0
value = 52


;-------------------------

[StateDef 1410]
type    = A
movetype= A
physics = N
juggle  = 4
ctrl = 0
anim = 900


[State 1000, Bounf]
type = veladd
trigger1 = animelem = 2
x = 7
y = -4
persistent = 0

[State 1000, Bounf]
type = veladd
trigger1 = time > 3 && time < 13
y = -1
persistent = 0

[State 1000, Bounf]
type = velset
trigger1 = time = 13
x = 7
y = -13

[State 1000, Bounf]
type = veladd
trigger1 = time > 13
x = 0.875
y = -1.5

[State 1000, bber]
type = PlaySnd
trigger1 = Time = 0
value = 22, 0
volumescale = 200
channel = 0

[State 1000, Bounf]
type = playerpush
trigger1 = 1
value = 0

[State 1000, 10]
type = HitDef
trigger1 = !movecontact
attr = S, SA
animtype  = back
damage    = 240, 50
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
ground.velocity = -4,-4
air.velocity = -4,-4
air.hittime = 12
yaccel = 0.25
fall = 1
fall.recover = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
guard.dist = 80
hitonce = 1

[State 201, 347]
type = EnvShake
trigger1 = movecontact
time = 15
freq = 60
ampl = 3 
ignorehitpause = 1
persistent = 0

[State 1000, Bounf]
type = selfstate
trigger1 = Movehit
value = 1401

[State 1000, Bounf]
type = selfstate
trigger1 = Moveguarded
value = 1402

[State 0, Helper]
type = statetypeset
trigger1 = p2dist x < -10
movetype = I

[State 1000, BounceOff]
type = selfState
trigger1 = !movecontact
trigger1 = pos y < -90+var(57)
value = 1411

[StateDef 1411]
type    = A
movetype= A
physics = N
ctrl = 0
velset = 7,-13

[State 1000, Bounf]
type = playerpush
trigger1 = 1
value = 0

[State 1200, ZappySound]
type = PlaySnd
trigger1 = AnimElem = 3 || animelem = 9
value = 22, 1
volumescale = 60
channel = 1


[State 1000, 10]
type = HitDef
trigger1 = !movecontact
attr = S, SA
animtype  = back
damage    = 240, 50
guardflag = HL
hitflag = MAF
pausetime = 2,2
sparkno = -1
guard.sparkno = -1
hitsound   = 5,0
guardsound = 5,14 
ground.type = High
ground.slidetime = 12
ground.hittime  = 12
ground.velocity = -4,-4
air.velocity = -4,-4
air.hittime = 12
yaccel = 0.25
fall = 1
fall.recover = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
guard.dist = 60
hitonce = 1

[State 201, 347]
type = EnvShake
trigger1 = movecontact
time = 15
freq = 60
ampl = 3 
ignorehitpause = 1
persistent = 0

[State 1000, Bounf]
type = selfstate
trigger1 = Movehit
value = 1401

[State 1000, Bounf]
type = selfstate
trigger1 = Moveguarded
value = 1402

[State 0, Helper]
type = statetypeset
trigger1 = p2dist x < -10
movetype = I

[State 1000, BounceOff]
type = screenbound
trigger1 = 1
value = 0
movecamera = 1,0

[State 1000, BounceOff]
type = selfState
trigger1 = pos y > var(57) && vel y > 0
value = 52

[State 1000, BounceOff]
type = selfState
trigger1 = time > 3
value = 1412

[StateDef 1412]
type    = A
movetype= I
physics = N
juggle  = 4
ctrl = 0
velset = 0,0.5

[State 1000, Bounf]
type = playerpush
trigger1 = 1
value = 0

[State 1200, ZappySound]
type = PlaySnd
trigger1 = AnimElem = 3 || animelem = 9
value = 22, 1
volumescale = 60
channel = 1

[State 1000, Bounf]
type = veladd
trigger1 = time > 0
y = 0.3125

[State 1000, 10]
type = null;HitDef
trigger1 = !movecontact
attr = S, SA
animtype  = back
damage    = 240, 50
guardflag = HL
hitflag = MAF
pausetime = 2,2
sparkno = -1
guard.sparkno = -1
hitsound   = 5,0
guardsound = 5,14 
ground.type = High
ground.slidetime = 12
ground.hittime  = 12
ground.velocity = -4,-4
air.velocity = -4,-4
air.hittime = 12
yaccel = 0.25
fall = 1
fall.recover = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
guard.dist = 30
hitonce = 1

[State 201, 347]
type = EnvShake
trigger1 = movecontact
time = 15
freq = 60
ampl = 3 
ignorehitpause = 1
persistent = 0

[State 1000, Bounf]
type = selfstate
trigger1 = Movehit
value = 1401

[State 1000, Bounf]
type = selfstate
trigger1 = Moveguarded
value = 1402

[State 0, Helper]
type = null;statetypeset
trigger1 = p2dist x < 0
movetype = I

[State 1000, BounceOff]
type = selfState
trigger1 = pos y > var(57) && vel y > 0
value = 52
anim = 47

;---------------------------------------

[StateDef 1420]
type    = A
movetype= A
physics = N
juggle  = 4
ctrl = 0
anim = 900

[State 1200, ZappySound]
type = PlaySnd
trigger1 = AnimElem = 3 || animelem = 9
value = 22, 1
volumescale = 90
channel = 1

[State 1200, ZappySound]
type = PlaySnd
trigger1 = frontedgedist < -25 && vel x > 0
trigger2 = backedgedist < -25 && vel x < 0
trigger3 = pos y < -200+var(57) && vel y < 0
trigger4 = pos y > 60+var(57) && vel y > 0
value = f5, 140
volumescale = 90
channel = 0

[State 1200, ZappySound]
type = PlaySnd
trigger1 = time = 3
value = 22, 2
channel = 3
ignorehitpause = 1
persistent = 0

[State 1000, Bounf]
type = veladd
trigger1 = animelem = 2
x = 8 - 16*(random%2)
y = 8 - 16*(random%2)
persistent = 0

[State 1000, Bounf]
type = velmul
trigger1 = frontedgedist < -25 && vel x > 0
trigger2 = backedgedist < -25 && vel x < 0
x = -1

[State 1000, Bounf]
type = velmul
trigger1 = pos y < -200+var(57) && vel y < 0
trigger2 = pos y > 60+var(57) && vel y > 0
y = -1

[State 1000, Bounf]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 1000, Bounf]
type = playerpush
trigger1 = 1
value = 0

[State 1000, bber]
type = PlaySnd
trigger1 = Time = 0
value = 4, 18
volumescale = 200

[State 1000, 10]
type = HitDef
trigger1 = !movecontact
attr = S, SA
animtype  = back
damage    = 240, 50
guardflag = HL
hitflag = MAF
pausetime = 2,2
sparkno = -1
guard.sparkno = -1
hitsound   = 5,0
guardsound = 5,14 
ground.type = High
ground.slidetime = 12
ground.hittime  = 12
ground.velocity = -4,-4
air.velocity = -4,-4
air.hittime = 12
yaccel = 0.25
fall = 1
fall.recover = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
p2facing = 1
guard.dist = 90
hitonce = 1

[State 201, 347]
type = EnvShake
trigger1 = movecontact
time = 15
freq = 60
ampl = 3 
ignorehitpause = 1
persistent = 0

[State 1000, Bounf]
type = selfstate
trigger1 = Movehit
value = 1401

[State 1000, Bounf]
type = selfstate
trigger1 = Moveguarded
value = 1402

[State 1000, BounceOff]
type = selfState
trigger1 = roundstate != 2 
value = 50






;=====================================================================================
[StateDef 1999]
type    = U
movetype= H
physics = N
ctrl = 0

[State 1000, BounceOff]
type = selfState
trigger1 = prevstateno != 1999
value = 1999


[State 1000, fan]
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


;---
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

;----------------------------------------------------------


[StateDef 2112]; fake walk
type    = S
movetype= I
physics = N
ctrl = 0
anim = 20
velset = 3.5,0

[State -1]
type = selfState
value = 1410
trigger1 = var(50) = 1 && p2life > 2
triggerall = roundstate = 2
triggerall = time < 6
triggerall = time > 7-AILevel && random%21 < AILevel

[State -1]
type = selfState
value = 240
trigger1 = var(50) = 1 && p2life > 2
triggerall = roundstate = 2
triggerall = time > 12 && p2bodydist x < 25 && random%21 < AILevel


[State -1]
type = selfState
value = 1200
trigger1 = var(50) = 1 && p2life > 2
triggerall = roundstate = 2
triggerall = time > 19 && random%14 < AILevel

[State -1]
type = ChangeState
value = 200 +20*(p2bodydist x > 12 ||abs(p2dist y) < 18)
triggerall = var(50) = 1 && p2life > 2
trigger1 = time > 7 && p2bodydist x < 20 && random%6 < AILevel

[State -1]
type = selfState
value = 20
trigger1 = var(50) != 1
trigger2 = roundstate != 2
trigger3 = time = 60
trigger4 = time > 12
trigger4 = p2statetype != A || p2movetype != H
ctrl = 1