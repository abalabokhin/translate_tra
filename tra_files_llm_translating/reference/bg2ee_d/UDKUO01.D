// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDKUO01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDKUO01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #50768 /* ~Kith! Urdlenglas od flus dlen den! Odg! ODG!~ */
  IF ~~ THEN REPLY #50769 /* ~Hello! I seek passage through this realm of yours!~ */ GOTO 1
  IF ~~ THEN REPLY #50770 /* ~Back, or I will be forced to harm you!~ */ GOTO 1
  IF ~~ THEN REPLY #50771 /* ~That sounded far too hostile for my liking, creature!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #50772 /* ~Klodg do g'ith dal shaog gossath! Geetaaah!~ */
  IF ~~ THEN REPLY #50773 /* ~*sigh* This isn't going to end well, is it?~ */ GOTO 2
  IF ~~ THEN REPLY #50774 /* ~An obvious threat! There's just no talking to some people! ~ */ GOTO 2
  IF ~~ THEN REPLY #50775 /* ~I get the feeling that you wouldn't talk to me even if you could. ~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #50776 /* ~Sekath da glossanda! Odg! Dassa!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
