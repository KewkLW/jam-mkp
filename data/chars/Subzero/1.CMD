[Remap]
c = y
z = b
b = c
y = z

;-| Special Motions |------------------------------------------------------


[Command]
name = "sp1"
command = D,F,a
time = 20
buffer.time = 14

[Command]
name = "sp2"
command = /a,b
time = 7
buffer.time = 7

[Command]
name = "sp2"
command = /b,a
time = 7
buffer.time = 7

[Command]
name = "sp3"
command = D,B,a
time = 20
buffer.time = 14

[Command]
name = "sp4"
command = D,F,x
time = 32
buffer.time = 14

[Command]
name = "sp4f"
command = D,F,B,x
time = 48
buffer.time = 21

[Command]
name = "sp4b"
command = D,B,F,x
time = 48
buffer.time = 21

;-[Finishers]----------------------------------------------------

[Command]
name = "fatal1"
command = B,B,B,B
time = 50

[Command]
name = "fatal1"
command = B,B,D,B,c
time = 50
buffer.time = 7

[Command]
name = "fatal2"
command = F,F,F,F
time = 50

[Command]
name = "fatal2"
command = z,z,c,z,c
time = 50
buffer.time = 7

[Command]
name = "fatal3"
command = D,D,D,D
time = 50

[Command]
name = "fatal3"
command = F,B,D,F,y
time = 50
buffer.time = 7

[Command]
name = "friend"
command = c,c,c
time = 50

[Command]
name = "friend"
command = b,c,c,U
time = 50
buffer.time = 14

[Command]
name = "babality"
command = ~60a
time = 50

[Command]
name = "babality"
command = D,B,B,y
time = 50
buffer.time = 7

[Command]
name = "animality"
command = B,B,F,F
time = 50

[Command]
name = "animality"
command = F,U,U
time = 50
buffer.time = 21

[Command]
name = "mercy"
command = D,D,D,~c
time = 50

[Command]
name = "harakiri"
command = a,a,a,a
time = 50

[Command]
name = "harakiri"
command = D,U,D,U,y
time = 50

[Command]
name = "stage"
command = /$D,x
time = 50

[Command]
name = "stage"
command = B,D,F,F,y
time = 50
buffer.time = 7

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery";Required (do not remove)
command = c+z
time = 1
buffer.time = 12

[Command]
name = "recovery"
command = /c,z
time = 1
buffer.time = 12

[Command]
name = "recovery"
command = /z,c
time = 1
buffer.time = 12

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1
buffer.time = 7

[Command]
name = "down_b"
command = /$D,b
time = 1
buffer.time = 7

[Command]
name = "down_x"
command = /$D,x
time = 1
buffer.time = 7

[Command]
name = "down_y"
command = /$D,y
time = 1
buffer.time = 7

;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "combo a"
command = a
time = 1
buffer.time = 3

[Command]
name = "combo b"
command = b
time = 1
buffer.time = 3

[Command]
name = "combo x"
command = x
time = 1
buffer.time = 3

[Command]
name = "combo y"
command = y
time = 1
buffer.time = 3

[Command]
name = "combo z"
command = z
time = 1
buffer.time = 3

[Command]
name = "start"
command = s
time = 1

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

[Command]
name = "run"  ;Required (do not remove)
command = /c
time = 1

[Command]
name = "blok"  ;Required (do not remove)
command = /z
time = 1

;---------------------------------------------------------------------------
; 2. State entry
; --------------
; Don't remove the following line. It's required by the CMD standard.
[Statedef -1]
;===========================================================================
;-[AI]----------------------------------------
; Var Activators
;-----------------------------------

[State -1, IA]
type = VarSet
v = 50
value = 1
trigger1 = Var(50) != 1
triggerall = enemy,var(17) != 1
trigger1 = AIlevel > 0

[State -3, can not see]
type = varset
trigger1 = var(50) = 1 && AILevel = 0
v = 50
value = 0
ignorehitpause = 1
persistent = 1

[State -1, stage]
type = selfstate
triggerall = roundstate = 2
triggerall = statetype = S || statetype = C
triggerall = ctrl || stateno = 10
triggerall = p2bodydist x < 10 && p2stateno = 9010 && numhelper(6969) > 0
trigger1 = var(50) = 0 && command = "stage"
trigger2 = var(50) = 1 && random%30 < AILevel&& AILevel > 1+random%2
trigger2 = time > 21-AILevel
value = 4000

