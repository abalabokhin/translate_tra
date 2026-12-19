// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BEGGAR2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BEGGAR2~

IF ~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #19560 /* ~Oy now, my palsy leg's actin' up, it is. I can hardly walk, can I?~ */
  IF ~~ THEN GOTO 5
END

IF ~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #19561 /* ~Ooooh, it's goin' t' be a cold winter this year, an' I ha' not even a wee roof over me head.~ */
  IF ~~ THEN GOTO 5
END

IF ~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #19562 /* ~Ach, me stomach is growlin' somethin' fierce. I've had na' but a slight bit o' bread yesterday.~ */
  IF ~~ THEN GOTO 5
END

IF ~RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #19563 /* ~Me kiddies are cryin' for food, they are. It makes me tear jus' t' think of the wee lil ones.~ */
  IF ~~ THEN GOTO 5
END

IF ~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #19564 /* ~Ah, wot I wouldn't give for a bit o' the spirits to wash aways me shivers...~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 0.0 1.0 2.0 3.0 4.0
  SAY #19565 /* ~Aye now, could ye spares a gold coin, me <LADYLORD>?~ */
  IF ~PartyGoldGT(0)
~ THEN REPLY #19605 /* ~I can always spare a coin for one who is suffering.~ */ DO ~TakePartyGold(1)
~ GOTO 6
  IF ~~ THEN REPLY #19606 /* ~I'm sorry, I can spare nothing.~ */ GOTO 7
  IF ~~ THEN REPLY #19607 /* ~A likely story, beggar. Find yourself a more gullible target.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #19608 /* ~Ach, ye're a kind one, ye are. Lathander's praises upon ye.~ */
  IF ~!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Keldorn")~ THEN EXIT
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 136
  IF ~!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 88
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #19609 /* ~Oy, it's th' same all over, ain't it?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #19610 /* ~Ye're a hard, cold fiend, ye are!~ */
  IF ~True()~ THEN EXIT
  IF ~PartyGoldGT(4)
IsValidForPartyDialog("Nalia")~ THEN DO ~TakePartyGold(5)~ EXTERN ~NALIAJ~ 135
  IF ~IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Nalia")
~ THEN EXTERN ~KORGANJ~ 37
END
