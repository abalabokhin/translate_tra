// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFTOW01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFTOW01~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #44768 /* ~You bastards! That be one o' the bloody killer druids! He belongs on the stake, he does! He'll murder us all!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,90)~ EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #44769 /* ~Aye, so ye've saved us from the druids. But there be no food that I can buy to feed me babes on account of them djinn. How about you do something about that?!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #44770 /* ~Aye, so ye're a tough one, stopping forest animals. Hmph. Go and do the same to them bloody djinn in their tents, I dares ya!~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatLT(LastTalkedToBy,13,CHR)~ THEN BEGIN 3 // from:
  SAY #44771 /* ~I'll have nothing to do with yer likes!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,45)~ EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatGT(LastTalkedToBy,12,CHR)~ THEN BEGIN 4 // from:
  SAY #44772 /* ~Ye're a fool, wanderin' about as if nothin' were happening. We be under siege by druids! Go ask th' druid Lord Coprith locked up what happens to fools, aye?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #44773 /* ~So Lord Coprith has labeled ye a blasted hero. Does 'at mean I'm supposed to scrape an' bow now, does it? Hmph. Out of me way, I've got laundry t' do.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 6 // from:
  SAY #44774 /* ~Hmph. Folks're talkin' like they're gonna build a stachew o' you yardapes. You never did nuthin' for me! I still has t' scrape t' feed me babes.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")~ THEN BEGIN 7 // from:
  SAY #44775 /* ~I earn all me money by gatherin' herbs an' sellin' them to the old witch in th' hut by the grove. Now she acts like she don't even knows me. A pox on her!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")~ THEN BEGIN 8 // from:
  SAY #44776 /* ~The witch in the grove who sells potions an' such... suddenly, she don't know me none! An' she never mentioned no kids, but suddenly she's got sons! Old bat.~ */
  IF ~~ THEN EXIT
END