; Stand Block
[State -1, Block]
type = ChangeState
value = 120
triggerall = command = "blok"
triggerall = ctrl && stateno != 180
trigger1 = statetype = S
trigger2 = statetype = C && stateno != 10
triggerall = stateno != [120,140]
triggerall = Var(50) != 1


;correr
[State -1, RunMk]
type = ChangeState
value = 107
trigger1 = command = "run"
trigger1 = command = "holdfwd"
trigger1 = command != "holddown"
trigger1 = command != "holdup"
trigger2 = stateno = [200,201] 
trigger3 = stateno = [220,221] 
triggerall = var(47) > 0
triggerall = var(50) = 0
triggerall = stateno != 107 && stateno != 10 && stateno != 180
triggerall = statetype = S
triggerall = ctrl

;---------------------------------------;
;	-	 specials	 -	;
;---------------------------------------;

[State -1, frozen]; dunno wut 2 duh
type = ChangeState
value = ifelse(p2dist x < 60, (2001-1571*(p2statetype = A)+100*(p2statetype = C)),107)
trigger1 = var(50) = 1 && random%12 < AILevel
triggerall = statetype = S
triggerall = ctrl = 1 || (stateno = 40 && time < 4) || stateno = 6
triggerall = p2stateno = 12001
triggerall = roundstate = 2
triggerall = var(47) > 10 && stateno != 107
triggerall = AILevel > 2+random%3 && time > 7-AILevel

[State -1, catch him up]
type = ChangeState
value = 200 +20*(p2bodydist x > 18 ||abs(p2dist y) < 18)
triggerall = var(50) = 1 && p2life > 2
trigger1 = ctrl = 1 || stateno = 107
triggerall = statetype = S
triggerall = p2stateno != 5120 && p2stateno != 12001 && numexplod(1001) = 0
triggerall = roundstate = 2
triggerall = abs(p2dist y) > 5 && abs(p2dist y) < 90 && p2bodydist x < 25 && random%6 < AILevel
triggerall = p2statetype = A && p2movetype = H
triggerall = AILevel > 2+random%3 && time > 7-AILevel

[State -1, freeze]
type = ChangeState
value = 1000
trigger1 = command = "sp1"
triggerall = (statetype = S&&ctrl)||stateno = 10||(stateno = [200,201])||(stateno = [220,221])||stateno = 229||stateno = 111||stateno = 157
triggerall = enemy,var(21) < 2+(movehit = [1,2])||p2stateno = 12001
triggerall = ifelse(numhelper(7003) = 0,1, helper(7003),stateno = 1203&&helper(7003),time > 30)
triggerall = numhelper(1300) = 0
;triggerall = ifelse((movehit && stateno = [200,221]),(numexplod(1001) = 0),1)
triggerall = roundstate = 2
trigger1 = command != "run"
trigger1 = var(50) = 0 || random%6 > AILevel
trigger2 = p2statetype != C&&p2statetype != L&&inguarddist = 0&&p2stateno != 12001&&p2stateno != 1000
trigger2 = (p2stateno != [220,221]) && (p2stateno!= [600,621])
trigger2 = ifelse(p2movetype != H, p2bodydist x > 90, (abs(p2dist y) < 120&&p2bodydist x > 10))||(enemy,moveguarded)
trigger2 = var(50) = 1 && random%21 < AILevel && p2stateno != 40 && enemy,numexplod(118) = 0 && p2stateno != [5070,5120]
trigger2 = p2life > 1 && numhelper(1001) = 0 && prevstateno != 5120 && p2stateno != [5000,5001]
trigger2 = ctrl || AILevel > 2+random%3
trigger2 = var(51) > 0 && random%3 = 0 && enemy,ctrl = 0
trigger2 = time > 14-2*AILevel
trigger2 = p2name != "motaro"
trigger3 = stateno = 111&&time > 11-AILevel&&p2bodydist x > 50 && p2stateno != 12001
trigger3 = (var(11) = 0 && random%8 = 0)||random%90 = 0
trigger4 = stateno = 157&&anim = 0&&random%8 = 0
trigger4 = p2bodydist x > 30&&p2statetype != C&&p2statetype != A
ignorehitpause = 1

