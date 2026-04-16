[Statedef 1000]     ;spear
type    = S
movetype= A
physics = S
juggle  = 2
velset = 0,0
anim = 1000
sprpriority = 2
ctrl = 0

[State 10000, open]
type = posset
trigger1 = time = 0
y = var(57)

[State 10000, open]
type = PlaySnd
trigger1 = Anim = 1000 && animelemtime(4) = 30 && var(11) = 1
value = 4,5 + random%2
volumescale = 200
persistent = 0

[State 10000, open]
type = varset
trigger1 = time = 0
v = 11
value = 0

[State 9251, net]
type = Helper
trigger1 = animelem = 4
postype = p1
pos = 32,0
stateno = 1001
ID = 1010
ownpal = 1
persistent = 0

[State 10000, open]
type = statetypeset
trigger1 = time > 40 && var(11) = 0
movetype = I

[State 10000, open]
type = changeanim
trigger1 = anim = 1000 && animelemno(0) = 4 && numhelper(1010) = 0
value = 1000
elem = 5
persistent = 0

[State 10000, open]
type = changeanim
;trigger1 = var(11) = 1
trigger1 = helper(1010),stateno = 1002
value = 1000
elem = 4
persistent = 0

[State 10000, open]
type = changeanim
trigger1 = anim = 1000 && animelemtime(4) = 40; && var(11) = 1
trigger1 = helper(1010),stateno = 1002
value = 1001
persistent = 0

[State 10000, open]
type = changeanim
triggerall = anim = 1001
trigger1 = helper(1010),stateno = 1006 && helper(1010),prevstateno = 1002
trigger2 = numhelper(1010) = 0
value = 1001
elem = 6
persistent = 0

[State 1000, 7]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

[Statedef 1001]     ;spear itself
type    = S
movetype= A
physics = N
juggle  = 2
velset = 10,0
anim = 1002
sprpriority = 1
ctrl = 0

[State 10000, open]
type = PlaySnd
trigger1 = time = 0 
value = 20,3

[State 800, 1]
type = HitDef
Trigger1 = !movecontact
damage = 80,20
pausetime = 0,0
attr = S, NP          ;Attributes: Standing, Normal Throw
hitflag = HAF          ;Affect only ground people who are not being hit
guardflag = HL
priority = 1, Miss    ;Throw has low priority, must be miss or dodge type.
hitsound = s20,4
guardsound = 5,14
sparkno = -1          ;No spark
sprpriority = 2      ;Draw in front of p2
p2facing = 1       ;Force p2 to face KFM
p1stateno = 1002
p2stateno = 1003       ;If hit, p2 changes to state 820 in KFM's cns
guard.dist = 120        ;This prevents p2 from going into a guard state if close
kill       = (root,Var(9) = 0)
fall.kill  = (root,Var(9) = 0)
guard.kill = (root,Var(9) = 0)
forcestand = 1
hitonce = 1
fall = 0

[State 1000, 7]
type = ChangeState
trigger1 = moveguarded
value = 1005

[State 1000, 7]
type = destroyself
trigger1 = frontedgedist < -250



[Statedef 1002]     ;spear hits
type    = S
movetype= A
physics = N
juggle  = 2
velset = 0,0
anim = 1003
sprpriority = 2
ctrl = 0

[State 2, Roundhouseblood]
type = Helper
trigger1 = time = 1
stateno = 7150
pos = 0, -102
postype = p1
persistent = 0
ignorehitpause = 1

[State 10000, open]
type = posadd
trigger1 = time = 0
x = 30
y = -4

[State 10000, open]
type = posadd
trigger1 = time = 45
;x = 12
y = -4

[State 10000, open]
type = posadd
trigger1 = time < 20
trigger1 = time%3 = 0
y = 2-4*(time%6 = 3)

[State 10000, open]
type = posadd
trigger1 = time < 40
trigger1 = time%3 = 0
y = 2-4*(time%6 = 3)

[State 10000, open]
type = posset
trigger1 = time = 40
y = root,var(57)

