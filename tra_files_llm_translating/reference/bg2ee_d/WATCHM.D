// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WATCHM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WATCHM~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 7 6 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2939 /* ~Ranger-Protector of the Umar Hills

Whether I wish to assume the position or not, Mayor Wainwright has offered me the use of the cabin occupied by Merella, the former ranger-protector of Imnesvale and the area, who is now dead. The cabin lies just west of the village, and I may use it as much or as little as I wish.~ */
  IF ~~ THEN REPLY #2940 /* ~Ranger-Protector of the Umar Hills

I did not ask for the position of ranger-protector, and after refusing to aid a forest spirit named Mairyn, I was stripped of the task and the cabin both. So much for the village's gratitude.~ */ GOTO 3
  IF ~~ THEN REPLY #2941 /* ~You musn't let yourself get so wounded, Aerie. I won't always be around to bandage you, you know.~ [JAHEIR44] */ GOTO 2
  IF ~~ THEN REPLY #2942 /* ~I'm a healer too, Jaheira.~ [AERIE68] */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #2943 /* ~And what good are your spells now? You should be more frugal and not cast them all at once.~ */
  IF ~~ THEN REPLY #2948 /* ~But—~ */ EXIT
  IF ~~ THEN REPLY #2950 /* ~But we can go to the priests and—and they raise us from the dead again, as good as new, can't we?~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #2944 /* ~Y-yes, ma'am.~ */
  IF ~~ THEN REPLY #2949 /* ~Put your silly romantic notions aside, Aerie. This isn't some childish fantasy, nor some grand adventure. Any one of us could die out here at any moment.~ */ GOTO 3
  IF ~~ THEN REPLY #2951 /* ~Sometimes they don't come back! Sometimes some people, no matter how much you love them and no matter what you try to do, get... they get taken away. ~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 2.0
  SAY #2945 /* ~And don't stutter; it doesn't become you.~ */
  IF ~~ THEN DO ~SetGlobal("HostileWatch","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2946 /* ~This... this light makes your hair look really pretty, Jaheira.~ [AERIE53] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2947 /* ~Don't be a fool, it does nothing of the sort.~ [JAHEIR61] */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #6416 /* ~I do not need your charity.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 7 // from:
  SAY #9068 /* ~For all of the good that you have accomplished in Baldur's Gate, you act now like you don't know the meaning of the word. Heed me well: Come back to the side of the righteous, or I shall be forced to call you enemy.~ [MAZZY68] */
  IF ~~ THEN EXIT
END