[State -1, slide]
type = ChangeState
value = 1100
trigger1 = command = "sp2" && command = "holdback" && command = "blok"
triggerall = (statetype = S&&ctrl)||stateno = 120||(time < 3&&stateno = [130,131])||(stateno = [200,201])||(stateno = [220,221])||stateno = 229||stateno = 111||stateno = 157
;triggerall = enemy,numexplod(118) = 0 || abs(p2dist y) < 30
triggerall = roundstate = 2
trigger1 = command != "run"
trigger1 = var(50) = 0 || random%6 > AILevel
trigger2 = var(50) = 1 && p2dist x > 60 && p2bodydist x < 320 && p2statetype != A && random%14 < AILevel 
trigger2 = (p2stateno != [220,226]) && (p2stateno != [120,159])
trigger2 = (p2stateno = [107,241])||(p2bodydist x > 60&&(p2stateno = [5100,5119]))||enemy,numexplod(1188) > 0
trigger2 = (enemy,numexplod(118) = 0 && p2statetype != L && ctrl) || AILevel > 2+random%3
trigger2 = time > 14-2*AILevel && p2life > 1 && random%3 = 0
trigger3 = stateno = 111&&time > 11-AILevel&&p2bodydist x < 140&&enemy,numhelper(7003) = 0
trigger3 = (var(11) = 0 && random%8 = 0)||random%90 = 0
trigger3 = (p2stateno != [120,159])||random%12 > AILevel
trigger4 = stateno = 157&&(anim = [0,9])&&random%8 = 0
trigger4 = p2bodydist x < 120

[State -1, ice clone]
type = ChangeState
value = 1200
trigger1 = command = "sp3"
triggerall = statetype != L
triggerall = ctrl||(stateno = [10,12])||(stateno = [200,201])||(stateno = [220,221])||stateno = 120||stateno = 140||(stateno = [600,621])||stateno = 229||stateno = 111
triggerall = numhelper(7003) = 0 && numhelper(1300) = 0 && p2stateno != 12001
triggerall = numexplod(1992) = 0
triggerall = roundstate = 2
trigger1 = var(50) = 0 || random%6 > AILevel
trigger2 = var(50) = 1 && random%21 < AILevel
trigger2 = p2bodydist x > 17 && p2bodydist x < 76 && abs(p2dist y) < 40 && p2life > 1
trigger2 = p2movetype = A ||(p2statetype = A && enemy,vel x > 0)|| p2stateno = 107 || inguarddist
trigger2 = ctrl || AILevel > 2+random%3
trigger2 = time > 14-2*AILevel && random%3 > 0
trigger3 = stateno = 111&&time > 11-AILevel&&(p2bodydist x = [30,120])
trigger3 = (var(11) = 0 && random%8 = 0)||random%90 = 0
ignorehitpause = 1

[State -1, ice shower]
type = ChangeState
value = 1300
trigger1 = command = "sp4" && command != "sp4f" && command != "sp4b"
triggerall = (statetype = S&&ctrl)||stateno = 10||(stateno = [200,201])||(stateno = [220,221])||stateno = 229||stateno = 111
triggerall = ifelse(numhelper(7003) = 0,1, helper(7003),stateno = 1203&&helper(7003),time > 30)
triggerall = numhelper(1300) = 0
triggerall = roundstate = 2
trigger1 = command != "run"
trigger1 = var(50) = 0 || random%6 > AILevel
trigger2 = p2statetype != A && inguarddist = 0 && p2stateno != 12001
trigger2 = (p2stateno != [120,159]) && (p2stateno!= [600,621])
trigger2 = p2bodydist x > 180 || (p2bodydist x > 100 && p2movetype = A)
trigger2 = var(50) = 1 && random%14 < AILevel
trigger2 = p2life > 1 && numhelper(1001) = 0
trigger2 = time > 14-2*AILevel && random%3 = 0
trigger2 = p2name != "motaro"
trigger3 = stateno = 111&&time > 11-AILevel&&p2bodydist x > 60&&p2stateno != 12001
trigger3 = (p2stateno != [120,159])||random%12 > AILevel
trigger3 = (var(11) = 0 && random%8 = 0)||random%90 = 0

