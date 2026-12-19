// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLUMM2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLUMM2~

IF ~RandomNum(7,1)~ THEN BEGIN 0 // from:
  SAY #14143 /* ~A friend of mine tells me another guild o' robbers is competin' now with the Shadow Thieves. They can't like that, aye? Must be why crime is so bad now, too.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,2)~ THEN BEGIN 1 // from:
  SAY #14148 /* ~All those clerics that have gone and disappeared are in the bloody circus, that's what I think. They've gone on in and haven't come back out.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,3)~ THEN BEGIN 2 // from:
  SAY #14164 /* ~They went an' arrested me poor cousin Gandel, but he didn't know any magics, I swear.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,4)~ THEN BEGIN 3 // from:
  SAY #14165 /* ~I hears that you can see some right awesome fights at Lehtinan's place. Never seen 'em myself, of course.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,5)~ THEN BEGIN 4 // from:
  SAY #14163 /* ~I picked up a gold layin' right on th' bloody street yesterday. Haven't found the pearl like that in years.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(7,6)~ THEN BEGIN 5 // from:
  SAY #14184 /* ~One o' me babes just doesn't stop her cryin', an' I can't afford th' medicine. *sigh*~ */
  IF ~PartyGoldGT(4)~ THEN REPLY #16103 /* ~I will not abide hearing of ill children who cannot be helped. Here, sir, take 5 gold and buy the child's medicine.~ */ GOTO 8
  IF ~~ THEN REPLY #16104 /* ~I certainly wish I could assist you. Alas, I cannot.~ */ GOTO 7
  IF ~~ THEN REPLY #16105 /* ~A likely story. Begone with you!~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #16106 /* ~Ye're a heartless piece o' bronze, ye are!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #16107 /* ~Ach, don' worry, mate. 'Tis the same for all here in th' slums.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #16108 /* ~Ye're a saint fer sure, me mate. Me wife will sing yer praises, as will I.~ */
  IF ~~ THEN DO ~TakePartyGold(5)~ EXIT
END

IF ~RandomNum(7,7)~ THEN BEGIN 9 // from:
  SAY #16911 /* ~That big ball appeared out o' nowhere a few weeks back! Me gramma's house used t' be there... I wonder if it's still inside.~ */
  IF ~~ THEN EXIT
END
