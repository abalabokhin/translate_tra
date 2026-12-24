// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TIAXJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TIAXJ~

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16681 /* ~Что?! Ты, каторжн<PRO_MANWOMAN> без штанов! Великий Тиакс не смирится с тем, что его отвергли! Он возвысится и без твоих неуклюжих поползновений! Это ж надо, предать Великого Тиакса и попытаться помешать ему обрести власть, за это он отвергает тебя в ответ, паршив<PRO_MALEFEMALE>, и изгоняет из своего рабства! Тупица! Вдохни поглубже и наполни свои злополучные легкие соленым воздухом своей же жалкой судьбы!~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #16682 /* ~Да, да, всевидящий Тиакс думает, что ему лучше уйти. Он должен завершить свои хитрые планы и тайно посовещаться с Сириком. Ты, конечно же, встретишься с Великим Тиаксом снова, когда он совершит свое великое восхождение, и как бичеватель рабов и неверных, он укажет тебе твое подлинное место.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("TiaxP")
~ EXIT
END

IF ~  Global("DORN_TIAX","GLOBAL",2)
~ THEN BEGIN 2 // from:
  SAY #28349 /* ~Н-н... Н-НГА-АХ! ТИАКС БОЛЬШЕ НЕ МОЖЕТ ЖДАТЬ! Твоя сила теперь моя, черный страж!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_TIAX","GLOBAL",3)
ClearAllActions()
StartCutSceneMode()
FaceObject("DORN")
Wait(1)
ActionOverride("DORN",FaceObject("TIAX"))
DisplayStringHead("Dorn",28542)
ForceSpellRES("DornTiax","DORN")
Wait(3)
StartDialogNoSet("DORN")
~ EXIT
END

IF ~  Global("DORN_TIAX","GLOBAL",3)
~ THEN BEGIN 3 // from:
  SAY #28350 /* ~Да! ДА! Тиакс украл твою силу, глупый полуорк! Теперь Триакс будет, э-э... а?~ */
  IF ~~ THEN DO ~SetGlobal("DORN_TIAX","GLOBAL",4)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #28351 /* ~Почему я не преисполнен силой?! ТИАКС ПРАВИТ ВСЕМ, КАК ТИАКС МОГ ОШИБИТЬСЯ В СВОИХ ПРИГОТОВЛЕНИЯХ?!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 78
END

IF ~~ THEN BEGIN 5 // from:
  SAY #28352 /* ~Тиакс — мастер розыгрыша! Ты попался на его величайшую шутку! ТИАКС ПРАВИТ ВСЕМ ЮМОРОМ!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 79
END

IF ~~ THEN BEGIN 6 // from:
  SAY #30415 /* ~Тиакс правит всем!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 110
END

IF ~~ THEN BEGIN 7 // from:
  SAY #30562 /* ~Я только сказал, что когда Тиакс будет править...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 161
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30415 /* ~Тиакс правит всем!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 201
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30562 /* ~Я только сказал, что когда Тиакс будет править...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 252
END

IF ~~ THEN BEGIN 10 // from:
  SAY #31924 /* ~Может ты и в пятерке лучших, но Тиакс стоит под номером НОЛЬ!~ */
  IF ~~ THEN EXTERN ~BAELOTH~ 23
END