[State -1, ice shower a]
type = ChangeState
value = 1310
trigger1 = command = "sp4f"
triggerall = statetype = S||statetype = C
triggerall = ctrl||stateno = 10
triggerall = numhelper(7003) = 0 && numhelper(1300) = 0
;triggerall = enemy,numexplod(118) = 0
triggerall = roundstate = 2
trigger1 = command != "run"
trigger1 = var(50) = 0 || random%6 > AILevel


[State -1, ice shower b]
type = ChangeState
value = 1320
trigger1 = command = "sp4b"
triggerall = statetype = S||statetype = C
triggerall = ctrl||stateno = 10
triggerall = numhelper(7003) = 0 && numhelper(1300) = 0
;triggerall = enemy,numexplod(118) = 0
triggerall = roundstate = 2
trigger1 = command != "run"
trigger1 = var(50) = 0 || random%6 > AILevel

[State -1, ice shower c]
type = ChangeState
value = 1310 +10*(enemy,vel x < 0)
triggerall = enemy,vel x != 0 && p2bodydist x > 90
triggerall = p2stateno = 107 || p2stateno = 50 || p2stateno = [600,621]
triggerall = statetype = S
triggerall = ctrl = 1
triggerall = numhelper(7003) = 0 && numhelper(1300) = 0
;triggerall = enemy,numexplod(118) = 0
triggerall = roundstate = 2
trigger1 = var(50) = 1 && random%21 < AILevel
trigger1 = AILevel > 2+random%3
trigger1 = time > 14-2*AILevel

;---------------------------------------;
;	-	 Fatalities!!!	 -	;
;---------------------------------------;

[State -1,mercy]
type = ChangeState
value = 3997
triggerall = ctrl = 1||stateno = [10,12]
triggerall = RoundNo >= 3
triggerall = numexplod(3800) = 0
triggerall = p2stateno = 9010
triggerall = statetype = S || statetype = C
trigger1 = command = "mercy"
triggerall = p2bodydist X >= 100
trigger2 = enemy,time > 60
trigger2 = var(50) = 1 && random%21 < AILevel&& AILevel > 1+random%2
trigger2 = random + 600 < life || random%6 > AILevel

;---------------------------------------;
;	-	 Fatality 1	 -	;
;---------------------------------------;

[State -1,fatal]
type = ChangeState
value = 3000
triggerall = p2bodydist X = [80,140]
trigger1 = command = "fatal1"
triggerall = p2stateno = 9010
triggerall = statetype = S || statetype = C
triggerall = ctrl = 1 || stateno = 10
trigger1 = var(50) = 0
trigger2 = enemy,time > 60
trigger2 = var(50) = 1 && random%50 < AILevel&& AILevel > 1+random%2


;---------------------------------------;
;	-	 Fatality 2	 -	;
;---------------------------------------;

[State -1,fatal]
type = ChangeState
value = 3100
triggerall = p2bodydist X < 10
trigger1 = command = "fatal2"
triggerall = p2stateno = 9010
triggerall = statetype = S
triggerall = ctrl = 1||stateno = [120,140]
trigger1 = var(50) = 0
trigger2 = enemy,time > 60
trigger2 = var(50) = 1 && random%30 < AILevel&& AILevel > 1+random%2

;---------------------------------------;
;	-	 Fatality 3	 -	;
;---------------------------------------;

[State -1,fatal]
type = ChangeState
value = 3200
triggerall = p2bodydist X < 60 && backedgedist > 60
trigger1 = command = "fatal3"
triggerall = p2stateno = 9010
triggerall = (statetype = S&&ctrl)||(stateno = [10,12])
trigger1 = command != "run"
trigger1 = var(50) = 0
trigger2 = enemy,time > 60
trigger2 = var(50) = 1 && random%50 < AILevel && AILevel > 1+random%2

;---------------------------------------;
;	-BABALITY, Mazafaka!	 -	;
;---------------------------------------;

[State -1,fatal]
type = ChangeState
value = 3600
triggerall = p2bodydist X = (0,300]
trigger1 = var(50) = 0 && command = "babality"
triggerall = p2stateno = 9010
triggerall = statetype = S || statetype = C
triggerall = ctrl = 1 || stateno = 10
trigger2 = enemy,time > 90
trigger2 = var(50) = 1 && random%76 < AILevel && gametime%2 = 0&& AILevel > 1+random%2

