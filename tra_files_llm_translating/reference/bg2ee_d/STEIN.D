// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STEIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STEIN~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #27101 /* ~Oy now! What... what are you doin' sneakin' up on a fella in the middle o' the bleedin' night, aye?~ */
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)~ THEN REPLY #27102 /* ~That depends. What are you doing here?~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)~ THEN REPLY #27103 /* ~That depends. What are you doing here?~ */ GOTO 3
  IF ~~ THEN REPLY #27104 /* ~You look like you're digging up that grave... what are you, some kind of graverobber?~ */ GOTO 3
  IF ~~ THEN REPLY #27105 /* ~Sorry... didn't mean to bother you.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27106 /* ~Jus' doin' a little business, more like. Fools like to bury excellent valuables with the corpses. They won't miss 'em, ye know? If I don't dig 'em up, someone else will.~ */
  IF ~InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)~ THEN EXTERN ~KELDORJ~ 66
  IF ~!InParty("Keldorn")
InParty("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)~ THEN EXTERN ~ANOMENJ~ 138
  IF ~!InParty("Keldorn")
!InParty("Anomen")~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #27108 /* ~But hey! This here is me own area. Ye want to be joinin' in on your own business, ye have t' be goin' elsewhere, aye?~ */
  IF ~~ THEN REPLY #27109 /* ~Are you mad?! I'll not stand by and watch you dig up graves!~ */ GOTO 5
  IF ~~ THEN REPLY #27110 /* ~Listen, here... you either cough up some money, or I'll report you to the garrison.~ */ GOTO 5
  IF ~~ THEN REPLY #27112 /* ~All right, I'll leave you alone.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.1 0.2
  SAY #27113 /* ~I'm just diggin' up a bit o' buried treasure... hey now. Ye gives me the willies, ye does. Ye're in league with the bleedin' garrison, ye are!~ */
  IF ~~ THEN REPLY #27114 /* ~No, I'm not... but I'll not allow you to commit this sacrilege!~ */ GOTO 5
  IF ~~ THEN REPLY #27115 /* ~That's right! Prepare to meet justice!~ */ GOTO 5
  IF ~~ THEN REPLY #27116 /* ~Calm down, calm down. I've nothing against your activities.~ */ GOTO 6
  IF ~~ THEN REPLY #27117 /* ~Don't get excited; I'm leaving!~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 2.2 3.3
  SAY #27118 /* ~Well, away wi' ye, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.1 3.0 3.1
  SAY #27119 /* ~Oh, is 'at so? Fellas! We gots ourselves trouble!~ */
  IF ~~ THEN DO ~SetGlobal("Attacked","LOCALS",1)
CreateCreatureObject("spmugg",Myself,0,0,0)
CreateCreatureObject("spmugg",Myself,0,0,0)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #27120 /* ~Well... all right. But make a move on, then, or ye'll be regrettin' it mighty soon.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Attacked","LOCALS",1)~ THEN BEGIN 7 // from:
  SAY #27122 /* ~Ah! Fellas! We gots ourselves trouble here!~ */
  IF ~~ THEN DO ~CreateCreatureObject("spmugg",Myself,0,0,0)
CreateCreatureObject("spmugg",Myself,0,0,0)
Enemy()
~ EXIT
END
