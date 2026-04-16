;---------------------------------------;
;	-	 Fatality 1	 -	;
;-----------Ice Breath------------------;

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
trigger2 = time = 120
value = 3000

[State 430, 31]
type = changeanim
trigger1 = time = 132
value = 888

[State 430, 31]
type = varset
trigger1 = time = 132
v = 26
value = 1

[State 0, Explod]
type = Explod
trigger1 = time = 132
anim = 180
ID = 3666
bindtime = -1
sprpriority = 0
shadow = -1,-1,-1
persistent = 0

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 4
value = 1

[State 430, 31]
type = changeanim
trigger1 = time = 37
value = 3001

[State 1200, Za]
type = helper
trigger1 = anim = 3001
stateno = 3001
postype = p1
ownpal = 1
persistent = 0

[State 200, 7]
type = selfstate
trigger1 = time = 250
value = 0
ctrl = 1

[Statedef 3001]
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 888
sprpriority = 2

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 20, 8

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 499
pos = 24,-107
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 2.2+random%5,0.4*(random%7-random%7)
random = 4,2
scale = 1,0.6
sprpriority = 1
ownpal = 1
trans = add
alpha = 120,256

[State 0, Explod]
type = Explod
trigger1 = 1
anim = 499
pos = 24,-107
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 2.2+random%5,0.4*(random%7-random%7)
random = 4,2
scale = 1,0.6
sprpriority = -2
ownpal = 1
trans = add
alpha = 120,256

[State 430, 31]
type = playsnd
trigger1 = anim = 3002
value = 20, 4
volumescale = 200
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = movecontact
value = 20, 13
volumescale = 60
persistent = 0

[State 9130, SetFatal]
type = bindtoroot
trigger1 = time = 0

[State 9130, SetFatal]
type = assertspecial
trigger1 = 1
flag = noshadow

[State 1200, BoltFat]
type = Hitdef
trigger1 = !movecontact
attr = A, HA
hitflag = MAFD
sparkno = -1
p2stateno = 3003
hitsound   = -1
sprpriority = 2
p2facing = 1

[State 430, 31]
type = changeanim
trigger1 = Time = 30
value = 3002

[State 430, 31]
type = changestate
trigger1 = anim = 3002 && animtime = 0
value = 3002

[Statedef 3002]
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 888
sprpriority = 2

[State 0, Explod]
type = Explod
trigger1 = time < 100
anim = 499
pos = 0,-70
postype = p2
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 0.3*(random%7-random%7),-2
accel = 0,0.01
random = 20,80
scale = 0.6,1
sprpriority = 2-4*(random%2)
ownpal = 1
trans = add
alpha = 60,256

[State 9130, SetFatal]
type = posset
trigger1 = time = 0
x = target,pos x

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3003
postype = p1
facing = 1
bindtime = 1
sprpriority = 2
ownpal = 1

[State 430, 31]
type = playsnd
trigger1 = target,stateno = 5110
value = 20,5
persistent = 0

[State 430, 31]
type = playsnd
trigger1 = target,stateno = 5110
value = 20,7
volumescale = 200
persistent = 0

[State 430, 31]
type = envshake
trigger1 = time = 150
freq = 70
ampl = 8
time = 32

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 5110
anim = 3004
ID = 303
postype = p2
facing = 1
bindtime = 1
sprpriority = 4
ownpal = 1
shadow = -1,-1,-1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 5110
anim = 1010
postype = p2
bindtime = 1
scale = 1,0.6
sprpriority = 3
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 5110
anim = 1010
pos = -40,0
postype = p2
bindtime = 1
scale = 1,0.6
sprpriority = 3
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = target,stateno = 5110
anim = 1010
pos = 40,0
postype = p2
bindtime = 1
scale = 1,0.6
sprpriority = 3
ownpal = 1
persistent = 0

[State 9130, SetFatal]
type = posset
trigger1 = numexplod(303) > 0
x = target,pos x
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = numexplod(303) > 0
anim = 499
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 0,-1-0.2*(random%7)
accel = 0,0.02
random = 120,8
scale = 1,0.6
sprpriority = 4-6*(random%2)
ownpal = 1
trans = add
alpha = 40,256


[State 9125, 2]
type = helper
trigger1 = target,stateno = 5110
stateno = 3011
pos = 10*(random%7-random%7),-2
postype = p2
facing = 1-2*(random%2)


[State 9125, 2]
type = helper
trigger1 = target,stateno = 5110
stateno = 3011
pos = 30+10*(random%7-random%7),-2
postype = p2
facing = 1


[Statedef 3003];p2
type    = S
movetype= H
physics = S
velset = 0,0
ctrl = 0
anim = 5005

