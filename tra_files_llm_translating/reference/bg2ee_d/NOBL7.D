// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBL7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBL7~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7958 /* ~Not your concern?! You have been given due opportunity to show you are one with nature, and you have instead chosen to spurn her when she is in need!~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7964 /* ~If that is your choice, so be it. I will remain here until I can accomplish this task on my own. Perhaps if you change your mind... well, we shall see.~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7965 /* ~Such insolence! How dare you let your duty to nature fall flat! I should...~ */ GOTO 2
  IF ~~ THEN REPLY #7966 /* ~Now, child, it is our duty. If they do not follow, then that is their choice. I request that you stay with them as guide even if they do not follow our tenets.~ */ GOTO 3
  IF ~~ THEN REPLY #7967 /* ~You return as the dusk, though I hope you choose not to bring darkness to this meeting. Have you decided to aid in the cleansing of this druid grove and end the suffering of Trademeet?~ [CERND63] */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7959 /* ~Now, child, they will face the task eventually. A druid must eventually challenge for the title of Great Druid, but not while the druid grove is compromised...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7960 /* ~I have not your patience! <CHARNAME>, do you accept this duty or do you claim it is not your concern? Speak! And be warned that your life is in the balance!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7961 /* ~Very well, it seems I have little choice.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7962 /* ~No, I do not believe your threats.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 7 6 even though they appear after this state */
~True()
~ THEN BEGIN 5 // from:
  SAY #7963 /* ~Nature is better off without your pathetic whining! Here you shall die!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #7968 /* ~I will do what I can, though I do not wish you in my group.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 7 // from:
  SAY #9135 /* ~Then let us visit your estate and see this family you have kept so secret.~ */
  IF ~~ THEN EXIT
END
