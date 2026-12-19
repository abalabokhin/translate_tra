// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SEVPAT05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SEVPAT05~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #47444 /* ~Really, Mencar... is all this necessary? Must you agitate everyone who comes into this bar?~ */
  IF ~~ THEN EXTERN ~SEVPAT01~ 4
END

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~Global("tookBarisinsult","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #47481 /* ~*sigh* I would apologize for my comrades... but they represent a great profit for me and my thiefly abilities. It would be better if you left, I suppose... Mencar is always serious with his threats.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~HPPercentLT(Myself,50)
Global("Hurt","LOCALS",0)
~ THEN BEGIN 2 // from:
  SAY #47482 /* ~That's it. I'm not dying for your simple stupidity, Mencar. Brennan Risling has better things to do than court your arrogant pride...~ */
  IF ~~ THEN DO ~SetGlobal("Hurt","LOCALS",1)
EscapeArea()~ EXIT
END