[State 9125, 2.6]
type = posadd
trigger1 = time <= 36 && time%3 = 0
x = -4+8*(time%6 = 3)

[State 9125, 2.6]
type = playsnd
trigger1 = time = 0
value = 3,11
channel = 3

[State 1005, Frosty color]
type = palFX
trigger1 = time = 0
add = 52,92,107	
color = 0
time = 9999

[State 9125, 0.3]
type = changeanim
trigger1 = !selfanimexist(21243)
value = 21238
elem = 3

[State 9125, 0.3]
type = changeanim
trigger1 = selfanimexist(21243)
value = 21243
elem = 2

[State 9125, 0.3]
type = angledraw
trigger1 = time > 100
value = (time-100)+(time-120)*(time>120)+(time-130)*(time>130)

[State 9125, 0.3]
type = width
trigger1 = time > 100; && backedgedist > 70
edge = 20,20+(time-100)

[State 9125, 0.3]
type = varset
trigger1 = time = 145
v = 26
value = 1

[State 9125, 2.6]
type = lifeadd
trigger1 = time = 146
value = -9999

[State 9100, NoBGM]
type = AssertSpecial
trigger1 = 1
flag = nokoslow

[State 9125, 2]
type = posadd
trigger1 = anim = 21243 && time = 0
x = -12

[State 9125, 2]
type = posadd
trigger1 = time = 146
x = -70

[State 9125, 2]
type = envcolor
trigger1 = time = 146
value = 255,255,255
time = 4

[State 9125, 2]
type = Selfstate
trigger1 = time = 146
value = 5110


;---------------stones

; big stone
[Statedef 3010]
type    = S
movetype= I
physics = N
ctrl = 0
velset = 0,0
anim = 3010
sprpriority = 2

[State 9125, 2]
type = Selfstate
trigger1 = time = 0
value = 3013

; medium stone
[Statedef 3011]
type    = S
movetype= I
physics = N
ctrl = 0
velset = 0,0
anim = 3011
sprpriority = 2

[State 9125, 2]
type = Selfstate
trigger1 = time = 0
value = 3013

; small stone
[Statedef 3012]
type    = S
movetype= I
physics = N
ctrl = 0
velset = 0,0
anim = 3012
sprpriority = 2

[State 9125, 2]
type = Selfstate
trigger1 = time = 0
value = 3013

; stone flies
[Statedef 3013]
type    = S
movetype= I
physics = N

[State 9125, 2]
type = veladd
trigger1 = time = 0
x = 0.2 + 0.3*(random%7)
y = -5-0.5*(random%13) +2*(parent,stateno = [3014,3016])


[State 9125, 2]
type = veladd
trigger1 = time > 0
y = 0.4

[State 9125, 2]
type = Selfstate
trigger1 = pos y > root,var(57) && vel y > 0 && anim = 3010
value = 3014

[State 9125, 2]
type = Selfstate
trigger1 = pos y > root,var(57) && vel y > 0 && anim = 3011 && random%3 = 0
value = 3015

[State 9125, 2]
type = Selfstate
trigger1 = pos y > root,var(57) && vel y > 0
value = 3016

[Statedef 3014]; big crashes
type    = S
movetype= I
physics = N
velset = 0,0
anim = 888

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1010
scale = 1,0.4
bindtime = 1
sprpriority = 1
ownpal = 1
persistent = 0

[State 9125, 2.6]
type = playsnd
trigger1 = time = 0
value = 20,11

[State 9125, 2]
type = posset
trigger1 = time = 0
y = root,var(57)

[State 9125, 2]
type = helper
trigger1 = time = 1
stateno = 3011
pos = 0,-2

[State 9125, 2]
type = helper
trigger1 = time = 2
stateno = 3011
pos = 0,-3
facing = -1

[State 9125, 2]
type = helper
trigger1 = time = 3
stateno = 3012
pos = 0,-3
facing = 1-2*(random%2)

[State 9125, 2]
type = destroyself
trigger1 = time = 4

[Statedef 3015]; medium crashes
type    = S
movetype= I
physics = N
velset = 0,0
anim = 888

[State 9125, 2.6]
type = playsnd
trigger1 = time = 0
value = 20,12

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1010
scale = 0.5,0.4
bindtime = 1
sprpriority = 1
ownpal = 1
persistent = 0

[State 9125, 2]
type = posset
trigger1 = time = 0
y = root,var(57)

[State 9125, 2]
type = helper
trigger1 = time = 1
stateno = 3012
pos = 0,-2

[State 9125, 2]
type = helper
trigger1 = time = 2
stateno = 3012
pos = 0,-3
facing = -1

[State 9125, 2]
type = helper
trigger1 = time = 3
stateno = 3012
pos = 0,-3
facing = 1-2*(random%2)

[State 9125, 2]
type = destroyself
trigger1 = time = 4

