// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW23.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW23~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #52849 /* ~Welcome to my store, <BROTHERSISTER>. You will find my blades true and sharp. None are better.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #52850 /* ~But remember well that I will not replace anything once it has been exposed to the surface world. Adamantine weapons and armor decay once outside of Lolth's dark embrace.~ */
  IF ~~ THEN REPLY #52854 /* ~Let me see what you offer.~ */ DO ~StartStore("uddrow23",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #52855 /* ~I need nothing at the moment.~ */ GOTO 3
  IF ~~ THEN REPLY #52856 /* ~Is there nothing that can stop such decay?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #52867 /* ~No, and of course we would wish it no other way. It would be a great insult for those of another race to carry drow weapons.~ */
  IF ~~ THEN REPLY #52868 /* ~I see. Show me what you have in stock.~ */ DO ~StartStore("uddrow23",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #52869 /* ~I don't need anything more at the moment.~ */ GOTO 3
  IF ~~ THEN REPLY #52870 /* ~Doesn't that make extended forays to the surface difficult?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1 4.1
  SAY #52873 /* ~Very well. Lolth guard you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #52875 /* ~The drow do not make *extended* forays to the surface. There is nothing above that we need. We only occasionally raid for specific reasons. You should know this.~ */
  IF ~~ THEN REPLY #52877 /* ~Of course. Now, let me see what you have in stock.~ */ DO ~StartStore("uddrow23",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #52878 /* ~Certainly. Thank you, but I should get moving.~ */ GOTO 3
END
