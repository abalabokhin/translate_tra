// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPCOOK01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPCOOK01~

IF ~  InPartySlot(LastTalkedToBy,0)
GlobalLT("kprevolt","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #40149 /* ~I be Olma, you cook, my <PRO_LADYLORD>. And might I be saying that I be very proud to be serving you, yes?~ */
  IF ~~ THEN EXIT
END

IF ~  InPartySlot(LastTalkedToBy,0)
Global("kprevolt","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #40150 /* ~I be Olma, you cook. Supper be not ready yet, my <PRO_LADYLORD>. I work hard for you, yes?~ */
  IF ~~ THEN EXIT
END

IF ~  InPartySlot(LastTalkedToBy,0)
GlobalGT("kprevolt","GLOBAL",0)
GlobalLT("kprevolt","GLOBAL",6)~ THEN BEGIN 2 // from:
  SAY #40151 /* ~I be Olma, you cook. I be hired after trolls be taking over, but I think maybe Olma should go. People be angry here at you.~ */
  IF ~~ THEN EXIT
END

IF ~  InPartySlot(LastTalkedToBy,0)
GlobalGT("kprevolt","GLOBAL",5)
~ THEN BEGIN 3 // from:
  SAY #40152 /* ~I cook for you, yes? But I think I be going soon. All people here, they say you not good <PRO_LADYLORD>. They say trolls were better, even. Tsk. It is shame.~ */
  IF ~~ THEN EXIT
END

IF ~  !InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 4 // from:
  SAY #40153 /* ~I be new cook, Olma. I cook only for <PRO_LADYLORD> <CHARNAME>, yes? You wish eating, you be finding kitchen.~ */
  IF ~~ THEN EXIT
END