[Statedef 3016]; falls
type    = S
movetype= I
physics = N

[State 9125, 2.6]
type = playsnd
trigger1 = time = 0
value = f5,320

[State 9125, 2.6]
type = playsnd
trigger1 = time = 0 && random%2 = 0
value = 20,12-random%2

[State 9125, 2]
type = velmul
trigger1 = time = 0
y = -0.67

[State 9125, 2]
type = veladd
trigger1 = time > 0
y = 0.4

[State 9125, 2]
type = Selfstate
trigger1 = time > 0 && pos y > root,var(57) && vel y > 0
value = 3017

[Statedef 3017]; finally falls
type    = S
movetype= I
physics = N
velset = 0,0

[State 9125, 2.6]
type = playsnd
trigger1 = time = 0 && random%4 = 0
value = 20,12-random%2

[State 9125, 2.6]
type = playsnd
trigger1 = time = 0
value = f5,320

[State 9125, 2]
type = changeanim
trigger1 = 1
value = anim
elem = animelemno(0)

[State 9125, 2]
type = posset
trigger1 = time = 0
y = root,var(57) +random%4-random%4

[State 9125, 2]
type = assertspecial
trigger1 = 1
flag = noshadow

;==================================


;---------------------------------------;
;	-	 Fatality 2	 -	;
;--------------Eisbrecher---------------;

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

[State 430, 31]
type = changeanim
trigger1 = Time = 30
value = 3100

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
p1stateno = 3101
p2stateno = 3102
hitsound   = -1
sprpriority = 0
p2sprpriority = 2
p2facing = -1




[State 200, 7]
type = selfstate
trigger1 = time = 250
value = 0
ctrl = 1

[Statedef 3101]; rise p2
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 3101
sprpriority = 0

[State 430, 31]
type = playsnd
trigger1 = animelem = 2
value = f5,141

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 20, 15
volumescale = 200

[State 9130, SetFatal]
type = targetbind
trigger1 = anim = 3101 && animelemno(0) = 2
pos = 64, -8

[State 9130, SetFatal]
type = targetbind
trigger1 = anim = 3101 && animelemno(0) = 3
pos = 86, -66

[State 9130, SetFatal]
type = targetbind
trigger1 = anim = 3101 && animelemno(0) = 4
pos = 70, -140

[State 0, Explod]
type = Explod
trigger1 = anim = 3101 && animelemno(0) = 4
anim = 499
pos = 0,-145
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 0.2*(random%7-random%7),-2
accel = 0,0.01
random = 120,12
scale = 1,0.6
sprpriority = 3-2*(random%2)
ownpal = 1
trans = add
alpha = 120,256

[State 430, 31]
type = changestate
trigger1 = time = 60
value = 3103

[Statedef 3102];p2 caught
type    = S
movetype= H
physics = S
velset = 0,0
sprpriority = 2
ctrl = 0

[State 9125, 2.6]
type = playsnd
trigger1 = time = 12
value = 3,12
channel = 3

[State var]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 9125, 0.3]
type = changeanim
trigger1 = time = 8
value = 21238
elem = 2

[State 9125, 0.3]
type = angledraw
trigger1 = time = [8,16)
value = -12

[State 9125, 0.3]
type = angledraw
trigger1 = time = [16,24)
value = 30

[State 9125, 0.3]
type = angledraw
trigger1 = time >= 24
value = 80

[Statedef 3103]; freeze p2
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
sprpriority = 0

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 20,14
volumescale = 90

[State 9130, SetFatal]
type = targetstate
trigger1 = time = 0
value = 3104

[State 9130, SetFatal]
type = targetbind
trigger1 = time = 0
pos = 0, -145

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3103
ID = 303
pos = 0,-145
postype = p1
bindtime = -1
sprpriority = 3
ownpal = 1
shadow = -1,-1,-1

[State 0, Explod]
type = Explod
trigger1 = anim = 3101 && animelemno(0) = 4
anim = 499
pos = 0,-155
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 0.2*(random%7-random%7),-1
accel = 0,0.01
random = 120,12
scale = 1,0.6
sprpriority = 4-3*(random%2)
ownpal = 1
trans = add
alpha = 120,256

[State 0, Ex]
type = changeanim
trigger1 = time = 60
value = 3102

[State 9130, SetFatal]
type = targetbind
trigger1 = time = 60
pos = 0, 0

[State 0, Explod]
type = removeExplod
trigger1 = anim = 3102
ID = 303


[State 430, 31]
type = playsnd
trigger1 = anim = 3102
persistent = 0
value = 20,5
volumescale = 200

[State 430, 31]
type = playsnd
trigger1 = anim = 3102 && animelem = 1
value = 20,9
volumescale = 200