[State 10000, open]
type = screenbound
trigger1 = 1
value = 1

[State 10000, open]
type = targetbind
trigger1 = target,stateno = 1003
time = 1
pos = -6,0

[State 10000, open]
type = velset
trigger1 = time = 40
x = -8

[State 0, Explod]
type = Explod
trigger1 = time%2 = 0 && target,stateno = 1003
anim = 1004
ID = 1666
pos = 0,0
bindtime = -1
removetime = 2
sprpriority = 1
shadow = -1,-1,-1
ownpal = 0
removeongethit = 1

[State 0, Explod]
type = modifyExplod
trigger1 = 1
ID = 1666
scale = -(rootdist x+10+4*(root,anim = 1001&&root,animelemno(0) = 2)-3*(root,anim = 1001&&root,animelemno(0) = 5))/100,1

[State 0, Explod]
type = removeExplod
trigger1 = target,stateno = 1004
ID = 1666

[State 0, Explod]
type = assertspecial
trigger1 = target,stateno = 1004
flag = invisible
flag2 = noshadow

[State 10000, open]
type = parentvarset
trigger1 = time = 0 && root,stateno = 1000
v = 11
value = 1

[State 10000, open]
type = parentvarset
trigger1 = target,stateno = 1004
v = 11
value = 2

[State 1000, 7]
type = changestate
triggerall = time > 0
trigger1 = target,stateno = 1004
trigger2 = numtarget = 0
value = 1006
persistent = 0

[State 1000, 7]
type = targetstate
trigger1 = time > 40 && target,stateno = 1003
trigger1 = abs(rootdist x) < root,const(size.ground.front)+target,const(size.ground.front)+3
value = 1004

[State 1000, 7]
type = destroyself
triggerall = time > 0
trigger1 = target,stateno != [1003,1004]
trigger2 = target,stateno = 1004 && target,time = 2
trigger3 = root,stateno != 1000


[Statedef 1003]     ;p2 caught by spear
type    = S
movetype= H
physics = N
velset = 0,0
anim = 5030
sprpriority = 0
ctrl = 0

[State 820, 4351]
type = varadd
Trigger1 = time = 0
v = 20
value = ceil(gethitvar(damage)*100/lifemax)

[State 820, 4351]
type = varadd
Trigger1 = time = 0
v = 21
value = 1

[State 10000, open]
type = playsnd
trigger1 = time = 2
value = 3,0 + 2*(random%2)
channel = 3

[State 10000, open]
type = playerpush
trigger1 = 1
value = 0

[State 1000, 7]
type = nothitby
trigger1 = 1
value = SCA

[State 1000, 7]
type = selfstate
triggerall = time > 0
trigger1 = gethitvar(isbound) = 0
value = 5050


[Statedef 1004]     ; dat spear almost broke him in half!
type    = S
movetype= H
physics = S
velset = 0,0
anim = 5300
sprpriority = 1
ctrl = 0

[State 1000, 7]
type = posset
trigger1 = time = 0
y = var(57)

[State -3, if dead]
type = selfstate
triggerall = life < 2 && alive = 1
triggerall = enemy,var(59) != 0
trigger1 = numpartner = 0
value = 9001
ctrl = 0

[State 1000, 7]
type = selfstate
triggerall = time > 30
trigger1 = alive = 0
value = 21299

[State 1000, 7]
type = selfstate
trigger1 = time > 60
trigger2 = p2stateno = 40 || p2statetype = A || p2movetype = H
value = 0
ctrl = 1

[Statedef 1005]     ;spear blocked
type    = S
movetype= I
physics = N
velset = 0,0
sprpriority = 2
ctrl = 0

[State 10000, open]
type = posadd
trigger1 = time = 0
x = 12

[State 10000, open]
type = changeanim
trigger1 = 1
value = anim
elem = animelemno(0)

[State 10000, open]
type = trans
trigger1 = 1
trans = add
alpha = 256-250*sin(time/3),0+250*sin(time/3)

