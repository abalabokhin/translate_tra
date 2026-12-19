// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GARJUM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GARJUM~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #34248 /* ~Ah! Run! Hide! There is trouble, I am sure!~ */
  IF ~Gender(Player1,MALE)
~ THEN DO ~TriggerActivation("Tran1200",FALSE)~ EXTERN ~GARKID01~ 19
  IF ~Gender(Player1,FEMALE)
~ THEN DO ~TriggerActivation("Tran1200",FALSE)~ EXTERN ~GARKID02~ 18
END

IF ~~ THEN BEGIN 1 // from:
  SAY #34252 /* ~Bandits! I saw them! Coming! They try not to be seen, but I saw them! Nearly here! Hide and run! ~ */
  IF ~~ THEN REPLY #34253 /* ~Bandits? I'll make short work of them.~ */ GOTO 2
  IF ~~ THEN REPLY #34254 /* ~I wonder what they are up to. I'd better go look.~ */ GOTO 3
  IF ~~ THEN REPLY #34255 /* ~If they are not bothering anyone, they are of no concern.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #34256 /* ~Good and good! Garren away, so no one here to guard the home. I'll go hide in the hills, I think!~ */
  IF ~Gender(Player1,MALE)
~ THEN DO ~EscapeArea()
~ EXTERN ~GARKID01~ 20
  IF ~Gender(Player1,FEMALE)
~ THEN DO ~EscapeArea()~ EXTERN ~GARKID02~ 19
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #34257 /* ~Good and good, because I'm not going near them myself, and there's no one else here to protect the home. I'll go hide in the hills, I think!~ */
  IF ~Gender(Player1,MALE)~ THEN DO ~EscapeArea()~ EXTERN ~GARKID01~ 20
  IF ~Gender(Player1,FEMALE)~ THEN DO ~EscapeArea()~ EXTERN ~GARKID02~ 19
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #34258 /* ~They a concern to me! I'm not going near them again, and nobody else is here to protect. I'll go hide in the hills, I think!~ */
  IF ~Gender(Player1,MALE)
~ THEN DO ~EscapeArea()~ EXTERN ~GARKID01~ 20
  IF ~Gender(Player1,FEMALE)
~ THEN DO ~EscapeArea()~ EXTERN ~GARKID02~ 19
END

IF ~NumTimesTalkedToGT(0)
InPartySlot(LastTalkedToBy,0)
GlobalGT("Kidnap","GLOBAL",0)
GlobalLT("Kidnap","GLOBAL",4)~ THEN BEGIN 5 // from:
  SAY #34350 /* ~They say not to tell Garren, so I don't. This message meant for you. Bandits give it to me and then let me live. It is for you. I'm leaving now.~ */
  IF ~~ THEN DO ~GiveItem("misc6u",Player1)
EscapeArea()~ EXIT
END

IF ~NumTimesTalkedToGT(0)
!InPartySlot(LastTalkedToBy,0)
GlobalGT("Kidnap","GLOBAL",0)
GlobalLT("Kidnap","GLOBAL",4)~ THEN BEGIN 6 // from:
  SAY #61430 /* ~No, no! They tells me to give it to <CHARNAME>! <CHARNAME> only!~ */
  IF ~~ THEN EXIT
END
