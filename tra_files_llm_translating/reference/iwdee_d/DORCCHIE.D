// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DORCCHIE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DORCCHIE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1085 /* ~Who you? I am Uligar, Chief of Bleeding Eye. Bow before me and pay tribute!~ */
  IF ~~ THEN REPLY #1086 /* ~Are you serious?~ */ GOTO 1
  IF ~~ THEN REPLY #1087 /* ~Sorry, I don't give tributes to smelly morons.~ */ GOTO 2
  IF ~~ THEN REPLY #1088 /* ~Why should I?~ */ GOTO 1
  IF ~~ THEN REPLY #1089 /* ~I refuse. I will not pay you a tribute, nor bow before you.~ */ GOTO 1
  IF ~  PartyGoldGT(49)
~ THEN REPLY #1090 /* ~Whoa, hold on. There's no reason to be hostile. Here, take my gold. Just don't hurt me.~ */ DO ~TakePartyGold(50)
~ GOTO 4
  IF ~  PartyGoldLT(50)
~ THEN REPLY #1091 /* ~Umm... I really don't have very much gold to give you.~ */ GOTO 5
  IF ~~ THEN REPLY #1092 /* ~Er... I have to be going now. Sorry, no tribute. Farewell.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 0.3
  SAY #1094 /* ~Do not mock Chief of Bleeding Eye! You give tribute now or die!~ */
  IF ~~ THEN REPLY #1095 /* ~Boy, you're stupid. I'm not giving you one copper piece, much less my gold.~ */ GOTO 2
  IF ~~ THEN REPLY #1111 /* ~Sorry, but I'm not going to give you a tribute.~ */ GOTO 2
  IF ~~ THEN REPLY #1112 /* ~How about you shut up before I spill your guts all over the floor?~ */ GOTO 2
  IF ~  CheckStatGT(LastTalkedToBy,13,CHR)
CheckStatGT(LastTalkedToBy,13,INT)
CheckStatGT(LastTalkedToBy,13,STR)
~ THEN REPLY #1113 /* ~Quit threatening me or I'll slice your belly open, remove your intestines, and strangle you with them out on the ice so you can see your reflection before you die. How does that sound?~ */ DO ~IncrementGlobal("Chaotic_Uligar","Global",-1)
IncrementGlobal("Lawful","Global",-1)
~ GOTO 3
  IF ~  CheckStatGT(LastTalkedToBy,13,CHR)
CheckStatGT(LastTalkedToBy,13,INT)
CheckStatLT(LastTalkedToBy,14,STR)
~ THEN REPLY #1114 /* ~Quit threatening me or I'll slice your belly open, remove your intestines, and strangle you with them out on the ice so you can see your reflection before you die. How does that sound?~ */ DO ~IncrementGlobal("Chaotic_Uligar","Global",-1)
IncrementGlobal("Lawful","Global",-1)
~ GOTO 6
  IF ~  PartyGoldGT(49)
~ THEN REPLY #1115 /* ~Okay, okay. Here, take the gold.~ */ DO ~TakePartyGold(50)
~ GOTO 4
  IF ~  PartyGoldLT(50)
~ THEN REPLY #1116 /* ~Hmm. Well, I don't really have much gold to give you.~ */ GOTO 5
  IF ~~ THEN REPLY #1117 /* ~Give tribute or die, eh? Well, it's getting pretty late. I should probably be going. Farewell.~ */ DO ~SetGlobal("ar2004_attack","AR2004",1)
SetGlobal("Map_Group_Hostile1","AR2004",1)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.6 1.0 1.1 1.2
  SAY #1120 /* ~You insult me. Wolves will feed on your flesh tonight.~ */
  IF ~~ THEN REPLY #1121 /* ~We'll see about that.~ */ DO ~SetGlobal("ar2004_attack","AR2004",1)
SetGlobal("Map_Group_Hostile1","AR2004",1)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #1122 /* ~Hrmph. Proud warrior. You are fierce. I let you go. Do not cross me again.~ */
  IF ~~ THEN REPLY #1123 /* ~Likewise. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.4 1.5
  SAY #1124 /* ~You are wise to cower and offer tribute. I let you go now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.5 1.6
  SAY #1125 /* ~You lie. I find the gold on you.~ */
  IF ~~ THEN REPLY #1126 /* ~Uh... er... hold on...~ */ DO ~SetGlobal("ar2004_attack","AR2004",1)
SetGlobal("Map_Group_Hostile1","AR2004",1)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1127 /* ~I'd like to see you try, you ugly bastard.~ */ DO ~SetGlobal("ar2004_attack","AR2004",1)
SetGlobal("Map_Group_Hostile1","AR2004",1)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.4
  SAY #1128 /* ~Ha ha. I laugh. You talk big but are small. I kill you now, find gold later.~ */
  IF ~~ THEN REPLY #1129 /* ~Oh, uh, heh... heh... I was just joking about that whole "intestine strangling" thing.~ */ DO ~SetGlobal("ar2004_attack","AR2004",1)
SetGlobal("Map_Group_Hostile1","AR2004",1)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1131 /* ~Come over here and try it, pigface.~ */ DO ~SetGlobal("ar2004_attack","AR2004",1)
SetGlobal("Map_Group_Hostile1","AR2004",1)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 7 // from:
  SAY #1132 /* ~You dare come here again? I slay you for your... your... Gruumsh damn you! What that word?~ */
  IF ~~ THEN REPLY #1133 /* ~"Insolence"? You *are* stupid, aren't you?~ */ DO ~SetGlobal("ar2004_attack","AR2004",1)
SetGlobal("Map_Group_Hostile1","AR2004",1)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1134 /* ~Sorry. I don't think I'm going to let you do that.~ */ DO ~SetGlobal("ar2004_attack","AR2004",1)
SetGlobal("Map_Group_Hostile1","AR2004",1)
Enemy()
Attack(LastTalkedToBy)
~ EXIT
END