[State 1000, 7]
type = destroyself
trigger1 = time = 30

[Statedef 1006]     ;spear dissolves
type    = S
movetype= A
physics = N
velset = 0,0
anim = 888
sprpriority = 2
ctrl = 0

[State 1000, 7]
type = varadd
trigger1 = target,stateno != 1004
trigger2 = var(1) > 0
v = 1
value = 1

[State 1000, 7]
type = destroyself
trigger1 = var(1) > 90
trigger2 = root,movetype = H

;=====================================

[Statedef 1100];teleport back
type    = A
movetype= A
physics = N
juggle  = 1
anim = 1100
Velset = 0, 0
ctrl = 0

[State 2000, 4]
type = playerpush
trigger1 = 1
value = 0
inorehitpause = 1

[State 2000, 4]
type = turn
trigger1 = time = 0 && prevstateno = 1110

[State 2000, 4]
type = selfstate
trigger1 = time = 0 && p2dist x < 0 && prevstateno != 1110
value = 1110

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1101+(pos y < var(57))
bindtime = 1
ID = 7767
vel = 0,0
removetime = 45-20*(pos y < var(57))
scale = const(size.xscale),const(size.yscale)
removeongethit = 1
sprpriority = 0
ownpal = 1

[State 2000, 0.5]
type = Playsnd
trigger1 = time = 1
value = 20,6

[State 2000, 0.6]
type = ScreenBound
trigger1 = time > 1
value = 0
movecamera = 0,0

[State 2000, 1]
type = turn
trigger1 = time = 1

[State 2000, 2]
type = Veladd
trigger1 = time = 1
x = 10
y = -3

[State 1050, 5]
type = VelAdd
trigger1 = Time > 0
y = 0.3125

[State 2000, 4]
type = assertspecial
trigger1 = time%8 < 4
flag = invisible

[State 2000, 4]
type = nothitby
trigger1 = time%8 = 0
value = SCA
time = 4

[State 2000, 4]
type = Changestate
trigger1 = frontedgedist < -20
value = 1101

[State 2000, 4]
type = removeexplod
trigger1 = pos y >= var(57)-6 && vel y > 0
ID = 7767

[State 2000, 4]
type = selfstate
trigger1 = pos y >= var(57)-6 && vel y > 0
value = 52
anim = 0
;------------------------------------------------------------------------------------------
[Statedef 1101]
type    = A
movetype= A
physics = N
juggle = 6
ctrl = 0

[State 2000, 4]
type = changeanim
trigger1 = time = 0
value = anim
elem = 4

[State 2000, 4]
type = playerpush
trigger1 = p2statetype = A && animelemno(0) = 4
value = 0
inorehitpause = 1

[State 2000, 0.5]
type = Playsnd
trigger1 = time = 0
value = 20,5

[State 1050, 5]
type = VelAdd
trigger1 = Time > 0
y = 0.3125

[State 1050, 2]
type = Posadd
trigger1 = Time = 0
x = -backedgedist -30

[State 1040, 0.6]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
inorehitpause = 1

[State 1050, 4]
type = HitDef
trigger1 = !movecontact
;trigger1 = time > 6 || p2statetype = A
attr = A, SA
damage    = 150,40
p2facing = 1
animtype  = Light
air.animtype  = Back
guardflag = HL
priority = 7
pausetime = 2, 2
sparkno = -1
guard.sparkno = -1
sparkxy = 18,-60
hitsound   = 5,0
guardsound = 5,14
ground.type = High
ground.slidetime = 12
ground.hittime  = 12
ground.velocity = -3,0
air.velocity = -3.5,-6
yaccel = 0.5
guard.slidetime = 12              ;Values for guarded attack (def: ground.slidetime)
guard.ctrltime = 12               ;Time to regain control after guard (def: guard.slidetime)
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
p2stateno = 1103;21238
guard.dist = 320
hitonce = 1

[State 1050, 6]
type = selfstate
trigger1 = MoveGuarded = 1
value = 1102

