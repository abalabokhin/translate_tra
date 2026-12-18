BEGIN L#DENDJ

CHAIN IF ~Global("L#DendjelionJoined","GLOBAL",0) NumTimesTalkedTo(0)~ THEN L#DENDJ FIRST.00
@0 /* You lookin' for someone? Well, I don't know your face, so I bet whatever business you have in this damn town, it has nothin' to do with me, <RACE>. */
END
IF~~THEN REPLY @1 /* Hmm, aren't you too hairy for a halfling? */ EXTERN L#DENDJ FIRST.01
IF~~THEN REPLY @2 /* I suppose you're right. I should be going. */ EXTERN L#DENDJ FIRST.02

CHAIN IF ~Global("L#DendjelionJoined","GLOBAL",0) NumTimesTalkedToGT(0)~ THEN L#DENDJ FIRST.00B
@3 /* You again? Better tell me if you saw the guy I'm searchin' for - Noon. Bhaal knows how much I want to break that guy's jaw. And then, neck. */
END
IF~~THEN REPLY @4 /* Are you a servant of Bhaal? */ EXTERN L#DENDJ FIRST.07
IF~~THEN REPLY @5 /* That Noon guy must have pinched you in places you didn't want anyone to touch, hmm? */ EXTERN L#DENDJ FIRST.08
IF~~THEN REPLY @6 /* No. I should be going. */ EXTERN L#DENDJ FIRST.02

CHAIN L#DENDJ FIRST.01
@7 /* And aren't you too schmoozish, <RACE>? Talkin' to strangers and makin' comments on whenever they have too little or too much hair on their damn skin? That can get you into trouble, I tell you. */
END
IF~~THEN REPLY @8 /* Now, since we've exchanged pleasantries - I'm <PLAYER1>. */ EXTERN L#DENDJ FIRST.03
IF~~THEN REPLY @9 /* Well, I suppose I should be going. Goodbye. */ EXTERN L#DENDJ FIRST.02

CHAIN L#DENDJ FIRST.03
@10 /* Dendjelion, if you must know. */
END
IF~~THEN REPLY @11 /* That sounds a bit like dand-- */ EXTERN L#DENDJ FIRST.04
IF~~THEN REPLY @12 /* Pleased to meet you, Dendjelion. */ EXTERN L#DENDJ FIRST.05
IF~~THEN REPLY @13 /* Well... I suppose I'll be going now. Goodbye. */ EXTERN L#DENDJ FIRST.02

CHAIN L#DENDJ FIRST.04
@14 /* Call me Dandelion and you're dead. */
EXTERN L#DENDJ FIRST.06

CHAIN L#DENDJ FIRST.05
@15 /* Yeah, right. Looks like it's easy to please you then. */
EXTERN L#DENDJ FIRST.06

CHAIN L#DENDJ FIRST.06
@16 /* Have you, by any chance, met a tall and radiant piece of scum named Noon? I have some business with that knight. A DEATHLY urgent one, if you know what I mean. */
==L#DENDJ @17 /* Let's say I would like him to meet my good friend Bhaal. Do some dancin'. I bet they'll have some nice time. Well, at least one of them. */
END
IF~~THEN REPLY @18 /* Bhaal? You're... a servant of Lord of Murder? */ EXTERN L#DENDJ FIRST.07
IF~~THEN REPLY @19 /* It looks like that Noon guy pinched you in places you didn't want anyone to touch, hmm? */ EXTERN L#DENDJ FIRST.08
IF~~THEN REPLY @20 /* I don't want anything to do with that kind of matter. I should be going. */ EXTERN L#DENDJ FIRST.02

CHAIN L#DENDJ FIRST.07
@21 /* Hah! Damn right, I am. Not the tallest, but one of the most enthusiastic in the region. */
EXTERN L#DENDJ FIRST.09

CHAIN L#DENDJ FIRST.08
@22 /* He tousled the wrong guy. I don't mind havin' some fun, but that guy broke some rules and now I'm goin' to break his bones. */
EXTERN L#DENDJ FIRST.09

CHAIN L#DENDJ FIRST.09
@23 /* Noon attacked my younger brother. Aye, he killed some damn Lliiran, but that Joydancers asked for it. He got drunk, made one joke too many. My brother just lost his beloved dog, Joke - which included some barkin', by the way - got him mad and... I bet you get where I am gettin' with the story. */
==L#DENDJ @24 /* Noon was that Lliiran's older brother. So now, youngsters are stiffs and the whole thing must be settled by big brothers. Only one of us will be left standin' once I find him. And Bhaal will be quite happy knowin' one of his boys killed that Lliiran. */
==L#DENDJ @25 /* Not that I needed any more motivation that I'm already indulged in. */
END
IF~~THEN REPLY @26 /* You know? I like you. Perhaps you'd like to join my group? If we meet that Noon guy, I'll help you get the revenge you deserve. */ EXTERN L#DENDJ FIRST.10
IF~~THEN REPLY @27 /* I don't want to have any part in this fight between you two. I suppose I should be going. Goodbye. */ EXTERN L#DENDJ FIRST.02