[State 430, 31]
type = playsnd
trigger1 = anim = 3102 && animelem = 2
value = 20,9
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = anim = 3102
anim = 3104
pos = 0,-145
postype = p1
bindtime = 15
vel = 0,8
sprpriority = 2
ownpal = 1
shadow = -1,-1,-1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3102
anim = 1010
pos = -6,-148
postype = p1
bindtime = 1
sprpriority = 0
ownpal = 1
persistent = 0

[State 0, blut]
type = helper
trigger1 = anim = 3102
stateno = 7440
pos = -6,-148
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3102
anim = 3105
pos = 76,random%4
postype = p1
facing = -1
bindtime = 1
sprpriority = 3
ownpal = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3102
anim = 3105
pos = -76,random%4
postype = p1
facing = 1
bindtime = 1
sprpriority = 3
ownpal = 1
persistent = 0

[State 0, Explod]
type = targetstate
trigger1 = anim = 3102
value = 2203
persistent = 0

[State 9125, 2]
type = helper
trigger1 = anim = 3102 && animelemno(0) = [1,2]
stateno = 3012
pos = -6,-148
facing = 1

[State 9125, 2]
type = helper
trigger1 = anim = 3102 && animelemno(0) = [1,2]
stateno = 3012
pos = -6,-148
facing = -1

[State 9125, 2]
type = helper
trigger1 = anim = 3102 && animelemno(0) = 2
stateno = 6907
pos = -6,-148
facing = 1

[State 9125, 2]
type = helper
trigger1 = anim = 3102 && animelemno(0) = 2
stateno = 6907
pos = -6,-148
facing = -1

[State 0, Explod]
type = Envshake
trigger1 = anim = 3102
freq = 90
ampl = 6
time = 60
persistent = 0

[State 430, 31]
type = varset
trigger1 = time = 129
v = 26
value = 1

[State 0, Explod]
type = Explod
trigger1 = time = 130
anim = 180
ID = 3666
bindtime = -1
sprpriority = 0
shadow = -1,-1,-1
persistent = 0

[State 200, 7]
type = selfstate
trigger1 = time = 160
value = 0
ctrl = 1

[Statedef 3104];p2 frozen
type    = S
movetype= H
physics = S
velset = 0,0
anim = 5140
sprpriority = 2
ctrl = 0

[State 430, 31]
type = playsnd
trigger1 = time = 4
value = 3,8
channel = 3

[State 9125, 0.3]
type = angledraw
trigger1 = time = 0
value = 0

[State var]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 9125, 0.3]
type = varset
trigger1 = time = 17
v = 26
value = 1

;==================================


;---------------------------------------;
;	-	 Fatality 3	 -	;
;Oh noes!! it's decapitation again!!11one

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

[State 430, 31]
type = changeanim
trigger1 = Time = 30
value = 3200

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
p2stateno = 3202
hitsound   = 5,141
sprpriority = 2
p2sprpriority = 0
p2facing = 1


[State 9130, SetFatal]
type = targetbind
trigger1 = movecontact
pos = 67, 0

[State 0, Explod]
type = Explod
trigger1 = movecontact = [5,40]
anim = 499
pos = 72,-107
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 0.2*(random%7-random%7),-1
accel = 0,0.01
random = 10,4
scale = 0.8,1
sprpriority = 1-2*(random%2)
ownpal = 1
;trans = add
;alpha = 60,256

[State 430, 31]
type = playsnd
trigger1 = movecontact = 5
value = 20,0

[State 430, 31]
type = playsnd
trigger1 = movecontact = 12
value = 20,13

[State 0, Explod]
type = Explod
trigger1 = movecontact = [5,40]
anim = 499
pos = 72,-107
postype = p1
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 0.2*(random%7-random%7),3
accel = 0,0.01
random = 10,4
scale = 0.8,1
sprpriority = 1-2*(random%2)
ownpal = 1
;trans = add
;alpha = 90,256

[State 200, 7]
type = posadd
triggerall = time%3 = 0
trigger1 = movecontact = [1,36]
x = 2-4*(time%6 = 3)

[State 200, 7]
type = posadd
triggerall = time%3 = 0
trigger1 = movecontact = [120,140]
y = -3+6*(time%6 = 3)

[State 430, 31]
type = playsnd
trigger1 = movecontact = 120
value = f5,16

[State 200, 7]
type = selfstate
trigger1 = movecontact = 140
value = 3201

[Statedef 3201]; remove head
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 3201
sprpriority = 2

[State 200, 7]
type = posset
trigger1 = time = 0
y = var(57)

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 20,9
volumescale = 60

[State 430, 31]
type = playsnd
trigger1 = time = 1
value = f5,17
volumescale = 60