[State 181, DIED]
type = Explod
trigger1 = time = 0
anim = 888
ID = 12000
removetime = 106
removeongethit = 1
ignorehitpause = 1
persistent = 0

[State 181, DIED]
type = Explod
trigger1 = movehit
trigger1 = numexplod(1444) > 0 || p2statetype = A
anim = 888
ID = 1448
removetime = 300
removeongethit = 1
ignorehitpause = 1
persistent = 0


[State 1040, 0.erf7]
type = VelSet
trigger1 = movehit
X = 0

[State 1040, 0.erf7]
type = envshake
trigger1 = movecontact
ampl = 3
freq = 70
time = 16
ignorehitpause = 1
persistent = 0

[State 1050, 7]
type= posadd
trigger1 = vel y > 0 && pos y >= var(57) && time > 6
x = 10

[State 1050, 7]
type= selfstate
trigger1 = vel y > 0 && pos y >= var(57) && time > 6
value = 52
anim = 0
;---------------------
[StateDef 1102]; Blocked
type    = A
movetype= I
physics = N
ctrl = 0
velset = -1,-8
sprpriority = 2
anim = 1103

[State 2000, 4]
type = playsnd
trigger1 = time = 0
value = 13,0
volumescale = 200

[State 1040, 0.6]
type = ScreenBound
trigger1 = time < 12
value = 0
movecamera = 0,0

[State 2000, 4]
type = playerpush
trigger1 = time < 12
value = 0

[State 1001, 10]
type = VelAdd
trigger1 = Time > 0
y = 0.375


[State 1001, 10]
type = posAdd
trigger1 = Time = 0
x = p2dist x - 40

[State 1001, 10]
type = Posset
trigger1 = Time = 0
y = var(57)

[State 1050, 7]
type = selfstate
trigger1 = vel y > 0 && pos y > var(57)
value = 52

[StateDef 1103]; p2
type    = U
movetype= H
physics = N
ctrl = 0

[State 1000, 7]
type = playsnd
trigger1 = time = 0
value = 3,0+random%3
channel = 3

[State 0, throw-up]
type = Explod
trigger1 = time = 0 && numexplod(118) = 0
anim = 888
ID = 118
removetime = -1
removeongethit = 0
ignorehitpause = 1

[State 2000, 4]
type = selfstate
trigger1 = time = 0
value = 21238
;---------------------------
;=====================================

[Statedef 1110];teleport forward
type    = A
movetype= A
physics = N
juggle  = 1
anim = 1100
Velset = 0, 0
ctrl = 0


[State 2000, 4]
type = playerpush
trigger1 = time < 6 && frontedgedist < 70
value = 0
inorehitpause = 1

[State 1040, 0.6]
type = ScreenBound
trigger1 = time < 6 && frontedgedist < 70
value = 0
movecamera = 0,0

[State 2000, 4]
type = turn
trigger1 = time = 0 && prevstateno = 1100

[State 2000, 4]
type = selfstate
trigger1 = time = 0 && p2dist x < 0 && prevstateno != 1100
value = 1100

[State 2000, 2]
type = changeanim
trigger1 = time = 0
value = anim
elem = 4

[State 2000, 2]
type = Veladd
trigger1 = time = 0
x = 10
y = -3

[State 1050, 5]
type = VelAdd
trigger1 = 1
y = 0.3125

[State 2000, 0.5]
type = Playsnd
trigger1 = time = 0
value = 20,6

[State 1050, 4]
type = HitDef
trigger1 = time > 3 && !movecontact
attr = A, SA
damage    = 150,40
p2facing = 1
animtype  = Light
air.animtype  = Back
guardflag = HL
priority = 7
pausetime = 2, 2
sparkno = -1
guard.sparkno = -1
sparkxy = 18,-60
hitsound   = 5,0
guardsound = 5,14
ground.type = High
ground.slidetime = 20
ground.hittime  = 20
ground.velocity = -3,0
air.velocity = -3.5,-6
yaccel = 0.5
guard.slidetime = 10              ;Values for guarded attack (def: ground.slidetime)
guard.ctrltime = 5               ;Time to regain control after guard (def: guard.slidetime)
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
p2stateno = 1103;21238
hitonce = 1

