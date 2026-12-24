// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSERV.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSERV~

IF ~  Global("bd_plot","global",51)
~ THEN BEGIN 0 // from:
  SAY #34118 /* ~Прошу прощения, <PRO_SIRMAAM>... Я слышал звуки...~ */
  IF ~  !Class(Player1,CLERIC_ALL)
!Class(Player1,DRUID_ALL)
OR(2)
!Class(Player1,PALADIN)
Kit(Player1,Blackguard)
~ THEN REPLY #34119 /* ~Мне нужен целитель. Сейчас же!~ */ EXTERN ~BDSCHAEL~ 16
  IF ~~ THEN REPLY #34120 /* ~Убедитесь, что Герцог Белт в безопасности. Быстрее!~ */ EXTERN ~BDSCHAEL~ 15
  IF ~~ THEN REPLY #34121 /* ~Этому есть объяснение. Я и моя компания тому виной. Не стой просто так, отыщи помощь!~ */ EXTERN ~BDSCHAEL~ 15
  IF ~~ THEN REPLY #34122 /* ~Убирайся!~ */ EXTERN ~BDSCHAEL~ 15
END

IF ~~ THEN BEGIN 1 // from:
  SAY #34123 /* ~Будет сделано, капитан Корвин!~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXTERN ~BDSCHAEL~ 17
END

IF ~  Global("bd_plot","global",54)
~ THEN BEGIN 2 // from:
  SAY #35243 /* ~Всё в порядке, <PRO_LADYLORD>? Мне показалось, я слышал голоса.~ */
  IF ~~ THEN REPLY #35244 /* ~Приведи Герцога Энтара. Мне нужно поговорить с ним по поводу его дочери.~ */ GOTO 3
  IF ~~ THEN REPLY #35245 /* ~Всё в порядке. Спасибо.~ */ GOTO 4
  IF ~~ THEN REPLY #35246 /* ~Неужели никто в этом проклятом дворце не может просто дать мне поспать?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #35247 /* ~Я немедленно оповещу его светлость.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
MoveToPoint([670.470])
Wait(1)
CreateCreature("bdentar",[665.580],SW)
ActionOverride("bdentar",MoveToPoint([545.600]))
SmallWait(8)
ActionOverride(Player1,FaceObject("bdentar"))
SmallWait(7)
ActionOverride("bdentar",FaceObject(Player1))
SmallWait(12)
ActionOverride("bdentar",StartDialogNoSet(Player1))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #35248 /* ~Как скажете, <PRO_LADYLORD>.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("bd_plot","global",55)
MoveToPoint([350.519])
FadeToColor([20.0],0)
Wait(1)
DayNight(DAWN_END)
MoveGlobal("bd0100",Player2,[855.400])
MoveGlobal("bd0100",Player3,[790.355])
MoveGlobal("bd0100",Player4,[920.440])
MoveGlobal("bd0100",Player5,[730.310])
MoveGlobal("bd0100",Player6,[980.475])
ActionOverride(Player2,Face(SW))
ActionOverride(Player3,Face(SW))
ActionOverride(Player4,Face(SW))
ActionOverride(Player5,Face(SW))
ActionOverride(Player6,Face(SW))
ApplySpellRES("bdrejuve",Player1)
ApplySpellRES("bdrejuve",Player2)
ApplySpellRES("bdrejuve",Player3)
ApplySpellRES("bdrejuve",Player4)
ApplySpellRES("bdrejuve",Player5)
ApplySpellRES("bdrejuve",Player6)
StartMovie("restinn")
FadeFromColor([20.0],0)
EndCutSceneMode()
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #35249 /* ~Простите меня, <PRO_LADYLORD>. Я сейчас же покину вас.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("bd_plot","global",55)
MoveToPoint([350.519])
FadeToColor([20.0],0)
Wait(1)
DayNight(DAWN_END)
MoveGlobal("bd0100",Player2,[855.400])
MoveGlobal("bd0100",Player3,[790.355])
MoveGlobal("bd0100",Player4,[920.440])
MoveGlobal("bd0100",Player5,[730.310])
MoveGlobal("bd0100",Player6,[980.475])
ActionOverride(Player2,Face(SW))
ActionOverride(Player3,Face(SW))
ActionOverride(Player4,Face(SW))
ActionOverride(Player5,Face(SW))
ActionOverride(Player6,Face(SW))
ApplySpellRES("bdrejuve",Player1)
ApplySpellRES("bdrejuve",Player2)
ApplySpellRES("bdrejuve",Player3)
ApplySpellRES("bdrejuve",Player4)
ApplySpellRES("bdrejuve",Player5)
ApplySpellRES("bdrejuve",Player6)
StartMovie("restinn")
FadeFromColor([20.0],0)
EndCutSceneMode()
DestroySelf()
~ EXIT
END
