// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRPLE03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRPLE03~

IF ~Global("wilfredgone","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #47359 /* ~Hmph. Sorry, my <LADYLORD>... my time is currently purchased up by the boor who claims to have killed a dragon over there. All he does is tell me his stupid story over and OVER. *sigh*~ */
  IF ~~ THEN EXIT
END

IF ~Global("wilfredgone","GLOBAL",1)
Global("annywilfred","LOCALS",0)~ THEN BEGIN 1 // from:
  SAY #47360 /* ~Well, it's about time that moron finally left. He's given me such a headache all I want to do is sleep. I'm taking some time off of this racket.~ */
  IF ~~ THEN DO ~SetGlobal("annywilfred","LOCALS",1)~ EXIT
END

IF ~Global("wilfredgone","GLOBAL",1)
Global("annywilfred","LOCALS",1)
RandomNum(3,1)~ THEN BEGIN 2 // from:
  SAY #47361 /* ~Don't look at me like that. I want to work here. In Trademeet, all employees are treated fairly... That's Waukeen's rule: fair trade. It's good coin for an independent woman, you know.~ */
  IF ~~ THEN EXIT
END

IF ~Global("wilfredgone","GLOBAL",1)
Global("annywilfred","LOCALS",1)
RandomNum(3,2)~ THEN BEGIN 3 // from:
  SAY #47362 /* ~Can't talk. Doin' my nails.~ */
  IF ~~ THEN EXIT
END

IF ~Global("wilfredgone","GLOBAL",1)
Global("annywilfred","LOCALS",1)
RandomNum(3,3)
~ THEN BEGIN 4 // from:
  SAY #47363 /* ~You know, that Wilfred guy wasn't all that bad. At least he tipped good when I pretended to be interested. I'm thinking of taking a vacation in Waterdeep, maybe.~ */
  IF ~~ THEN EXIT
END
