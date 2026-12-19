// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRSKIN04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRSKIN04~

IF ~Global("tannerplot2","GLOBAL",1)
Global("tirisjob","GLOBAL",0)
Global("tirisrefused","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #44522 /* ~Our boy is in trouble, my <LADYLORD>. Anything you could do to help him would be appreciated, truly.~ */
  IF ~~ THEN EXIT
END

IF ~//Global("tannerplot2","GLOBAL",1)
Global("tirisjob","GLOBAL",0)
Global("tirisrefused","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #44755 /* ~I understand that we are not important people, my <LADYLORD>, but I would ask that you reconsider... Help my boy, if you can.~ */
  IF ~~ THEN EXIT
END

IF ~Global("tirisjob","GLOBAL",1)
!Global("tirisrefused","GLOBAL",1)
GlobalLT("tannerplot2","GLOBAL",4)~ THEN BEGIN 2 // from:
  SAY #44756 /* ~Thank you, my <LADYLORD>... You are very kind to help my son.~ */
  IF ~~ THEN EXIT
END

IF ~Global("tannerplot2","GLOBAL",4)~ THEN BEGIN 3 // from:
  SAY #44757 /* ~It is very strange, my <LADYLORD>... very odd indeed...~ */
  IF ~~ THEN EXTERN ~TRSKIN05~ 12
END

IF ~Global("tannerplot2","GLOBAL",5)~ THEN BEGIN 4 // from:
  SAY #44758 /* ~Thank you, my <LADYLORD>, thank you! You saved my son's love and have made him quite happy! Raissa came here, and the two are off to be married!~ */
  IF ~~ THEN EXTERN ~TRSKIN05~ 14
END

IF ~Global("tannerplot2","GLOBAL",6)~ THEN BEGIN 5 // from:
  SAY #44759 /* ~Tiris has... has gone to Raissa, hasn't he? He's gone to find her?~ */
  IF ~~ THEN EXTERN ~TRSKIN05~ 13
END

IF ~~ THEN BEGIN 6 // from:
  SAY #44761 /* ~She wanted to go for a walk... and they left. And they haven't been back since.~ */
  IF ~~ THEN EXTERN ~TRSKIN05~ 13
END

IF ~~ THEN BEGIN 7 // from:
  SAY #44763 /* ~Th-thank you for all you've done... or tried to do, my <LADYLORD>. I... I am sure you did all you could...~ */
  IF ~~ THEN DO ~EraseJournalEntry(6996)
EraseJournalEntry(7022)
EraseJournalEntry(7023)
EraseJournalEntry(7024)
EraseJournalEntry(7026)
EraseJournalEntry(15731)
EraseJournalEntry(15803)
EraseJournalEntry(15805)
EraseJournalEntry(15965)
EraseJournalEntry(16530)
EraseJournalEntry(22914)
EraseJournalEntry(37194)
ActionOverride("trskin05",EscapeArea())
EscapeArea()
~ SOLVED_JOURNAL #15696 /* ~Helping Tiris in Trademeet

I went back to tell Tiris the good news... that Rejiek was dead and Raissa now safe. Apparently, however, Raissa had already returned and left with Tiris. Tiris's parents report that Raissa was acting "strange," and somehow knew that Tiris was not coming back. Perhaps Raissa was the skin dancer after all... I had no way of knowing. If I see them again, however... I'll know better.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #44766 /* ~And now they are to be married... what wonderful news. Thank you again, my <LADYLORD>. I cannot express my gratitude enough for everything you have done here.~ */
  IF ~~ THEN DO ~EraseJournalEntry(6996)
EraseJournalEntry(7022)
EraseJournalEntry(7023)
EraseJournalEntry(7024)
EraseJournalEntry(7026)
EraseJournalEntry(15731)
EraseJournalEntry(15803)
EraseJournalEntry(15805)
EraseJournalEntry(15965)
EraseJournalEntry(16530)
EraseJournalEntry(22914)
EraseJournalEntry(37194)
ReputationInc(1)
ActionOverride("trskin05",EscapeArea())
EscapeArea()
~ SOLVED_JOURNAL #10108 /* ~Helping Tiris in Trademeet

I returned to Tiris to tell him the good news... that Rejiek Hidesman and the other skin dancer, Darsidian, were finally dead and Raissa was restored... but he had already received it. Raissa and he had left to be married, and his parents were overjoyed. Sometimes things work out, it seems.~ */ EXIT
END
