;------------------
[Statedef 2001]
type    = S
movetype= A
physics = S
ctrl = 0
velset = 10,0
anim = 2001
sprpriority = 2
facep2 = 1

[State var]
type = varset
trigger1 = !animtime
trigger2 = !time
v = 11
value = 0

[State sound]
type = PlaySnd
trigger1 = time = 2
value = f5, 20

[State ]
type = Hitdef
trigger1 = !movecontact
trigger1 = p2statetype != C || p2stateno = [120,159]
damage = 160,30
getpower = 0,0
givepower = 0,0
pausetime = 2,2
attr = S,NA
hitflag = MA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,100+(random%3>0)*(6+2*(random%2))
guardsound = 5,14
ground.type = high
air.type = high
ground.slidetime = 12
guard.slidetime = 12
ground.hittime = 16
guard.hittime = 12
ground.velocity = -1, 0
air.velocity = -3.5, -6
guard.velocity = -9.5
air.cornerpush.veloff = -5
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
guard.cornerpush.veloff = -10
p2facing = 1
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
forcestand = 1

[State var]
type = targetstate
trigger1 = movecontact && win
value = 21299
persistent = 0

[State var]
type = targetvelset
trigger1 = movehit = [1,12]
trigger1 = target,stateno = [5000,5012]
x = -1

[State var]
type = targetvelset
trigger1 = moveguarded && target,hitover = 0
x = -4

[State var]
type = targetvelset
trigger1 = !movecontact && target,statetype != A
x = 0

[State shake]
type = envshake
trigger1 = movecontact
time = 16
freq = 70
ampl = 3
persistent = 0

[State ]
type = posset
trigger1 = time = 0 || prevstateno = 601 || prevstateno = 611
y = var(57)

;sigue ke te sigue
[State 1610, 1]
type = PosAdd
trigger1 = time = 0 && (prevstateno = 601 || prevstateno = 611)
x = p2bodydist x


[State ]
type = Helper
trigger1 = movehit && !numhelper(26) && p2statetype != A
helpertype = Normal
ID = 26
stateno = 27
pos = 0, 0
postype = p1
persistent = 0
ignorehitpause = 1
ownpal = 1

[State var]
type = varset
trigger1 = command = "combo a"||(command = "combo x"&&command != "holdfwd"&&command != "holddown")
trigger1 = time > 3 && var(50) = 0
triggerall = var(19) > 0
trigger2 = var(50) = 1 && random%14 < AILevel
v = 11
value = 2200
ignorehitpause = 1

[State var]
type = varset
trigger1 = time > 3 && command = "combo x"
trigger1 = var(11) = 0
trigger1 = var(50) = 0 && var(11) = 0
trigger1 = movecontact
v = 11
value = 1
ignorehitpause = 1

[State var]
type = varset
trigger1 = time > 3 && command = "combo b"
trigger1 = var(11) = 0
trigger1 = var(50) = 0
trigger1 = movecontact
v = 11
value = 2
ignorehitpause = 1

[State var]
type = selfstate
trigger1 = moveguarded = 2
trigger1 = p2bodydist x > 9 && enemy,backedgebodydist < 8
value = 269

[State var]
type = selfstate
triggerall = movecontact
trigger1 = var(11) = 2200
value = 2200

[State var]
type = selfstate
triggerall = (movecontact = [2,7])
trigger1 = var(11) > 0
trigger2 = var(50) = 1 && random%8 < AILevel&& AILevel > 1+random%2
value = 2002 + 100*ifelse(var(50) = 1, random%3 = 1, var(11) = 2)

[State var]
type = targetlifeadd
trigger1 = movecontact > 2
trigger1 = var(11) = 0 && target,life < 2
trigger1 = var(9) = 0 || var(19) = 1
value = -1
kill = 1

[State end]
type = changeanim
triggerall = animelem = 4
trigger1 = !movecontact
trigger1 = p2statetype = C || p2statetype = L
value = anim
elem = 5

[State end]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1

;knee
[Statedef 2101]
type    = S
movetype= A
physics = S
poweradd= 0
ctrl = 0
velset = 0,0
anim = 2101
sprpriority = 2
facep2 = 1



[State var]
type = varset
trigger1 = !animtime
trigger2 = !time
v = 11
value = 0


[State sound]
type = PlaySnd
trigger1 = time = 4
value = f5, 20



