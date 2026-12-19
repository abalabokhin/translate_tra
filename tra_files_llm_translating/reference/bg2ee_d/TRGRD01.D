// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRGRD01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRGRD01~

IF ~!Dead("cefald01")
RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #42765 /* ~There be more than a few problems here in Trademeet, my friend. Best you be wary not to make yourself overly known, if you take my meaning.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #42766 /* ~You're not from here, are you? You'd best be careful, then, my <PRO_LADYLORD>. We've already arrested one druid for being in the wrong place at the wrong time. I'm sure you don't want to be the next one, aye?~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #42770 /* ~I used to hunt some of the forest animals when I was younger. I... I wonder if that's why they're attacking us. Getting revenge and the like.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(3,1)
~ THEN BEGIN 3 // from:
  SAY #42774 /* ~So it was them druids all along... and we'd always gotten along just fine with their grove. I wonder if that sort of thing can happen again?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(3,2)
~ THEN BEGIN 4 // from:
  SAY #42776 /* ~At least now we soldiers can finally relax and get some rest, thanks to you. Do you know what it was like to beat back enraged bears and such at all hours of the night?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)
RandomNum(3,3)
~ THEN BEGIN 5 // from:
  SAY #42778 /* ~Now if only someone could take them Dao and run them out of town, everything in Trademeet would be restored to normal. Heh... an' maybe Waukeen herself would come back too.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(3,1)
~ THEN BEGIN 6 // from:
  SAY #42781 /* ~Ahh, Trademeet is back to the bustling town it's supposed to be. I suppose you're the one to thank, aye?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(3,2)
~ THEN BEGIN 7 // from:
  SAY #42783 /* ~It's always good to talk to a true hero... Trademeet will always be thankful for everything you've done for us. Have you ever thought about joining the militia?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(3,3)
~ THEN BEGIN 8 // from:
  SAY #42787 /* ~Hmph. Those genies were doing nothing but causing problems. It's good to see that they've been dealt with at last. I don't think we could have done it ourselves.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 9 // from:
  SAY #42789 /* ~Be careful, citizen... Trademeet is a place where fair trade has been ordered by Waukeen herself. We don't tolerate cheating here.~ */
  IF ~~ THEN EXIT
END
