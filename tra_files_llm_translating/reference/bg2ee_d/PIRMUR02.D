// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRMUR02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRMUR02~

IF ~~ THEN BEGIN 0 // from:
  SAY #53467 /* ~Hello, Sanik! The Lady Galvena sends her greeting. She dislikes being crossed.~ */
  IF ~~ THEN EXTERN ~PPSANIK~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #53475 /* ~Free? Hardly. The Lady will not brook her property being stolen. You shall pay for your theft.~ */
  IF ~~ THEN EXTERN ~PPSANIK~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #53492 /* ~Hah! A romantic? Perhaps your death will serve some bard well. ~ */
  IF ~~ THEN DO ~EraseJournalEntry(96563)
AddJournalEntry(96563,QUEST_DONE)
AddJournalEntry(96576,QUEST)
StartCutSceneMode()
StartCutScene("cut45a")
~ UNSOLVED_JOURNAL #10933 /* ~Getting inside the asylum

I spoke to Sanik, a merchant who used to supply the asylum with components and provisions. He mentioned that he would not be doing that anymore, as he was leaving town quickly. Before he could tell me of a way inside, a man claiming to be sent by one Lady Galvena killed him.~ */ EXIT
END

IF ~Dead("ppsanik")~ THEN BEGIN 3 // from:
  SAY #56588 /* ~As for you, being friends of Galvena's enemy makes you her enemy too. Die, fools!~ */
  IF ~~ THEN DO ~SetGlobal("AssasinAttacks","GLOBAL",1)
SetGlobal("SpawnAssasin","ar1602",2)
Enemy()~ EXIT
END
