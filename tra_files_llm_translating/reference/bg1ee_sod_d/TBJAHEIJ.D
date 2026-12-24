// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TBJAHEIJ.DLG
// source   : data/Tutorial.Bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TBJAHEIJ~

IF ~  Global("TutorialLesson","GLOBAL",38)
~ THEN BEGIN 0 // from:
  SAY #30129 /* ~Ты уже знаешь, что в правой нижней части игрового экрана есть кнопка особых способностей. Если нажать ее, появится список особых способностей выбранного персонажа.~ [JAHEIRG3] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30130 /* ~У разных классов бывают разные способности. У друидов — это «Изменить обличье», у следопытов — «Очаровать животное», у паладинов — «Возложить руки» и «Вылечить болезнь».~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #30131 /* ~У бардов тоже есть своя особенность, но для ее использования не нужно заходить в панель особых способностей.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #30132 /* ~При выборе персонажа-барда, в центре нижней части игрового экрана появится значок с изображением арфы. Нажатием на эту кнопку включается песнь барда.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #30133 /* ~Барды могут вдохновлять союзников в бою при помощи своей песни. Они способны передвигаться во время пения, но любое другое действие прекратит ее.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #30134 /* ~Почему бы тебе немного не поэкспериментировать с нашими способностями?~ */
  IF ~~ THEN DO ~SetGlobal("TutorialLesson","GLOBAL",39)
SetGlobalTimer("TutorialWait","GLOBAL",10)
~ EXIT
END

IF ~  PartyHasItem("ttleat")
Global("GotArmor","LOCALS",0)
~ THEN BEGIN 6 // from:
  SAY #30135 /* ~Это неопознанный доспех. Отдай его Ксану на опознание.~ [JAHEIRG4] */
  IF ~~ THEN DO ~SetGlobal("GotArmor","LOCALS",1)
~ EXIT
END

IF ~  HPPercentLT(Myself,50)
Global("Hurt","LOCALS",0)
AreaCheck("TU0018")
~ THEN BEGIN 7 // from:
  SAY #30136 /* ~Я ранена. Тебе надо использовать заклинания лечения Бранвен, чтобы исцелить меня.~ [JAHEIRG5] */
  IF ~~ THEN DO ~SetGlobal("Hurt","LOCALS",1)
~ EXIT
END
