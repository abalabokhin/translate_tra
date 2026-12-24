// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CULT3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CULT3~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21938 /* ~Язычн<MANWOMAN>! Это ведь тебе удалось завладеть кинжалом под названием Похититель Душ в Башне Дурлага. Сейчас же отдай мне этот кинжал.~ */
  IF ~~ THEN REPLY #21942 /* ~С чего бы это мне отдавать кинжал?~ */ GOTO 1
  IF ~~ THEN REPLY #21943 /* ~Я ни за что не отдам кинжал!~ */ GOTO 2
  IF ~~ THEN REPLY #21944 /* ~Можешь взять кинжал. Вот он.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21939 /* ~Все наши молитвы неразрывно связаны с этим кинжалом. Наш владыка наконец-то сможет вернуться. Кинжал должен быть у меня!~ */
  IF ~~ THEN REPLY #21945 /* ~Я ни за что не отдам кинжал.~ */ GOTO 2
  IF ~~ THEN REPLY #21946 /* ~Можешь взять кинжал. Вот он.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #21940 /* ~Он будет моим!~ */
  IF ~~ THEN DO ~TakePartyItem("DAGG10")
SetGlobal("Cult1","GLOBAL",1)
CreateCreature("CULTT1",[2716.877],E)
CreateCreature("CULTT2",[2707.1124],N)
CreateCreature("CULTT2",[2707.1124],N)
ActionOverride("CultWizard",MoveToPoint([2900.904]))
CreateCreature("CULTT3",[3045.773],S)
CreateCreature("CULTT3",[3054.1032],NNW)
CreateCreature("CULTT4",[2393.1044],E)
CreateCreature("CULTT4",[2406.848],SEE)
ActionOverride("CultArcher",MoveToPoint([2716.877]))
ForceSpell(Myself,DRYAD_TELEPORT)
~ UNSOLVED_JOURNAL #26923 /* ~Возвращение «Похитителя Душ»
На меня напала группа неизвестных после моего возвращения в Бороду Улгота из Башни Дурлага. Им нужен был найденный мной кинжал, и когда я отказался отдать его, они накинулись на меня и отняли этот кинжал. Я это дело так не оставлю.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1
  SAY #21941 /* ~Отлично! А вот твое вознаграждение.~ */
  IF ~~ THEN DO ~TakePartyItem("DAGG10")
SetGlobal("Cult1","GLOBAL",1)
CreateCreature("CULTT1",[2716.877],E)
CreateCreature("CULTT2",[2707.1124],N)
CreateCreature("CULTT2",[2707.1124],N)
ActionOverride("CultWizard",MoveToPoint([2900.904]))
CreateCreature("CULTT3",[3045.773],S)
CreateCreature("CULTT3",[3054.1032],NNW)
CreateCreature("CULTT4",[2393.1044],E)
CreateCreature("CULTT4",[2406.848],SEE)
ActionOverride("CultArcher",MoveToPoint([2716.877]))
ForceSpell(Myself,DRYAD_TELEPORT)
~ UNSOLVED_JOURNAL #26924 /* ~Возвращение «Похитителя Душ»
Странно... кто-то совершенно не знакомый подошел ко мне, после моего возвращения в Бороду Улгота из Башни Дурлага. Он потребовал кинжал, который я нашел в посмертной обители Дурлага. Я выполнил его требование и отдал кинжал, но он оказался не слишком благодарным. Для чего ему могла понадобиться эта безделушка, я не знаю.~ */ EXIT
END
