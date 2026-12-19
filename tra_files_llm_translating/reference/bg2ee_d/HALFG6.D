// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HALFG6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HALFG6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 10 9 8 7 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7897 /* ~But I fear what we will find this time. I will indicate it on your map. We had best make haste lest the nuts fall and grow before we even shake the tree.~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7906 /* ~****** NEED AUTO-LINK~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7907 /* ~Playhouse Deed~ */ GOTO 2
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7908 /* ~Ooo, that'll leave a mark!~ [SSWORD30] */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7909 /* ~Like the seasons that inevitably turn the world, so must I have known that we would meet again. I trust you are here to help investigate the druid grove?~ [CERND62] */ GOTO 4
  IF ~~ THEN REPLY #7910 /* ~It is exactly in these kinds of situations that my mettle is to be truly tested. It is not so much to join the Order as it is to do what I have sworn to do.~ */ GOTO 5
  IF ~~ THEN REPLY #7911 /* ~I must insist that we go to the druid grove and confront the wayward druids there. If we do not, I will be forced to leave your company. The sun dost set, and night shall remove the safety of the light.~ [CERND67] */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7898 /* ~Only if there is benefit for me. Join and lead the way, but I won't risk my neck.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7899 /* ~All druids eventually travel to the grove to challenge for status. You will be affected as well if we fail. The grove is on your map. Let us go quickly.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7900 /* ~Nor should I expect you to. Druids alone should handle these squabbles, but I am thankful for what help you can give. Come, the grove is on your map. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7901 /* ~I will help as best I can, but I do not wish any more traveling companions. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7902 /* ~You adopt his cause but not his company? As you wish, but I will make certain the matter is given due attention in his absence.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7903 /* ~I will mark its location for you on your map. Do hurry. What transpires there will regrettably affect others outside the order. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 7 // from:
  SAY #7904 /* ~~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 8 // from:
  SAY #7905 /* ~Think hard on this! This matter is near and dear my own heart, and it deserves due care and attention!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #7912 /* ~I agree that you are bound by your vows, but the honor of your family and your sister's memory must come first. Saerk must die for what he has done.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~~ THEN BEGIN 10 // from:
  SAY #9298 /* ~Perhaps you should confront Sir William about the matter.~ */
  IF ~~ THEN EXIT
END
