// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSTYSIC.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSTYSIC~

IF ~~ THEN BEGIN 0 // from:
  SAY #60366 /* ~Если ты так хочешь, мы сделаем, как ты говоришь. За Побережье Меча!~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #60391 /* ~Нам велели пролить кровь магов-освободителей. Что скажете? Убийцы волшебников, за мной!~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",22)
StartCutSceneMode()
StartCutSceneEx("bdcut40c",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #60410 /* ~Ты слышал <PRO_HIMHER>! Пусть земля пропитается кровью волшебников!~ */
  IF ~~ THEN EXTERN ~BDCUVIER~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #60429 /* ~Если среди убитых будут маги, я будут счастлив. Ой, да кого я обманываю? Я уже буду счастлив от того, что мой меч станет влажным от вражеской крови. Вперёд, за Побережье Меча!~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",32)
StartCutSceneMode()
StartCutSceneEx("bdcut40d",TRUE)
~ EXIT
END

IF ~  AreaCheck("bd3000")
!Global("bd_battle","global",0)
~ THEN BEGIN 4 // from:
  SAY #62610 /* ~Я чувствую магию освободителей. Пусть идут! Каэлар ведёт их на гибель.~ */
  IF ~~ THEN EXIT
END