[State 9125, 2]
type = helper
trigger1 = time < 3
stateno = 3012
pos = 0,-110
postype = p2
facing = 1-2*(random%2)

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1010
pos = 0,-110
postype = p2
bindtime = 1
scale = 0.8,0.9
sprpriority = -2
ownpal = 1

[State 9130, SetFatal]
type = targetstate
trigger1 = time = 0
value = 3203

[State 430, 31]
type = veladd
trigger1 = animelem = 2
x = -5

[State 0, Explod]
type = Explod
trigger1 = animelemno(0) = 2
anim = 499
pos = -20,4
postype = p1  ;p2,front,back,left,right
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 1
vel = 0,-2
accel = 0,0.02
random = 80,12
scale = 1,0.6
sprpriority = 4-4*(random%2)
ownpal = 1
trans = add
alpha = 60,256

[State 430, 31]
type = playsnd
trigger1 = animelem = 2
value = 20,2
volumescale = 200

[State 430, 31]
type = playsnd
trigger1 = animelem = 5
value = f5,153

[State 430, 31]
type = veladd
trigger1 = animelemtime(2) > 12 && vel x <= 0
x = 0.2

[State 430, 31]
type = helper
trigger1 = target,stateno = 2203
stateno = 3204
pos = 20,-80
postype = p2
persistent = 0

[State 430, 31]
type = selfstate
trigger1 = time = 105
value = 0
ctrl = 1

[Statedef 3202]; p2 caught, freezes
type    = S
movetype= H
physics = S
velset = 0,0
sprpriority = 0
ctrl = 0

[State 9125, 2.6]
type = playsnd
trigger1 = time = 12
value = 3,0+2*(random%2)
channel = 3

[State 1005, Frosty color]
type = palFX
trigger1 = time = 12 && !selfanimexist(5836)
sinadd = 52,92,107,160	
color = 200
time = 40

[State 1005, Frosty color]
type = palFX
trigger1 = time = 12 && selfanimexist(5836)
sinadd = -55,126,174,190	
color = 200
time = 40

[State 9125, 0.3]
type = changeanim
trigger1 = anim != 5834 && selfanimexist(5836)
value = 5300
elem = 2

[State 9125, 0.3]
type = changeanim
trigger1 = time = 52 && selfanimexist(5836)
value = 5834

[State 1005, Frosty color]
type = palFX
trigger1 = anim != 5834 && time = 52
add = 52,92,107	
color = 0
time = 9999

[State 9125, 0.3]
type = trans
trigger1 = anim != 5834 && time > 52
trans = addalpha
alpha = 200,60

[State var]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 9125, 0.3]
type = changeanim
trigger1 = !selfanimexist(5836) && selfanimexist(21243)
value = 21243
elem = 2

[State 9125, 0.3]
type = changeanim
trigger1 = !selfanimexist(21243)
value = 21238
elem = 3

[State 9125, 0.3]
type = angledraw
trigger1 = anim = 21238
value = -12


[Statedef 3203];p2 lost his head
type    = S
movetype= H
physics = S
velset = 0,0
anim = ifelse(selfanimexist(5836), 5836, 661)
sprpriority = 0
ctrl = 0

[State 9125, 0.3]
type = angledraw
trigger1 = time = 0
value = 0

[State 200, 7]
type = posadd
triggerall = time%3 = 0
trigger1 = time < 24
y = -2+4*(time%6 = 3)

[State 9125, 0.3]
type = changeanim
trigger1 = 1
value = anim

[State 9125, 0.3]
type = trans
trigger1 = anim != 5836
trans = addalpha
alpha = 200,60

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = ifelse(anim = 5836, 5837, 6612)
ID = 303
pos = 47,-136
postype = p2
facing = -1
bindtime = -1
sprpriority = 0
removetime = 16
trans = add
alpha = 200,60

[State 0, Explod]
type = Explod
trigger1 = time = 16
anim = ifelse(anim = 5836, 5837, 6612)
ID = 303
pos = 9,-104
postype = p2
facing = -1
bindtime = -1
sprpriority = 0
removetime = 22
trans = add
alpha = 200,60

[State 0, Explod]
type = Explod
trigger1 = time = 38
anim = ifelse(anim = 5836, 5837, 6612)
ID = 303
pos = -20,-116
postype = p2
bindtime = -1
sprpriority = 0
removetime = 6
trans = add
alpha = 200,60

[State 0, Explod]
type = Explod
trigger1 = time = 44
anim = ifelse(anim = 5836, 5837, 6612)
ID = 303
pos = -37,-118
postype = p2
bindtime = -1
sprpriority = 0
removetime = 4
trans = add
alpha = 200,60

