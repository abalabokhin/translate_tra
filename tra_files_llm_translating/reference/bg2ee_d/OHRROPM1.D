// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRROPM1.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRROPM1~

IF ~  Global("OHR_PAIN_TRIAL","OH4101",0)
~ THEN BEGIN 0 // from:
  SAY #79740 /* ~You stand on the threshold of the Room of Pain. Are you prepared the face the judgment of both light and shadow?~ */
  IF ~~ THEN REPLY #79741 /* ~I am.~ */ GOTO 3
  IF ~~ THEN REPLY #79742 /* ~Er, no. No, I am not.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79743 /* ~Are you prepared to face my judgment?~ */ GOTO 2
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79743 /* ~Are you prepared to face my judgment?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3 3.3
  SAY #79744 /* ~The Twofold take you!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 3.2
  SAY #79744 /* ~The Twofold take you!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #79746 /* ~Leave your weapons, armor, and other belongings here. You'll have no use for them where you're going.~ */
  IF ~~ THEN REPLY #79747 /* ~Very well.~ */ DO ~ActionOverride(Player1,DropInventory())
~ GOTO 4
  IF ~~ THEN REPLY #79748 /* ~Hm. No, I don't think I'll be doing that.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79749 /* ~Leave my things with you? Over my dead body. Or, more accurately, over your dead body.~ */ GOTO 2
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79749 /* ~Leave my things with you? Over my dead body. Or, more accurately, over your dead body.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #79750 /* ~Soon, you will be tempted to renounce the Twofold Goddess. Regardless of your suffering, you must hold on to her truth. Do you understand?~ */
  IF ~~ THEN REPLY #79751 /* ~I do.~ */ GOTO 8
  IF ~~ THEN REPLY #79752 /* ~Not really, and the more I hear, the less I crave understanding. I think I'll just be going now.~ */ GOTO 5
  IF ~~ THEN REPLY #79753 /* ~Do you require understanding, or simply obedience?~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #79754 /* ~I understand. Many have turned away from the Room of Pain, though it is the only path to joining the Twofold Trust.~ */
  IF ~~ THEN GOTO 6
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAADJ~ 590
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #79756 /* ~The Trust could use a <PRO_MANWOMAN> like you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN REPLY #79757 /* ~All right. I'm in.~ */ GOTO 8
  IF ~~ THEN REPLY #79758 /* ~It's going to have to do without one of them for the time being.~ */ EXIT
  IF ~~ THEN REPLY #79759 /* ~I'll have no part in this foolishness.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #79760 /* ~Ideally, both. Though we'll settle for obedience, for the moment.~ */
  IF ~~ THEN REPLY #79761 /* ~All right. If I'm to do this at all, best to get it over with.~ */ GOTO 8
  IF ~~ THEN REPLY #79762 /* ~Ironically, your answer inspires understanding but not obedience. I believe I'll just take my things back and go now.~ */ GOTO 9
  IF ~~ THEN REPLY #79763 /* ~Then you're going to be disappointed.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.0 6.0 7.0
  SAY #79764 /* ~A Twofold blessing upon you. Enter.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_PAIN_TRIAL","OH4101",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #79765 /* ~As you wish.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",99)
~ THEN BEGIN 10 // from:
  SAY #95158 /* ~A strong heart, full of shadow and light, beats within your chest, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",29)
~ THEN BEGIN 11 // from:
  SAY #95159 /* ~Begone from this place, cur.~ */
  IF ~~ THEN EXIT
END
