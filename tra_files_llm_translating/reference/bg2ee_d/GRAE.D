// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GRAE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GRAE~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #28827 /* ~*hissss* You ugly pink little things! Why have you intruded on my land?!~ */
  IF ~~ THEN REPLY #28829 /* ~Because we destroy evil creatures like you!~ */ GOTO 1
  IF ~~ THEN REPLY #28830 /* ~Adventure and profit, troll. What other reason could there be?~ */ GOTO 1
  IF ~Global("Grae","GLOBAL",1)
~ THEN REPLY #28832 /* ~We seek a valuable gong that was sold to you by a fence in Amn... tell us where it is!~ */ GOTO 3
  IF ~~ THEN REPLY #28836 /* ~You can ponder it while you die, troll!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #28837 /* ~*hissss* Then diiiieeee!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #28839 /* ~*hissss* Fools! I will crush you with my magic!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #28841 /* ~*hissss* Never! I shall tell you nothing! I shall crush you with my magic and watch your bodies crumble into dust!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~//Global("DennisJob","GLOBAL",1)
HPLT(Myself,10)
~ THEN BEGIN 4 // from:
  SAY #28843 /* ~*hissss* Wait! *gasp* I... I will tell you where the gong is! Mercy, humans!~ */
  IF ~~ THEN REPLY #28846 /* ~Tell us now, and we'll let you live!~ */ UNSOLVED_JOURNAL #34296 /* ~Recover Dennis's mother's gong

Grae the troll shaman doesn't seem to have the gong, either. She sold it to Drush, an ogre mage who lives in a tower northeast of the troll mound. I just can't wait to find out who HE sold it to.~ */ GOTO 5
  IF ~~ THEN REPLY #28847 /* ~Forget it! Die, troll!~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #28848 /* ~*hissss* The gong... I sold it to Drush... an ogre magi. In the tower to the northeast, beside the house of the witch. He is gone, but said he would return today.~ */
  IF ~~ THEN REPLY #28853 /* ~Very well. You may go, Grae.~ */ DO ~SetGlobal("Drush","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #28855 /* ~You may or may not be telling the truth. Regardless, I cannot let a creature like you live.~ */ DO ~SetGlobal("Drush","GLOBAL",1)~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.1
  SAY #28859 /* ~*hissss* NoooOOooo!~ */
  IF ~~ THEN DO ~DestroyItem("minhp1")
Kill(Myself)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #28861 /* ~*hissss* You are... honorable? I... I must flee!~ */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
EscapeArea()
~ EXIT
END