[State ]
type = Hitdef
trigger1 = !movecontact
damage = 180,30
getpower = 0,0
givepower = 0,0
pausetime = 2,2
attr = S,NA
hitflag = MA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,101
guardsound = 5,14
ground.type = high
air.type = high
ground.slidetime = 12
guard.slidetime = 12
ground.hittime = 16
guard.hittime = 12
ground.velocity = -1, 0
air.velocity = -3.5, -6
guard.velocity = -9.5
air.cornerpush.veloff = -5
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
guard.cornerpush.veloff = -10
forcestand = 1
p2facing = 1
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)

[State var]
type = targetstate
trigger1 = movecontact && win
value = 21299
persistent = 0

[State var]
type = targetstate
trigger1 = movecontact && target,stateno = 5080
value = 5005
ignorehitpause = 1

[State var]
type = targetvelset
trigger1 = movehit = [1,12]
trigger1 = target,stateno = [5000,5012]
x = -1

[State var]
type = targetvelset
trigger1 = moveguarded && target,hitover = 0
x = -4

[State var]
type = targetvelset
trigger1 = !movecontact && target,statetype != A
x = 0

[State shake]
type = envshake
trigger1 = movecontact
time = 16
freq = 70
ampl = 3
persistent = 0

[State ]
type = posset
trigger1 = time = 0 || prevstateno = 601 || prevstateno = 611
y = var(57)

;sigue ke te sigue
[State 1610, 1]
type = PosAdd
trigger1 = time = 0 && (prevstateno = 601 || prevstateno = 611)
x = p2bodydist x


[State var]
type = varset
triggerall = var(11) = 0
trigger1 = time > 3 && command = "combo b"
trigger1 = var(50) = 0
trigger1 = movecontact
v = 11
value = 1
ignorehitpause = 1

[State var]
type = selfstate
trigger1 = moveguarded = 2
trigger1 = p2bodydist x > 9 && enemy,backedgebodydist < 8
value = 269

[State var]
type = selfstate
triggerall = (movecontact = [2,7])
trigger1 = var(11) = 1
trigger2 = var(50) = 1 && random%8 < AILevel&& AILevel > 1+random%2
value = 2102

[State var]
type = targetlifeadd
trigger1 = movecontact > 2
trigger1 = var(11) = 0 && target,life < 2
trigger1 = var(9) = 0 || var(19) = 1
value = -1
kill = 1

[State end]
type = changeanim
triggerall = animelem = 4
trigger1 = !movecontact
trigger1 = p2statetype = C || p2statetype = L
value = anim
elem = 5

[State end]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1



;Dial-a-combo set 1

[Statedef 2002]
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
sprpriority = 2


[State var]
type = varset
trigger1 = animelemno(0) = 1
trigger2 = !animtime
trigger3 = !time
v = 11
value = 0

[State 620, 145]
type = varset
trigger1 = 1
v = 47
value = 0
ignorehitpause = 1


[State ]
type = movehitreset
trigger1 = animelemtime(1) >= 0
trigger1 = animelemtime(2) < 0

[State 8000, Power bloker]
type = Explod
trigger1 = time = 0
anim = 888
pos = 0,0
postype = p1
ID = 7080
sprpriority  = 1
removetime = 100
ignorehitpause = 1

[State ]
type = posadd
trigger1 = animelem = 2
trigger1 = anim = [2002,2003]
x = 10

[State ]
type = Helper
trigger1 = movehit && !numhelper(27) && p2statetype != A
trigger1 = anim = 2002
helpertype = Normal
ID = 27
stateno = 27
pos = 0, 0
postype = p1
persistent = 0
ignorehitpause = 1
ownpal = 1

[State ]
type = Helper
trigger1 = movehit && !numhelper(28) && p2statetype != A
trigger1 = anim = 2003
helpertype = Normal
ID = 28
stateno = 27
pos = 0, 0
postype = p1
persistent = 0
ignorehitpause = 1
ownpal = 1

[State sound]
type = PlaySnd
trigger1 = anim = 2005 && animelem = 2
value = f5, 20

[State ]
type = Hitdef
trigger1 = anim = 2002
triggerall = !movecontact
damage = 30,10
getpower = 0,0
givepower = 0,0
pausetime = 2,2
attr = S,SA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,0
guardsound = 5,14
ground.type = high
air.type = high
ground.slidetime = 12
ground.hittime = 20
guard.hittime = 12
ground.velocity = 0, 0
guard.velocity = -4
air.velocity = -5, -3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
forcestand = 1

[State ]
type = Hitdef
trigger1 = anim = 2003
triggerall = !movecontact
damage = 30,10
getpower = 0,0
givepower = 0,0
pausetime = 2,2
attr = S,SA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,0
guardsound = 5,14
ground.type = high
air.type = high
ground.slidetime = 12
ground.hittime = 20
guard.hittime = 12
ground.velocity = 0, 0
guard.velocity = -4
air.velocity = -5, -3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
forcestand = 1

