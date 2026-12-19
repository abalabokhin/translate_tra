// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPMAID02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPMAID02~

IF ~GlobalLT("kprevolt","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 0 // from:
  SAY #40160 /* ~Hullo to you, m'<PRO_LADYLORD>. I am Talira, one of the new maids here in your keep. I have heard nothing but good word of you... a good thing, as my last employer was a terrible, terrible man.~ */
  IF ~~ THEN EXIT
END

IF ~Global("kprevolt","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 1 // from:
  SAY #40161 /* ~Hullo, m'<PRO_LADYLORD>. Talira, I be... one of your new maids. I hope that there be no more trouble like them trolls... I had more than enough excitement working for my last lord, a tyrant of a man.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("kprevolt","GLOBAL",0)
GlobalLT("kprevolt","GLOBAL",6)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 2 // from:
  SAY #40162 /* ~A good day t' you, m'<PRO_LADYLORD>. I must say, I do not like the words that the folk here speak of you. It reminds me too much of my last lord, who was a cruel man.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("kprevolt","GLOBAL",5)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 3 // from:
  SAY #40163 /* ~It is I, Talira, one of your maids, m'<PRO_LADYLORD>. People speak ill of you... they say you are a nasty <PRO_MANWOMAN> and a terrible ruler. I am saddened to find myself working for another such distasteful noble.~ */
  IF ~~ THEN EXIT
END

IF ~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 4 // from:
  SAY #40164 /* ~Hullo to you. I be Talira, the new maid here in the keep. I will get to your quarters soon enough, have no worry. The majordomo has given me plenty of other work to busy myself at the moment.~ */
  IF ~~ THEN EXIT
END
