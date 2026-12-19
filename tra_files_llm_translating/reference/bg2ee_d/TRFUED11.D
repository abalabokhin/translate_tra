// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFUED11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFUED11~

IF ~  Global("FuedTalk","AR2010",0)
~ THEN BEGIN 0 // from:
  SAY #45223 /* ~*sigh* I suppose this had to happen. Now that things have been restored to normal, the feud begins once again.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #45224 /* ~Those two families have been nothing but problems in this town. I am surprised Lord Logan doesn't order their death... they certainly are asking for it if scenes like this continue!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #45225 /* ~Attention, everyone! There will be no further brawling in this area, or any involved will be arrested! You all know how the Lurraxols and Alibakkars can be, yes?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #45226 /* ~Do not get involved, I warn you! Lord Logan will be informed of this incident immediately! Calm down and return to your business at once!~ */
  IF ~~ THEN DO ~SetGlobal("FuedTalk","AR2010",1)
EscapeArea()~ EXIT
END