[State ]
type = Hitdef
trigger1 = anim = 2004
triggerall = !movecontact
damage = 70,10
getpower = 0,0
givepower = 0,0
pausetime = 2,2
attr = S,SA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,0
guardsound = 5,14
ground.type = high
air.type = high
ground.slidetime = 12
ground.hittime = 20
guard.hittime = 12
ground.velocity = 0, 0
guard.velocity = -4
air.velocity = -5, -3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
forcestand = 1

[State var]
type = targetvelset
trigger1 = movehit && target,stateno = [5000,5012]
triggerall = anim != 2005
x = -2
ignorehitpause = 1

[State var]
type = targetvelset
trigger1 = moveguarded && target,hitover = 0
x = -4-(anim = 2005)
ignorehitpause = 1

[State var]
type = targetvelset
trigger1 = !movecontact && target,statetype != A
trigger1 = var(11) > 0 && animelemno(0) != 1
x = 0

[State 2, Roundhouseblood]
type = Helper
triggerall = movehit
trigger1 = anim = 2005
triggerall = numhelper(30) < 1
ID = 30
stateno = 28
pos = 0, -110
postype = p2
persistent = 0
ignorehitpause = 1



[State 430, 2]
type = HitDef
trigger1 = !MoveContact && anim = 2005
attr = S, NA
damage    = 30, 10
animtype  = Back
hitflag = MAF ;HAF
guardflag = HL
pausetime = 1,2
sparkno = -1
sparkxy = -18,-100
guard.sparkno = -1
hitsound   = 5,21
p2facing = 1
guardsound = 5,14
ground.cornerpush.veloff = -15
ground.type = High
guard.ctrltime = 24
guard.slidetime = 24
ground.slidetime = 24
ground.hittime  = 24
ground.velocity = -2,-12
air.velocity = -2,-12
yaccel = 0.375
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
fall.recover = 0
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
priority = 1, Miss

[State 0, throw-up]
type = Explod
trigger1 = movehit && anim = 2005
anim = 888
ID = 1444
removetime = 1280
removeongethit = 1
ignorehitpause = 1
persistent = 0

[State ]
type = changeanim
triggerall = roundstate = 2
trigger1 = anim = 2001
triggerall = abs(p2dist y) < 20
triggerall = time = 1
value = 2002

[State var]
type = varset
triggerall = animelemtime(2) > 0 && var(11) = 0 && abs(p2dist y) < 20
trigger1 = anim = 2002 && command = "combo z"
trigger2 = anim = 2003 && command = "combo b"
trigger3 = anim = 2004 && command = "combo b"
trigger4 = movecontact && var(50) = 1 && random%12 < AILevel
trigger4 = anim = [2002,2004]
v = 11
value = 1
ignorehitpause = 1

[State var]
type = targetstate
triggerall = movecontact && win
trigger1 = anim != 2005
value = 21299
persistent = 0

[State 2, haha!]
type = Helper
triggerall = movehit
trigger1 = anim = 2005
stateno = 499
persistent = 0
ignorehitpause = 1

[State shake]
type = envshake
trigger1 = anim = 2005
trigger1 = moveguarded
time = 16
freq = 70
ampl = 7
persistent = 0


[State ]
type = changestate
trigger1 = anim = 2005
triggerall = movehit = [2,12]
triggerall = enemy,backedgebodydist < 40
triggerall = roundstate = 2
value = 439

[State var]
type = varset
triggerall = animelemtime(2) > 0 && var(11) = 0 && anim = 2002 && abs(p2dist y) < 20
trigger1 = command = "combo a" && command = "holdback"
trigger1 = var(50) = 0
trigger2 = movecontact && random%14 < AILevel && var(50) = 1
v = 11
value = 2
ignorehitpause = 1

[State ]
type = changeanim
triggerall = roundstate = 2
triggerall = (movecontact = [1,7]) && animelemtime(2) > 0
trigger1 = var(11) = 1 && anim = 2002
value = 2003

[State ]
type = changeanim
triggerall = roundstate = 2
triggerall = (movecontact = [1,7]) && animelemtime(2) > 0
trigger1 = var(11) = 1 && anim = 2003
value = 2004

[State ]
type = changeanim
triggerall = roundstate = 2
triggerall = (movecontact = [1,7]) && animelemtime(2) > 0
trigger1 = var(11) = 2 && anim = 2002
value = 2005

[State ]
type = changestate
triggerall = roundstate = 2
triggerall = (movecontact = [1,7]) && animelemtime(2) > 0
trigger1 = var(11) = 1 && anim = 2004
value = 2102