CHAIN L#DENDJ FIRST.10
@28 /* Hah! I need no help in breakin' that guy's neck. But... I may as well go with you, hoping we'll find the den he's hiding in. Sounds better than waitin' in that dull town. */
==L#DENDJ @29 /* But remember - I want my share for the killin'. Monster, animals, men. I don't care. Share is a share. */
DO ~SetGlobal("L#DendjelionJoined","GLOBAL",1) JoinParty()~ EXIT

CHAIN L#DENDJ FIRST.02
@30 /* Whatever. Waste no more of my time then. */
EXIT

BEGIN L#DENDJP

CHAIN IF ~Global("L#DendjelionJoined","GLOBAL",1)~ THEN L#DENDJP LEAVE000
@31 /* So? We're done workin' together? */
END
++ @32 /* No, that's some kind of mistake. I'd rather you stay. */ DO ~JoinParty()~ EXIT
+ ~!AreaCheck("AR1006")
!AreaCheck("AR2115")~ + @33 /* I think so. Sorry. If I need your help again, I'll pick you up right here. */ DO ~SetGlobal("L#DendjelionJoined","GLOBAL",0)~ EXIT
+ ~AreaCheck("AR2115")~ + @33 /* I think so. Sorry. If I need your help again, I'll pick you up right here. */ DO ~MoveToPoint([361.387]) SmallWait(1) Face(SW) SetGlobal("L#DendjelionJoined","GLOBAL",0)~ EXIT
+ ~!Global("Master_Quest","GLOBAL",1)
!Global("Master_Quest","GLOBAL",2)
!Global("Master_Quest","GLOBAL",3)
!Global("Master_Quest","GLOBAL",4)
!Global("Master_Quest","GLOBAL",5)
!Global("Master_Quest","GLOBAL",6)
!Global("Master_Quest","GLOBAL",7)
OR(3)
!GlobalGT("Hjollder_Quest","GLOBAL",2)
Global("HOW_COMPLETED","GLOBAL",1)
Global("Exp_Pause","GLOBAL",1)
OR(16)
AreaCheck("AR2100")
AreaCheck("AR2101")
AreaCheck("AR2102")
AreaCheck("AR2103")
AreaCheck("AR2104")
AreaCheck("AR2105")
AreaCheck("AR2106")
AreaCheck("AR2107")
AreaCheck("AR2108")
AreaCheck("AR2109")
AreaCheck("AR2110")
AreaCheck("AR2111")
AreaCheck("AR2112")
AreaCheck("AR2113")
AreaCheck("AR2114")
AreaCheck("AR2116")
Global("AR2100_visited","GLOBAL",1)~ + @34 /* I'll meet you at the Evening Shade. */ DO ~EscapeAreaMove("AR2115",361,387,SW) SetGlobal("L#DendjelionJoined","GLOBAL",0)~ EXIT
+ ~!Global("Master_Quest","GLOBAL",1)
!Global("Master_Quest","GLOBAL",2)
!Global("Master_Quest","GLOBAL",3)
!Global("Master_Quest","GLOBAL",4)
!Global("Master_Quest","GLOBAL",5)
!Global("Master_Quest","GLOBAL",6)
!Global("Master_Quest","GLOBAL",7)
OR(3)
!GlobalGT("Hjollder_Quest","GLOBAL",2)
Global("HOW_COMPLETED","GLOBAL",1)
Global("Exp_Pause","GLOBAL",1)
!AreaCheck("AR2100")
!AreaCheck("AR2101")
!AreaCheck("AR2102")
!AreaCheck("AR2103")
!AreaCheck("AR2104")
!AreaCheck("AR2105")
!AreaCheck("AR2106")
!AreaCheck("AR2107")
!AreaCheck("AR2108")
!AreaCheck("AR2109")
!AreaCheck("AR2110")
!AreaCheck("AR2111")
!AreaCheck("AR2112")
!AreaCheck("AR2113")
!AreaCheck("AR2114")
!AreaCheck("AR2115")
!AreaCheck("AR2116")
Global("AR2100_visited","GLOBAL",1)~ + @35 /* Go back to Kuldahar for now. I'll meet you at the Evening Shade. */ DO ~EscapeAreaMove("AR2115",361,387,SW) SetGlobal("L#DendjelionJoined","GLOBAL",0)~ EXIT

CHAIN IF ~Global("L#DendjelionJoined","GLOBAL",0)~ THEN L#DENDJP REJOIN000
@36 /* You want me back, eh? I know you do. */
END
IF~~THEN REPLY @37 /* Right. I could use some help. */ DO ~SetGlobal("L#DendjelionJoined","GLOBAL",1) JoinParty()~ EXIT
IF~~THEN REPLY @38 /* No, not really. I should be going. */ EXIT

 