;---------------------------------------;
;	-	 Friendship?	 -	;
;---------------------------------------;
[State -1, f]
type = ChangeState
value = 3700
triggerall = p2bodydist X = (0,300]
trigger1 = var(50) = 0 && command = "friend"
triggerall = p2stateno = 9010
triggerall = (statetype = S&&ctrl)||stateno = 40||stateno = 225
;triggerall = var(54) = 0; never blocked
trigger2 = enemy,time > 90
trigger2 = var(50) = 1 && random%76 < AILevel && gametime%2 = 0&& AILevel > 1+random%2

;---------------------------------------;
;	-	 Animality	 -	;
;---------------------------------------;
[State -1, a scorpion]
type = ChangeState
value = 3800
triggerall = p2bodydist X < 90
trigger1 = command = "animality"
triggerall = numexplod(3800) = 1
triggerall = p2stateno = 9010
triggerall = (statetype = S && ctrl)||stateno = 52||stateno = 40||(stateno = [120,159])
trigger1 = var(50) = 0
trigger2 = enemy,time > 60
trigger2 = var(50) = 1 && random%28 < AILevel&& AILevel > 1+random%2

;-------------------------------------------------------

[State -1, hari kiri]
type = selfState
value = 3500
trigger1 = command = "harakiri"
triggerall = stateno = 9010
triggerall = p2stateno != [3000,4999]
triggerall = enemy,var(4) = 0
trigger1 = var(50) = 0
trigger2 = time > 180-5*(AILevel) && random%3 = 0 && abs(p2dist x) > 90
trigger2 = var(50) = 1 && random%60 < AILevel && AILevel > 2+random%3
;=================================================

;roundhouse
[State -1]
type = Changestate
value = 240
triggerall = command = "y"
triggerall = command = "holdback"
trigger1 = statetype = S
trigger1 = ctrl = 1 && stateno != 180

; THROW

[State -1, 90932]
type = selfState
value = 24
triggerall = p2bodydist X <= 1 && backedgebodydist > 30
triggerall = command = "a"
trigger1 = ctrl = 1
triggerall = p2statetype != A && p2statetype != L
triggerall = statetype = S 
triggerall = enemy,numexplod(24) = 0

;-----------------------------------------;
;	- KOMBOS -	;
;-----------------------------------------;
[State -1, 3]
type = ChangeState
value = 2001
triggerall = p2dist X <= 60
trigger1 = command = "x"
trigger1 = var(50) = 0 || random%6 > AILevel
triggerall = statetype = S
triggerall = ctrl || stateno = 107
triggerall = p2statetype != A
trigger2 = var(50) = 1
trigger2 = random%20 < AILevel && p2statetype = S
trigger2 = p2life > 2 || (p2stateno = 9010 && enemy,time > 30 && random%30 < AILevel&& AILevel > 1+random%2)
trigger2 = p2stateno != 120
trigger2 = time > 7-AILevel && random%3 > 0
trigger2 = (p2stateno != [120,159])||enemy,backedgebodydist > 10
trigger3 = stateno = 111&& random%7 = 0
trigger4 = stateno = 157&& random%7 = 0 && p2statetype != C && anim = 0
triggerall = roundstate = 2

;-------------------------------------------------------;
; - Primer HIT de Kombo de Patadas - ;
;-------------------------------------------------------;
[State -1, 2]
type = ChangeState
value = 2101
triggerall = p2dist X <= 60
trigger1 = command = "y" || command = "b"
trigger1 = var(50) = 0 || random%6 > AILevel
triggerall = statetype = S 
triggerall = ctrl || stateno = 107
triggerall = p2statetype != A
trigger2 = random%2 = 0 || p2statetype = C
trigger2 = var(50) = 1 && (p2movetype != A || p2stateno = [200,420])
trigger2 = random%20 < AILevel
trigger2 = p2life > 2
trigger2 = p2stateno != 120
trigger2 = time > 7-AILevel&& random%3 > 0
trigger2 = (p2stateno != [120,159])||enemy,backedgebodydist > 10
trigger3 = stateno = 111&& random%9 = 0
trigger4 = stateno = 157&& random%9 = 0 && anim = 0
triggerall = roundstate = 2

;---------------------------------------;

;Sweep
[State -1]
type = Changestate
value = 245
trigger1 = command = "b"
trigger1 = command = "holdback"
trigger1 = statetype = S && p2dist x > 60
trigger1 = ctrl = 1 && stateno != 180