[State var]
type = targetlifeadd
trigger1 = movecontact > 2
trigger1 = var(11) = 0 && target,life < 2
trigger1 = var(9) = 0 || var(19) = 1
value = -1
kill = 1

[State end]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;extra combo
[Statedef 2003]
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
sprpriority = 2


[State var]
type = varset
trigger1 = animelemno(0) = 1
trigger2 = !animtime
trigger3 = !time
v = 11
value = 0

[State 620, 145]
type = varset
trigger1 = 1
v = 47
value = 0
ignorehitpause = 1


[State ]
type = movehitreset
trigger1 = animelemtime(1) >= 0
trigger1 = animelemtime(2) < 0

[State 8000, Power bloker]
type = Explod
trigger1 = time = 0
anim = 888
pos = 0,0
postype = p1
ID = 7080
sprpriority  = 1
removetime = 50
ignorehitpause = 1


[State ]
type = Hitdef
trigger1 = !movecontact && anim = 2006
damage = 70,10
getpower = 0,0
givepower = 0,0
pausetime = 2,2
attr = S,NA
hitflag = MA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,0
guardsound = 5,14
ground.type = high
air.type = high
ground.slidetime = 12
guard.slidetime = 12
ground.hittime = 20
guard.hittime = 12
ground.velocity = 0, 0
air.velocity = -5, -3
guard.velocity = -4
air.cornerpush.veloff = -5
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
forcestand = 1
p2facing = 1
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)


[State var]
type = targetvelset
trigger1 = movehit = [1,12]
trigger1 = target,stateno = [5000,5012]
x = -2
ignorehitpause = 1

[State var]
type = targetvelset
trigger1 = moveguarded && target,hitover = 0
x = -4
ignorehitpause = 1

[State var]
type = targetvelset
trigger1 = !movecontact && target,statetype != A
trigger1 = var(11) > 0 && animelemno(0) != 1
x = 0

[State var]
type = targetstate
trigger1 = movecontact && win
value = 21299
persistent = 0

[State ]
type = changeanim
triggerall = roundstate = 2
triggerall = anim = 2003
trigger1 = time = 1
value = 2006


[State var]
type = varset
triggerall = animelemtime(2) > 0 && var(11) = 0 && abs(p2dist y) < 20
triggerall = anim = 2006
trigger1 = var(50) = 0 && command = "combo y"
trigger2 = movecontact && var(50) = 1 && random%8 < AILevel
v = 11
value = 1
ignorehitpause = 1

[State ]
type = changestate
triggerall = roundstate = 2
triggerall = (movecontact = [1,7]) && animelemtime(2) > 0
trigger1 = anim = 2006 && var(11) = 1
value = 2102

[State var]
type = targetlifeadd
trigger1 = movecontact > 2
trigger1 = var(11) = 0 && target,life < 2
trigger1 = var(9) = 0 || var(19) = 1
value = -1
kill = 1

[State end]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1



;Dial-a-combo set 2
[Statedef 2102]
type    = S
movetype= A
physics = S
ctrl = 0
velset = 0,0
sprpriority = 2


[State var]
type = varset
trigger1 = animelemno(0) = 1
trigger2 = !animtime
trigger3 = !time
v = 11
value = 0

[State 620, 145]
type = varset
trigger1 = 1
v = 47
value = 0
ignorehitpause = 1


[State ]
type = movehitreset
trigger1 = animelemtime(1) >= 0
trigger1 = animelemtime(2) < 0

[State 8000, Power bloker]
type = Explod
trigger1 = time = 0
anim = 888
pos = 0,0
postype = p1
ID = 7080
sprpriority  = 1
removetime = 50
ignorehitpause = 1

[State ]
type = posadd
trigger1 = animelem = 2
trigger1 = anim = [2103,2104]
x = 10



[State ]
type = Helper
trigger1 = anim = 2104
trigger1 = movehit && !numhelper(29)
ID = 29
stateno = 7150
pos = 0, -110
postype = p2
persistent = 0
ignorehitpause = 1


[State ]
type = Hitdef
triggerall = anim = 2004
trigger1 = !movecontact
triggerall = prevstateno != 2002
damage = 70,10
getpower = 0,0
givepower = 0,0
pausetime = 2,2
attr = S,SA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,0
guardsound = 5,14
ground.type = high
air.type = high
ground.slidetime = 12
ground.hittime = 20
guard.hittime = 12
ground.velocity = 0, 0
guard.velocity = -3
air.velocity = -5, -3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
forcestand = 1

