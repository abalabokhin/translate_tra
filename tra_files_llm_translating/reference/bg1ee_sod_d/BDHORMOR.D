// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHORMOR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHORMOR~

IF ~~ THEN BEGIN 0 // from:
  SAY #42746 /* ~Так и есть, Баргест. Спасибо. И приветствую вас, благородные и достойные слуги Каэлар.~ [BD42746] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #42747 /* ~Вы знаете, почему мы здесь: чтобы получить благословения богов. Почувствовать, что их божественный свет сияет внутри вас.~ [BD42747] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #42748 /* ~Вы тоже это чувствуете, так ведь? В своих сердцах, в глубине души, знаете, ЗНАЕТЕ, что мы идем праведным путем.~ [BD42748] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #42749 /* ~Путь, который приведет нас в самое темное место. Самыми отвратительными дьяволами, с которыми мы столкнемся, но мы знаем, что ни один дьявол не причинит нам вреда.~ [BD42749] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
ClearAllActions()
SmallWait(10)
DisplayStringHead(Myself,42750)
Wait(1)
SetSequence(SEQ_ATTACK_SLASH)
Wait(2)
SetSequence(SEQ_ATTACK_BACKSLASH)
Wait(2)
SetSequence(SEQ_ATTACK_SLASH)
PlaySound("eff_p60")
ReallyForceSpell(Myself,CLERIC_HOLY_POWER)
Wait(1)
SetGlobal("bd_enlightment_plot","bd2000",4)
Wait(4)
SetCutSceneLite(FALSE)
SmallWait(1)
ActionOverride("bdbarghe",StartDialogNoSet(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #36997 /* ~Пусть свет Каэлар воссияет над тобой.~ [BD36997] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 123
END

IF ~  AreaCheck("bd2000")
~ THEN BEGIN 5 // from:
  SAY #36997 /* ~Пусть свет Каэлар воссияет над тобой.~ [BD36997] */
  IF ~~ THEN EXIT
END
