// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MENDA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MENDA2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20875 /* ~Rapture of the Father~ */
  IF ~~ THEN DO ~GiveItem("misc1c",Player1)
SetGlobal("TalkedToMendas","GLOBAL",4)
~ JOURNAL #22948 /* ~The prophecy of Sekolah

The mad king of the sahuagin is dead, and the rebel prince Villynaty has assumed their throne, thanking me for helping to restore the weakened sahuagin to strength and saving their city. He told me I should take the treasury key on Ixilthetocal's corpse and take whatever I wanted from the treasury as a reward before I go to the Underdark.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20876 /* ~Well then, so be it. The wizard who was arrested with her, though... ye were kept in his dungeon like a rat, eh? Maybe ye's have a question or two. Maybe ye wants to find 'im?~ [GAELEN13] */
  IF ~~ THEN REPLY #20877 /* ~Actually, yes, I would very much like to find that wizard.~ */ GOTO 2
  IF ~~ THEN REPLY #20878 /* ~I would rather know who I am dealing with first.~ */ GOTO 3
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)~ THEN REPLY #20879 /* ~No, I've no interest in the wizard either. Why pester me?~ */ GOTO 4
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)~ THEN REPLY #20880 /* ~Well, bless me for bein' an idiot if I haven't gone and forgotten me manners. My name be Gaelan Bayle. Ye needn't stretch your brain thinkin'—I be sure it's a name ye haven't heard.~ [GAELEN14] */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 7.1
  SAY #20888 /* ~You be a different matter... You be renown enough that someone might be willin' to find this Imoen for ye, or maybe this wizard who held ye. Either way, they both went to the same place.~ [GAELEN15] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 4.1 6.0 7.0
  SAY #20889 /* ~How do you know all of this?~ */
  IF ~~ THEN DO ~ActionOverride(Player1,LeaveAreaLUAPanic("AR2000","",[4747.3515],12))
ActionOverride(Player1,LeaveAreaLUA("AR2000","",[4747.3515],12))
ActionOverride(Player2,LeaveAreaLUA("AR2000","",[4672.3546],12))
ActionOverride(Player3,LeaveAreaLUA("AR2000","",[4614.3561],12))
ActionOverride(Player4,LeaveAreaLUA("AR2000","",[4545.3524],12))
ActionOverride(Player5,LeaveAreaLUA("AR2000","",[4534.3588],12))
ActionOverride(Player6,LeaveAreaLUA("AR2000","",[4473.3586],12))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #20890 /* ~Very well. Tell me what you know.~ */
  IF ~~ THEN REPLY #20894 /* ~Yes, of course I would. Tell me what you know of him.~ */ GOTO 5
  IF ~~ THEN REPLY #20895 /* ~My interests are none of your business. Why are you pestering me?~ */ GOTO 3
  IF ~~ THEN REPLY #20896 /* ~I'd rather know who I'm dealing with first.~ */ GOTO 5
  IF ~~ THEN REPLY #20897 /* ~Coo! I knows very little meself, me <PRO_LADYLORD>. I can, however, link ye up with a group that knows. Or can be findin' out.~ [GAELEN18] */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 1.3 4.0 4.2 6.1 7.2
  SAY #20891 /* ~Why pester me with this? I don't know you, and I'm sure I don't want to.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToMendas","GLOBAL",4)~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.3
  SAY #20892 /* ~As ye wishes. If'n ye be happening to turn into the right person, eh, do be dropping by here and speak to me once again. I be the friendly sort.~ [GAELEN16] */
  IF ~~ THEN REPLY #22153 /* ~No, my <PRO_LADYLORD>, the exact opposite is true! If you are able to retrieve this rod, you must do so!~ */ GOTO 3
  IF ~~ THEN REPLY #22154 /* ~Why? I thought you said the beholder cannot get ahold of this item?~ */ GOTO 5
END

IF ~Global("TalkedToMendas","GLOBAL",4)~ THEN BEGIN 7 // from:
  SAY #20893 /* ~Ah, yes! The fellow who was bein' such a problem for the Cowled Wizards to apprehend, eh? Ye'd be interested in findin' this man, then?~ [GAELEN17] */
  IF ~~ THEN REPLY #20898 /* ~Tasloi Elite Trooper~ */ GOTO 3
  IF ~~ THEN REPLY #20899 /* ~Tasloi Elite Trooper~ */ GOTO 2
  IF ~~ THEN REPLY #20900 /* ~But this be not the best place to hold such a dialogue. I be having a place that would suit far better. It be just a short walk from here.~ [GAELEN19] */ GOTO 5
  IF ~~ THEN REPLY #20902 /* ~Why don't I take you there right now? Unless you have some reason for not wantin' to come along?~ [GAELEN20] */ EXIT
END
