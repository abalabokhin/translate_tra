// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAZZY3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAZZY3~

IF ~~ THEN BEGIN 0 // from:
  SAY #24048 /* ~It is done, though the vengeance is empty... Patrick and my companions had to serve in death as slaves to the Shade Lord.~ [MAZZY77] */
  IF ~~ THEN REPLY #24051 /* ~They died with honor regardless of what the Shade Lord did to them afterwards. ~ */ GOTO 3
  IF ~~ THEN REPLY #24052 /* ~Only the finest are meant to survive. These brave companions of yours didn't survive because they were weak.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #24049 /* ~Aye, it would. This altar was once a place of light; so shall it be again. Let us make this a memorial for these fine and noble friends.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 5.1
  SAY #24050 /* ~You've a spiteful soul, <CHARNAME>. I'll go no further in this group. Leave me be. I have important work to accomplish, and I'll not have it soiled with your presence.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 5.0
  SAY #24164 /* ~A truly evil fate. I would that I could honor their restless souls... perhaps it would bring them some measure of peace. They were good people who fought always for justice.~ */
  IF ~~ THEN REPLY #24171 /* ~The god that this altar stood for is long dead. Would it not make a fine memorial to your fallen comrades? We could make an inscription.~ */ EXIT
  IF ~~ THEN REPLY #24172 /* ~There is no time for the dead. We have more important matters to attend to.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #24173 /* ~My lost companions... my boon friends. May your souls rest in peace. I shall always carry your courage and your honor with me. I shall strike down evil in your name! ~ [MAZZY78] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #24174 /* ~It is something that I must do. Those fallen have been my good companions for years. We must offer them respect, or we are no better than the beasts we fight.~ */
  IF ~~ THEN REPLY #24175 /* ~You are correct, Mazzy. I spoke in haste. They died with honor. It is unfitting that their souls should become shadows and exist only to destroy life.~ */ GOTO 3
  IF ~~ THEN REPLY #24176 /* ~The fact that they are dead proves that they had not the strength to deserve life.~ */ GOTO 2
END
