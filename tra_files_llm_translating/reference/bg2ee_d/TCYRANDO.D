// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TCYRANDO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TCYRANDO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #27842 /* ~*sigh* I would court the Lady Irlana myself, but I know she would ne'er have an ugly gnome like myself.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #27843 /* ~This foolish boy, Garrick, can barely take instruction... sometimes I think he barely has a thought in his head.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #27844 /* ~My heart goes out to the Lady Irlana... but this is as close a simple gnome such as I can ever hope to come to a noble beauty like her.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
RandomNum(2,1)
Global("Jan","LOCALS",0)
~ THEN BEGIN 3 // from:
  SAY #27845 /* ~I don't know why I dream of having the Lady Irlana for myself. She would never have me.~ */
  IF ~~ THEN DO ~SetGlobal("Jan","LOCALS",1)
~ EXTERN ~JANJ~ 63
END

IF ~~ THEN BEGIN 4 // from:
  SAY #27872 /* ~(I am here to pledge to you the love of a poet and an artist. Take my fragile love, my sweet; hold it in your hands as I gaze upon you admiringly.)~ */
  IF ~~ THEN EXTERN ~GARRICK~ 9
END

IF ~~ THEN BEGIN 5 // from:
  SAY #27878 /* ~(Come with me, my lady, and let me... ow! Damn insects! Wait, fool, don't say that!)~ */
  IF ~~ THEN EXTERN ~GARRICK~ 10
END

IF ~~ THEN BEGIN 6 // from:
  SAY #27888 /* ~(Lady Irlana, I am bedazzled by your beauty and awestruck by your nobility. What I would not do to spend an evening in your arms.)~ */
  IF ~~ THEN EXTERN ~GARRICK~ 14
END

IF ~~ THEN BEGIN 7 // from:
  SAY #27890 /* ~(Arms, fool, arms!)~ */
  IF ~~ THEN EXTERN ~GARRICK~ 15
END

IF ~~ THEN BEGIN 8 // from:
  SAY #27895 /* ~(I can never truly be worthy of a true lady of virtue, my love... I only desire that you see past my faults and give me a chance!)~ */
  IF ~~ THEN EXTERN ~GARRICK~ 17
END

IF ~~ THEN BEGIN 9 // from:
  SAY #27897 /* ~(Oh, get over yourself, boy!)~ */
  IF ~~ THEN EXTERN ~GARRICK~ 18
END

IF ~~ THEN BEGIN 10 // from:
  SAY #27899 /* ~(Doh! Idiot!)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #27902 /* ~Eeek! Discovered! Run for it, boy!~ */
  IF ~~ THEN DO ~ActionOverride("Garrick",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #27904 /* ~Thank you, sir knight. I am most fond of the Lady Irlana... and am pleased that she was able to accept love from a simple gnome such as myself.~ */
  IF ~~ THEN EXTERN ~TIRLANA~ 14
END

IF ~~ THEN BEGIN 13 // from:
  SAY #27907 /* ~Well, he was playing at the wedding until one of the bridesmaids caught his fancy. A headstrong Calishite lass... he's returning to Calimport with her.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXTERN ~TIRLANA~ 15
END