[State 0, Explod]
type = Explod
trigger1 = time = 48
anim = ifelse(anim = 5836, 5837, 6612)
ID = 303
pos = 20,-142
postype = p2
bindtime = -1
sprpriority = 0
removetime = 3
trans = add
alpha = 200,60


[State 0, Explod]
type = Explod
trigger1 = time = 51
anim = ifelse(anim = 5836, 5837, 43051)
ID = 303
pos = 50,-112
postype = p2
vel = 9,1
bindtime = 3
sprpriority = 0
removetime = (p2dist x -50)/9
trans = add
alpha = 200,60

[State 0, Explod]
type = Envcolor
trigger1 = time > 51 && numexplod(303) = 0
value = 255,255,255
time = 4

[State 9125, 0.3]
type = changestate
trigger1 = time > 51 && numexplod(303) = 0
value = 2203

[Statedef 3204]; explosive
type    = S
movetype= A
physics = N
ctrl = 0
velset = 0,0
anim = 888

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = 20,16
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 1011
pos = 6,0
postype = p1
bindtime = 1
sprpriority = 4
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time = 1
anim = 1010
pos = 0,-30
postype = p1
bindtime = 1
sprpriority = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time = 1
anim = 1010
pos = 0,40
postype = p1
bindtime = 1
sprpriority = 0
ownpal = 1

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3202
pos = 0,83
postype = p1
bindtime = 1
sprpriority = 3
ownpal = 1

[State 0, Ex]
type = changeanim
trigger1 = time = 60
value = 3102

[State 9130, SetFatal]
type = targetbind
trigger1 = time = 60
pos = 0, 0


[State 0, Explod]
type = Envshake
trigger1 = time = 0
freq = 90
ampl = 7
time = 40

[State 0, Explod]
type = Envcolor
trigger1 = time = 7 || time = 12
value = 255,255,255
time = 3

[State 9125, 2]
type = helper
trigger1 = time = 4
stateno = 3010
pos = 0,0
facing = 1-2*(random%2)

[State 9125, 2]
type = helper
trigger1 = time = 3
stateno = 3010
pos = 0,-30
facing = 1-2*(random%2)

[State 9125, 2]
type = helper
trigger1 = time = 2
stateno = 3010
pos = 0,30
facing = 1-2*(random%2)

[State 9125, 2]
type = helper
trigger1 = time = 1
stateno = 3010
pos = 0,-60
facing = 1-2*(random%2)

[State 9125, 2]
type = helper
trigger1 = time = 0
stateno = 3010
pos = 0,60
facing = 1-2*(random%2)

[State 9125, 2]
type = helper
trigger1 = 1
stateno = 3011
pos = 0,0
facing = 1-2*(random%2)

[State 9125, 2]
type = helper
trigger1 = 1
stateno = 3012
pos = 0,0
facing = 1-2*(random%2)


[State 200, 7]
type = destroyself
trigger1 = time = 4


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
type = posset
trigger1 = Time = 0
y = var(57)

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
trigger1 = anim = 3700 && animelem = 6
value = 20, 6
volumescale = 70

[State 430, 31]
type = stopsnd
trigger1 = anim = 3700 && animelem = 4
channel = -1

[State 430, 31]
type = playsnd
trigger1 = anim = 3700 && animelem = 4
value = f5, 50
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = anim = 3700 && animelem = 5
anim = 3701
bindtime = -1
scale = const(size.xscale),const(size.yscale)
sprpriority = 1
ownpal = 1
ignorehitpause = 1
removetime = -1
shadow = -1,-1,-1

[State 9130, SetFatal]
type = Varset
trigger1 = anim = 3700 && animelem = 12
V = 26
value = 1

[State 0, Explod]
type = helper
trigger1 = anim = 3700 && animelemtime(12) = 132
stateno = 3702
pos = -6,-109
ownpal = 1

