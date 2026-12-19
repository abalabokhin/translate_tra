// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LIFE4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LIFE4~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11890 /* ~Gwwwaaa... Master? Master, is that you? I can barely see. It has been so long, and I have been so alone. All alone.~ */
  IF ~~ THEN REPLY #11891 /* ~I am not your master. Can you hear me? Do you hear me speaking?~ */ GOTO 2
  IF ~~ THEN REPLY #11892 /* ~Yes, it is the master. Are you all right?~ */ GOTO 2
  IF ~~ THEN REPLY #11893 /* ~I have no wish to speak with you further.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 3.1 4.0
  SAY #11894 /* ~I am so sorry, master! I will never do it again! I serve only you!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Life04Timer","AR0602",5)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #11895 /* ~I did not mean to go into the mistress's room! I knew it was dangerous, so very dangerous, in there! I was not trying to steal anything, truly!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #11896 /* ~I was not trying to steal anything of the mistress's. I would never do that—I am faithful to you always! Why am I here, master? What has happened to me?~ */
  IF ~~ THEN REPLY #11897 /* ~You do not hear me, do you? How very sad what has been done to you.~ */ GOTO 4
  IF ~~ THEN REPLY #11900 /* ~I have no desire to continue to listen to you. Enough.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #11901 /* ~Was I hurt in the mistress's room, master? I can remember nothing. Is the mistress's room truly so deadly? I am sorry, so sorry. I will never do it again, master. Please save me! Please!~ */
  IF ~~ THEN GOTO 1
END
