// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDJENKS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDJENKS~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #58757 /* ~Мы здесь очень заняты. Если тебе ничего не нужно, уйди отсюда.~ */
  IF ~  Global("BD_Rousers","GLOBAL",1)
Global("BD_Rousers_Reinforcements","GLOBAL",0)
~ THEN REPLY #58758 /* ~У меня сообщение для офицера Дженкса от некой Виды.~ */ GOTO 1
  IF ~~ THEN REPLY #58759 /* ~Тогда до свидания.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #58760 /* ~Я Дженкс. В чем дело?~ */
  IF ~~ THEN REPLY #58761 /* ~Она задержала группу беженцев, устроивших драку возле «Колдовских припасов». Ей нужно подкрепление.~ */ GOTO 3
  IF ~~ THEN REPLY #58762 /* ~Сейчас у меня тут важное дело. Я передам сообщение позже.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #58763 /* ~Пока это не срочно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #58764 /* ~С таким количеством беженцев, приходящих в город, нам трудно реагировать на каждый инцидент. Я пошлю ей подмогу, как только смогу. Есть ли у тебя ещё что-нибудь?~ */
  IF ~  OR(2)
Class(Player1,BARD_ALL)
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #58765 /* ~Беженцы измотаны своими потерями и толпами людей на улицах. У них не было злого умысла. Я надеюсь, что вы проявите к ним снисходительность.~ */ GOTO 4
  IF ~  !Class(Player1,BARD_ALL)
CheckStatLT(Player1,13,CHR)
~ THEN REPLY #58765 /* ~Беженцы измотаны своими потерями и толпами людей на улицах. У них не было злого умысла. Я надеюсь, что вы проявите к ним снисходительность.~ */ GOTO 6
  IF ~  OR(2)
Kit(Player1,Blackguard)
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #58766 /* ~Эти беженцы сеют на улицах хаос. Строгое их наказание даст понять другим, что такое поведение не будет допускаться.~ */ GOTO 5
  IF ~  !Kit(Player1,Blackguard)
CheckStatLT(Player1,13,CHR)
~ THEN REPLY #58766 /* ~Эти беженцы сеют на улицах хаос. Строгое их наказание даст понять другим, что такое поведение не будет допускаться.~ */ GOTO 6
  IF ~~ THEN REPLY #58767 /* ~Это всё на данный момент.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #58768 /* ~Мы должны обеспечивать соблюдение закона, но не хотим быть несправедливыми. Мы задержим их на ночь, чтобы они остыли. Скажи Виде, что подкрепление скоро прибудет.~ */
  IF ~~ THEN DO ~AddJournalEntry(61678,QUEST)
SetGlobal("BD_Rousers_Leniency","GLOBAL",1)
SetGlobal("BD_Rousers_Reinforcements","GLOBAL",1)
AddexperienceParty(1000)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #58769 /* ~Я согласен тобой. Если беженцы начнут воевать на улицах, мы можем потерять контроль над городом. Я прослежу, чтобы они получили наказание по всей строгости.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Rousers_Punishment","GLOBAL",1)
AddexperienceParty(1000)
~ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 3.1 3.3
  SAY #58770 /* ~Поговори с моим командиром. Я ничего не могу с этим поделать. А ещё лучше, не говори с моим командиром, у неё сейчас хватает проблем.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 3.4 5.0 6.0
  SAY #58771 /* ~Пожалуйста, сообщи офицеру Виде, что подкрепление скоро прибудет.~ */
  IF ~~ THEN DO ~AddJournalEntry(61678,QUEST)
SetGlobal("BD_Rousers_Reinforcements","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.1
  SAY #58772 /* ~До свидания.~ */
  IF ~~ THEN EXIT
END