[State 2000, 4]
type = statetypeset
trigger1 = enemy,backedgebodydist < 15 && p2dist x < 0 && time < 6
movetype = I

[State 2000, 4]
type = velset
trigger1 = movetype = I && time > 12
x = -3

[State 1040, 0.erf7]
type = envshake
trigger1 = movecontact
ampl = 3
freq = 70
time = 16
ignorehitpause = 1
persistent = 0

[State 1050, 6]
type = selfstate
trigger1 = MoveGuarded = 1
value = 1102

[State 181, DIED]
type = Explod
trigger1 = time = 0
anim = 888
ID = 11000
removetime = 106
removeongethit = 1
ignorehitpause = 1
persistent = 0

[State 1040, 0.erf7]
type = VelSet
trigger1 = movehit
X = 0

[State 1050, 7]
type= selfstate
trigger1 = vel y > 0 && pos y >= var(57) && time > 3
value = 52
anim = 0

;====================================
[Statedef 1120]; air throw
type    = A
movetype= A
physics = N
juggle  = 0
ctrl = 0
anim = 29

[State 800, 1]
type = HitDef
Trigger1 = !movecontact
damage = (p2stateno = 9010)
pausetime = 0,0
attr = A, NT          ;Attributes: Standing, Normal Throw
hitflag = AF          ;Affect only ground people who are not being hit
priority = 1, Miss    ;Throw has low priority, must be miss or dodge type.
hitsound = -1
sparkno = -1          ;No spark
sprpriority = -1      ;Draw in front of p2
p2facing = 1       ;Force p2 to face KFM
;p1stateno = 1121       ;On success, KFM changes to state 810
;p2stateno = 1123       ;If hit, p2 changes to state 820 in KFM's cns
numhits = 0
guard.dist = 0        ;This prevents p2 from going into a guard state if close
fall = 1
fall.recover = 0
hitonce = 1
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
;fall.damage = ifelse((var(9) != 0 && p2life <= 240), (p2life-1), 240)
guard.kill = (Var(9) = 0)

[State 800, 2]
type = selfState
Trigger1 = movehit
value = 1121

[State 800, 2]
type = velset
Trigger1 = time = 0; && prevstateno%10 = 1 && prevstateno = [600,621]
y = 0

[State 800, 2]
type = Changeanim
Trigger1 = anim = 29 && Animtime = 0 && prevstateno != [600,621]
value = 41 + ifelse(vel x > 0, 1, 2)*(vel x != 0)
elem = 2

[State 800, 2]
type = Changeanim
Trigger1 = anim = 29 && Animtime = 0 && prevstateno = [600,621]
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

[Statedef 1121]
type    = A
movetype= A
physics = N
anim = 25
velset = 0,0
sprpriority = 2

[State 800, 2]
type = targetState
Trigger1 = time = 0
value = 1123

[State -2, 34]
type = changeanim
trigger1 = time = 0
value = anim
elem = 3

[State -2, 34]
type = changeanim
trigger1 = animelemtime(8) > 0
value = anim
elem = 8

[State -2, 34]
type = Playsnd
trigger1 = time = 0
value = f5,141
persistent = 0

[State -2, 34]
type = Playsnd
trigger1 = animelem = 4
value = f5,156
persistent = 0

[State -2, 34]
type = Playsnd
trigger1 = time = 3
value = 4,13
channel = 3
persistent = 0

[State 810, Bind 7]
type = posadd
trigger1 = time = 0
y = -20

[State 810, Bind 7]
type = TargetBind
trigger1 = animelemtime(8) < 0
pos = 0, 0

[State 810, State End]
type = veladd
trigger1 = time > 8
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
persistent = 0