[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = -1
sprpriority = 0
p2stateno = 3701

[State 200, 7]
type = selfstate
trigger1 = time = 300
value = 0
ctrl = 1

[Statedef 3702]
type    = S
movetype= I
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3702
sprpriority = 2

[State 430, 31]
type = playsnd
trigger1 = time = 6
value = 20,17
volumescale = 60

[State 430, 31]
type = veladd
trigger1 = time > 12
y = 0.125

[State 430, 31]
type = changestate
trigger1 = pos y >= root,var(57) && vel y > 0
value = 3703

[Statedef 3703]
type    = S
movetype= I
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3702
sprpriority = 3



[State 430, 31]
type = changeanim
trigger1 = 1
value = 3702

[State 430, 31]
type = playsnd
trigger1 = time = 0
value = f5,32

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
sprpriority = 2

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
type = posset
trigger1 = Time = 0
y = var(57)

[State 430, 31]
type = palfx
trigger1 = Time = 50
add = 12,90,240
color = 0
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 40
add = 8,60,160
color = 90
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 30
add = 4,30,80
color = 160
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
trigger1 = time = 60
value = 300,0
channel = 3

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
trigger1 = animelem = 4
value = f5,52
channel = 1
volumescale = 200
loop = 1

[State 0, Explod]
type = playsnd
trigger1 = animelem = 6
value = 30,1
channel = 3
volumescale = 120

[State 430, 31]
type = playsnd
trigger1 = animelem = 5
value = f5,15

[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = 5,21
p2stateno = 3804
p2facing = 1
envshake.ampl = 6
envshake.time = 22
envshake.freq = 60

[State 2, Upperblood]
type = Helper
trigger1 = movehit
ID = 28
stateno = 31
postype = p1
pos = 45,0
persistent = 0
ignorehitpause = 1


[State 430, 31]
type = targetbind
trigger1 = movehit
pos = 100,0
persistent = 0
ignorehitpause = 1

[State 430, 31]
type = changestate
trigger1 = animtime = 0
value = 3802

[Statedef 3802]
type    = S
movetype= A
physics = N
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3802
sprpriority = 5

[State 430, 31]
type = playsnd
trigger1 = Time = 12
value = 30,2
volumescale = 120

[State 2, Upperblood]
type = Helper
trigger1 = animelem = 2
stateno = 7430
postype = p1
pos = 100,-20

[State 2, Upperblood]
type = Helper
trigger1 = animelem = 3
stateno = 7460
postype = p1
pos = 100,-30

[State 2, Upperblood]
type = Helper
trigger1 = animelem = 2
stateno = 7440
postype = p1
pos = 100,-20

[State 430, 31]
type = targetstate
trigger1 = time = 0
value = 3805

[State 430, 31]
type = targetbind
trigger1 = animelemno(0) = 1
pos = 120,-20

[State 430, 31]
type = targetbind
trigger1 = animelemno(0) = 2
pos = 120,-10

[State 430, 31]
type = targetbind
trigger1 = animelemno(0) = 3
pos = 120,0


[State 430, 31]
type = playsnd
trigger1 = animelem = 2
value = f5,16




[State 200, 7]
type = selfstate
trigger1 = time > 0 && target,stateno != 3805
value = 3803

[Statedef 3803]
type    = S
movetype= I
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
anim = 3803
sprpriority = 5

[State 430, 31]
type = targetbind
trigger1 = time = 0
pos = 120,0

[State ]
type = Helper
trigger1 = time = 0
helpertype = Normal
stateno = 7444
pos = 100, 4
postype = p1
ignorehitpause = 1
ownpal = 1


[State 430, 31]
type = changeanim
trigger1 = time = 42
value = 0

[State 430, 31]
type = palfx
trigger1 = Time = 42
add = 12,90,240
color = 0
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 52
add = 8,60,160
color = 90
time = 10

[State 430, 31]
type = palfx
trigger1 = Time = 62
add = 4,30,80
color = 160
time = 10

[State 430, 31]
type = playsnd
trigger1 = Time = 32
value = f5,51

[State 200, 7]
type = selfstate
trigger1 = time = 72
value = 0
ctrl = 1

[Statedef 3804]
type    = S
movetype= H
physics = N
ctrl = 0
velset = 0,0
anim = 2455
sprpriority = -2
facep2 = 1

[State 430, 31]
type = changeanim
trigger1 = time >= 28
value = anim
elem = animelemno(0)

[State 0, Explod]
type = playsnd
trigger1 = time = 0
value = 4,1
channel = 3


[State 430, 31]
type = playsnd
trigger1 = time = 30
value = f7,0


[State 430, 31]
type = envshake
trigger1 = time = 30
freq = 70
time = 12
ampl = 7


[Statedef 3805]
type    = S
movetype= H
physics = N
juggle  = 2
ctrl = 0
velset = 0,0

[State 0, Explod]
type = turn
trigger1 = time = 0

[State 0, Explod]
type = playsnd
trigger1 = time = 0
value = 4,1
channel = 3

[State 430, 31]
type = changeanim
trigger1 = time%12 = 0
value = 5080

[State 3010, 1]
type = lifeadd
trigger1 = time = 120
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 120
value = 5110


;======================================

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
sprpriority = 2

[State 430, 31]
type = changeanim
trigger1 = Time = 0
value = 3500
elem = animelemno(0)


[State 430, 31]
type = changeanim
trigger1 = Time = 60
value = 3501


[State 430, 31]
type = playsnd
trigger1 = anim = 3501 && animelem = 3
value = 20, 8


[State 10000, open]
type = PlaySnd
trigger1 = anim = 3501 && animelem = 3
value = 20, 6
volumescale = 200

[State 0, Explod]
type = Explod
trigger1 = anim = 3501 && animelemno(0) = 3
anim = 499
pos = 0,-176
postype = p1 
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0.2*(random%6-random%6),-6
random = 30,35
scale = 1,1
sprpriority = 2-4*(random%2)
ownpal = 1
trans = add
alpha = 120,256

[State 0, Explod]
type = Explod
trigger1 = anim = 3501 && animelemno(0) = 3 && time%3 = 0
anim = 3011 + (random%3 > 0)
pos = 0,-186
postype = p1 
facing = 1-2*(random%2)
vfacing = 1-2*(random%2)
bindtime = 3
vel = 0.2*(random%6-random%6),-6
random = 20,25
scale = 1,1
sprpriority = 1-4*(random%2)
ownpal = 1


[State 0, Explod]
type = Explod
trigger1 = anim = 3501 && animelem = 3
anim = 1201
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 3
ownpal = 1
removeongethit = 1
persistent = 0

[State 0, Explod]
type = Explod
trigger1 = anim = 3501 && animelem = 3
anim = 1202
bindtime = -1
scale = const(size.xscale), const(size.yscale)
sprpriority = 1
ownpal = 1
removeongethit = 1
persistent = 0

[State 0, Explod]
type = helper
trigger1 = time > 120
stateno = 3510
pos = 10*(random%7 - random%7),-240
ownpal = 1

[State 3010, 1]
type = HitDef
trigger1 = !movecontact
attr = S, HA
hitflag = MAF
priority = 7
sparkno = -1
hitsound = -1
p2stateno = 3599

[State 10000, open]
type = selfstate
trigger1 = time = 160
value = 3501

[Statedef 3501]
type    = S
movetype= H
physics = S
anim = 888
ctrl = 0
velset = 0,0

[State 0, Explod]
type = Envcolor
trigger1 = time = 0 || time = 12
value = 255,255,255
time = 6

[State 0, Explod]
type = Envshake
trigger1 = time = 7
time = 42
freq = 70
ampl = 7

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 3004
pos = 0,-4
facing = -1
bindtime = 3
sprpriority = 2
ownpal = 1

[State 0, Explod]
type = playsnd
trigger1 = time = 0
value = 3,3
channel = 3

[State 0, Explod]
type = playsnd
trigger1 = time = 0
value = f5,16

[State 0, Explod]
type = playsnd
trigger1 = time = 3 || time = 7
value = f5,21


[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 5723
pos = 30,4
bindtime = 1
scale = const(size.xscale),const(size.yscale)
sprpriority = 0
ownpal = 0
ignorehitpause = 1
removetime = -1

[State 9130, SetFatal]
type = Varset
trigger1 = time = 0
V = 26
value = 1

[State 3010, 1]
type = lifeadd
trigger1 = time = 1
value = -9999

[State 200, 7]
type = selfstate
trigger1 = time = 13
value = 5150

[Statedef 3510]
type    = A
movetype= I
physics = N
anim = 3010+random%3
ctrl = 0

[State 3010, 1]
type = veladd
trigger1 = time = 0
y = 10
x = -0.1+0.1*(random%3)

[State 3010, 1]
type = veladd
trigger1 = time > 0
y = 0.375

[State 9125, 2]
type = destroyself
trigger1 = pos y > root,var(57) -8 && vel y > 0 && anim = 3010

[State 9125, 2]
type = Selfstate
trigger1 = pos y > root,var(57) -8 && vel y > 0 && anim = 3011
value = 3015

[State 9125, 2]
type = Selfstate
trigger1 = pos y > root,var(57) -8 && vel y > 0
value = 3016

[Statedef 3599]
type    = S
movetype= I
physics = S
juggle  = 2
ctrl = 0
velset = 0,0
facep2 = 1

[State 200, 7]
type = varset
trigger1 = 1
v = 4
value = 6

[State 200, 7]
type = changeanim
trigger1 = time = 1 && anim != [180,189]
value = 0

[State 200, 7]
type = screenbound
trigger1 = 1
value = 0
movecamera = 0,0

[State 200, 7]
type = posset
trigger1 = anim = 0
y = var(57)

[State 2, Upperblood]
type = Helper
trigger1 = p2stateno = 3501
stateno = 7441
pos = 0, -12
postype = p2
ignorehitpause = 1
persistent = 0

[State 2, Upperblood]
type = Helper
trigger1 = p2stateno = 3501
stateno = 7444
pos = 0, 4
postype = p2
ignorehitpause = 1
persistent = 0

[State 2, Upperblood]
type = Helper
trigger1 = p2stateno = 3501
stateno = 7460
pos = 0, -30
postype = p2
ignorehitpause = 1

[State 200, 7]
type = selfstate
trigger1 = time = 250
value = 180
ctrl = 1