[State -1, Duck LK]
type = ChangeState
value = 400
triggerall = command = "down_b"
;triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1

[State -1, Duck HK]
type = ChangeState
value = 410
triggerall = command = "down_y"
;triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1

[State -1, Duck LP]
type = ChangeState
value = 420
triggerall = command = "down_a"
;triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1

[State -1, MKUppercut]
type = ChangeState
value = 430
triggerall = command = "down_x"
;triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1


;Jump Kick
[State -1, NKick]
type = ChangeState
value = 600
triggerall = statetype = A
triggerall = ctrl = 1
triggerall = Vel X = 0 
trigger1 = command = "y"
trigger2 = command = "b"


;Jump Punch
[State -1, Punch]
type = ChangeState
value = 610
triggerall = statetype = A
triggerall = ctrl = 1
trigger1 = command = "a"
trigger2 = command = "x"
triggerall = var(50) = 0

;Jump Side kick
[State -1, SideKick]
type = ChangeState
value = 620
triggerall = statetype = A
triggerall = ctrl = 1
triggerall = Vel X != 0 
triggerall = var(50) = 0
trigger1 = command = "y"
trigger2 = command = "b"

;LP
[State -1, Stand SPunch1]
type = ChangeState
value = 220
triggerall = command = "a"
triggerall = command != "holddown"
triggerall = Vel Y = 0 && stateno != 180
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = var(50) = 0 || (p2life > 2 && random%12 > AILevel)

;HP
[State -1, Stand LPunch1]
type = ChangeState
value = 200
triggerall = command = "x"
triggerall = command != "holddown"
triggerall = Vel Y = 0 && stateno != 180
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = var(50) = 0 || (p2life > 2 && random%12 > AILevel)

;High Kick
[State -1]
type = ChangeState
value = 210
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = Vel Y = 0 && stateno != 180
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger1 = var(50) = 0 || (p2life > 2 && random%12 > AILevel)

;Low Kick
[State -1]
type = ChangeState
value = 225
triggerall = command = "b"
triggerall = command != "holddown"
triggerall = Vel Y = 0 && stateno != 180
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger1 = var(50) = 0 || (p2life > 2 && random%12 > AILevel)

;--------AIIIIIIIIII
[State -1, RunMk]
type = ChangeState
value = 107
trigger1 = var(50) = 1 && p2bodydist x > 2 && random%30 < AILevel
triggerall = var(47) > 10 
triggerall = stateno != 107 && enemy,numhelper(7003) = 0 && inguarddist = 0
triggerall = statetype = S
triggerall = ctrl
triggerall = roundstate = 2 && p2stateno != 9010 && p2life > 1
trigger1 = p2movetype = H || (p2stateno = [120,159]) || random%12 > AILevel
triggerall = time > 3-AILevel

[State -1, thhep]
type = selfState
value = 24
triggerall = Var(50) = 1
triggerall = ctrl = 1
triggerall = statetype = S
triggerall = p2bodydist X <= 1 && backedgebodydist > 30
triggerall = roundstate = 2
triggerall = enemy,numexplod(24) = 0
triggerall = random%14 < AILevel
triggerall = p2statetype = S || p2statetype = C || p2stateno = 5120
trigger1 = p2stateno = [0,431] 
trigger2 = p2stateno = 52
trigger3 = p2stateno != 5120 && random%7 = 0
triggerall = time > 3-AILevel

[State -1, sweepdfs]
type = ChangeState
value = 245
triggerall = Var(50) = 1
triggerall = ctrl = 1
triggerall = random%14 < AILevel
triggerall = statetype = S
triggerall = p2dist x > 60 && p2bodydist X <= 70
triggerall = roundstate = 2
triggerall = p2stateno != 245
trigger1 = (p2stateno = [0,120))||(p2stateno = [200,240])||p2stateno = 430
trigger1 = random%7 = 0
trigger2 = p2stateno = 130 && enemy,time > 3
triggerall = time > 3-AILevel

[State -1, sweep defense]
type = ChangeState
value = 40
triggerall = Var(50) = 1
triggerall = ctrl && random%3 > 0
triggerall = random%8 < AILevel
triggerall = statetype = S
trigger1 = p2bodydist X <= 80 && backedgedist > 40
triggerall = roundstate = 2
trigger1 = p2bodydist x > 40
trigger1 = p2stateno = 245
trigger2 = p2bodydist x < 12 && p2stateno = 24