[State 810, State End]
type = selfState
trigger1 = pos y >= var(57) && vel y > 0
value = 1122

[Statedef 1122]
type    = A
movetype= A
physics = N
sprpriority = 2
anim = 5120
velset = 0,0

[State 810, State End]
type = posset
trigger1 = time = 0
y = var(57)

[State 5110, 4]
type = targetlifeadd
trigger1 = target,stateno = 32 && target,life = 1
trigger1 = var(9) = 0; || var(19) > 0
value = -1
persistent = 0

[State 810, State End]
type = posadd
trigger1 = time = 0
x = -30

[State 810, State End]
type = playsnd
trigger1 = time = 0
value = f7,1

[State 810, State End]
type = selfState
trigger1 = animtime = 0
value = 0
ctrl = 1

[Statedef 1123]
type    = A
movetype= H
physics = N
velset = 0,0
sprpriority = 1

[State 820, 4351]
type = varadd
Trigger1 = time = 0
v = 21
value = 1

[State 820, 1]
type = ChangeAnim2
Trigger1 = Time = 0
value = 26

[State 820, 4351]
type = posAdd
Trigger1 = anim = 26 && animelem = 6
x = 157
y = -42

[State 820, 4351]
type = velAdd
Trigger1 = anim = 26 && animelem = 6
x = 9

[State 820, 4351]
type = velAdd
Trigger1 = anim = 26 && animelemno(0) > 5
y = 0.3125

[State 821, 4] ;Hit ground
type = lifeadd
trigger1 = pos y > var(57) && vel y > 0 && animelemtime(6) > 0
value = -240
kill = 0
persistent = 0

[State 821, 4] ;Hit ground
type = changeState
trigger1 = pos y > var(57) && vel y > 0 && animelemtime(6) > 0
value = 32

;========================================


;==============================================================

[StateDef 1999]
type    = U
movetype= H
physics = N
ctrl = 0

[State 1000, BounceOff]
type = selfState
trigger1 = prevstateno != 1999
value = 1999

[State 9327, explod] 
type = removeExplod
trigger1 = time = 0
ID = 1010

[State 1000, spear]
type = selfState
trigger1 = anim = 1002
value = 1005

[State 1000, ice]
type = selfState
trigger1 = anim = [1203,1206]
value = 1204

[State 1000, ice]
type = selfState
trigger1 = anim = 1503
value = 1232

[State 1000, acid]
type = selfState
trigger1 = anim = 1212
value = 1305

[State 1000, forceball]
type = selfState
trigger1 = anim = 1222
value = 1314

[State 1000, lightning]
type = selfState
trigger1 = anim = 1601
value = 1401

[State 1000, waterball]
type = selfState
trigger1 = anim = 1230
value = 1414

[State 1000, green star]
type = selfState
trigger1 = anim = 1241
value = 1503

[State 1000, cloud]
type = selfState
trigger1 = anim = 1250
value = 1605

[State 1000, BounceOff]
type = destroyself
trigger1 = ishelper && root,stateno >= 0

[State 1000, BounceOff]
type = selfState
trigger1 = time = 30 || animtime = 0
value = 0
ctrl = 1


[Statedef 2111];fake jump a
type    = S
physics = S
anim = 40
ctrl = 0
sprpriority = 1

[State 40, jumpup]
type = PlaySnd
trigger1 = time = 2 && numexplod(7082) = 0
value = 3, 9
channel = 3

[State 40, 4]
type = VelSet
trigger1 = AnimTime = 0
x = const(velocity.jump.fwd.x)
y = const(velocity.jump.y)

[State 40, 6]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

[Statedef 2112];fake jump b
type    = S
physics = S
anim = 40
ctrl = 0
sprpriority = 1

[State 40, jumpup]
type = PlaySnd
trigger1 = time = 2 && numexplod(7082) = 0
value = 3, 9
channel = 3

[State 40, 4]
type = VelSet
trigger1 = AnimTime = 0
x = 0
y = const(velocity.jump.y)

[State 40, 6]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1