[State ]
type = Hitdef
triggerall = anim = 2102
trigger1 = !movecontact
damage = 100,10
getpower = 0,0
givepower = 0,0
pausetime = 2,2
attr = S,SA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,0
guardsound = 5,14
ground.type = high
air.type = high
ground.slidetime = 12
ground.hittime = 20
guard.hittime = 12
ground.velocity = 0, 0
guard.velocity = -3
air.velocity = -5, -3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
forcestand = 1

[State ]
type = Hitdef
triggerall = anim = 2103
trigger1 = !movecontact
damage = 30,10
getpower = 0,0
givepower = 0,0
pausetime = 1,2
attr = S,SA
guardflag = M
animtype = light
air.animtype = back
priority = 4, hit
sparkno = -1
guard.sparkno = -1
sparkxy = 0, 0
hitsound = 5,0
guardsound = 5,14
ground.type = low
air.type = high
ground.slidetime = 12
ground.hittime = 20
guard.hittime = 12
ground.velocity = 0, 0
guard.velocity = -4
air.velocity = -5, -3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
yaccel = .5
air.fall = 1
fall.recover = 0
fall.xvelocity = 0
fall.yvelocity = 0
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
kill       = 0;(Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
forcestand = 1

[State 240, 2]
type = HitDef
trigger1 = !movecontact && anim = 2104
attr = S, NA
animtype  = Back
damage    = 70, 10
guardflag = HL
hitflag = MAF
pausetime = 2,2
sparkno = -1
;sparkxy = -55,-95
guard.sparkno = -1
hitsound = 5,21
guardsound = 5,14
ground.type = High
ground.slidetime = 24
p2facing = 1
guard.ctrltime = 24
guard.slidetime = 24
ground.hittime  = 24
ground.velocity = -10,-8            
air.velocity = -10,-8
air.hittime = 24  
ground.cornerpush.veloff = 0
fall.recover = 0
envshake.time = 16
envshake.freq = 60
envshake.ampl = 7
yaccel = 0.5
kill       = (Var(9) = 0)
fall.kill  = (Var(9) = 0)
guard.kill = (Var(9) = 0)
priority = 1, Miss

[State var]
type = targetvelset
trigger1 = movehit = [1,12]
trigger1 = target,stateno = [5000,5012]
triggerall = anim != 2104
x = -2
ignorehitpause = 1

[State var]
type = targetvelset
trigger1 = moveguarded && target,hitover = 0
x = -4-(anim = 2104)
ignorehitpause = 1

[State var]
type = targetvelset
trigger1 = !movecontact && target,statetype != A
trigger1 = var(11) > 0 && animelemno(0) != 1
x = 0

[State var]
type = targetstate
trigger1 = anim != 2104 && movecontact && win
value = 21299
persistent = 0

[State 2, haha!]
type = Helper
triggerall = movehit
trigger1 = anim = 2104
stateno = 499
persistent = 0
ignorehitpause = 1

[State shake]
type = envshake
trigger1 = anim = 2104
trigger1 = moveguarded
time = 16
freq = 70
ampl = 7
persistent = 0

[State ]
type = changeanim
triggerall = roundstate = 2
trigger1 = anim = 2101
trigger2 = anim = 2004
trigger2 = prevstateno = 2002
trigger1 = abs(p2dist y) < 20
triggerall = time = 1
value = 2102

[State ]
type = changeanim
triggerall = roundstate = 2
trigger1 = anim = 2001
trigger1 = abs(p2dist y) < 20
triggerall = time = 1
value = 2004

[State var]
type = varset
triggerall = animelemtime(2) > 0 && var(11) = 0 && abs(p2dist y) < 20
trigger1 = var(50) = 0 && anim = 2102 && command = "combo y"
trigger2 = var(50) = 0 && anim = 2103 && command = "combo b"
trigger3 = var(50) = 0 && anim = 2004 && command = "combo b"
trigger4 = movecontact && var(50) = 1 && random%8 < AILevel
trigger4 = anim = 2004 || anim = [2102,2103]
v = 11
value = 1
ignorehitpause = 1

[State ]
type = changeanim
triggerall = roundstate = 2
triggerall = (movecontact = [1,7]) && animelemtime(2) > 0
trigger1 =  var(11) = 1 && anim = [2102,2103]
value = anim + 1

[State ]
type = changeanim
triggerall = roundstate = 2
triggerall = (movecontact = [1,7]) && animelemtime(2) > 0
trigger1 =  var(11) = 1 && anim = 2004
value = 2102

[State var]
type = targetlifeadd
trigger1 = movecontact > 2
trigger1 = var(11) = 0 && target,life < 2
trigger1 = var(9) = 0 || var(19) = 1
value = -1
kill = 1

[State end]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