[State -1, sweep defense]
type = ChangeState
value = 400
triggerall = Var(50) = 1
triggerall = ctrl = 1
triggerall = random%8 < AILevel
triggerall = statetype = S || statetype = C
triggerall = p2bodydist X <= 40
triggerall = roundstate = 2 && random%3 > 0
triggerall = p2bodydist x > 10
trigger1 = p2stateno = 245
trigger1 = time > 3-AILevel

[State -1, uuppercut rh]
type = ChangeState
value = 430 - 190*(statetype != C&& random%2 = 0&&p2statetype != C&&p2stateno!= 430)
triggerall = ctrl && random%3 > 0
triggerall = roundstate = 2
triggerall = Var(50) = 1
trigger1 = p2bodydist x >= 0+10*(enemy,vel x > 0)
triggerall = random%8 < AILevel
trigger1 = p2bodydist X <= 20+10*(enemy,vel x > 0)
trigger1 = p2statetype = A
trigger1 = p2movetype != A
trigger1 = abs(p2dist y) > 40 && enemy,vel y > 0
triggerall = statetype = S || statetype = C
trigger2 = p2stateno = 9010 && enemy,time > 60
trigger2 = p2bodydist X <= 10
trigger3 = enemy,moveguarded > 3 || gethitvar(guarded) > 3
trigger3 = p2bodydist X <= 30 && p2statetype != C
trigger4 = p2bodydist x >= 0
trigger4 = p2bodydist X <= 20
trigger4 = enemy,anim = 430
triggerall = time > 3-AILevel

[State -1, blllccl]
type = ChangeState
value = 120
triggerall = Var(50) = 1
trigger1 = p2Movetype = A
trigger1 = p2BodyDist X < 54 + 10*(random%8 < AILevel)
trigger2 = stateno = 5120
trigger2 = p2BodyDist X < 54 + 10*(random%8 < AILevel)
trigger3 = inguarddist
triggerall = p2statetype != C
triggerall = ctrl = 1
triggerall = statetype != A && enemy,p2dist x > 0
triggerall = roundstate = 2 && prevstateno != 120
triggerall = random%8 < AILevel
triggerall = time > 3-AILevel

[State -1, blllccl]
type = ChangeState
value = 131
triggerall = Var(50) = 1
trigger1 = p2stateno = [245,246]
trigger1 = p2BodyDist X < 100 && random%3 > 0
triggerall = ctrl = 1 || stateno = [120,150]
triggerall = hitover
triggerall = statetype = C || statetype = S
triggerall = roundstate = 2
triggerall = random%6 < AILevel
triggerall = time > 3-AILevel
anim = 10+111*(stateno != 130)

[State -1, AI Jump Kick]
type = ChangeState
value = 620 -ifelse(vel x = 0, 10+10*(random%2 = 0||random%14 > AILevel), 10*(random%4 > 0&&p2statetype != A))
triggerall = Var(50) = 1
triggerall = statetype = A
triggerall = ctrl = 1
trigger1 =  pos y < var(57)-20 || vel y < 0
triggerall = p2life > 2
triggerall = roundstate = 2
trigger1 = p2dist X > 0 && p2statetype != L
triggerall = p2bodydist X < 70
triggerall = random%8 < AILevel
triggerall = time > 12-AILevel

[State -1, weep]
type = ChangeState
value = 220-20*((ctrl&&random%2 = 0&&p2bodydist x < 10)||(stateno = [200,201])) + 1*(stateno = 200||stateno = 220)
trigger1 = ctrl = 1
trigger2 = (stateno = [200,201]) || (stateno = [220,221])
trigger2 = time > 9 && time < 12
triggerall = Var(50) = 1
triggerall = (p2stateno = [200,241])||(p2stateno = [5000,5001])||p2movetype != A||backedgebodydist < 6
triggerall = statetype = S && p2statetype = S
triggerall = p2bodydist X <= 20
triggerall = ctrl = 1 || movecontact
triggerall = roundstate = 2
triggerall = ifelse(((p2stateno != [200,201])&&(p2stateno != [220,221])), 1, (enemy,time > 10))
triggerall = random%6 < AILevel || movecontact
triggerall = p2bodydist x > 3 && p2life > 1
triggerall = random%8 < AILevel
triggerall = time > 3-AILevel