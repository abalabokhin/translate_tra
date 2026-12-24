// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KISSIQ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KISSIQ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18282 /* ~Нет, не подходи, это безумие заразно!~ */
  IF ~~ THEN REPLY #18283 /* ~Успокойся. Что это за безумие, о котором ты говоришь?~ */ GOTO 1
  IF ~~ THEN REPLY #18285 /* ~Говорят, что болезни рассудка еще более заразны, чем недуги плоти. Оставь меня, я не желаю стать жертвой проклятия, которое овладело тобой.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18289 /* ~Я всю свою жизнь был сельским торговцем, так что повидал домашних птиц всех мастей и сортов... Но к востоку отсюда мне повстречался жуткий цыпленок, который заговорил со мной человеческим голосом, когда я взял его в руки. Либо я в леденящих объятиях страшнейшей лихорадки, либо этот цыпленок одержим каким-то духом из глубин Девятого, самого последнего из Кругов Ада!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
  IF ~  !Global("TalkedToChicken","GLOBAL",1)
~ THEN DO ~AddJournalEntry(27211,QUEST)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18291 /* ~Да, должно быть у меня лихорадка сильнее, чем у самого явно бредящего сумасшедшего! Вся моя жизнь разрушена этим адским демоном в образе цыпленка, утверждавшим, что есть объяснимая причина его способности говорить! Как горько и досадно за прожитую впустую жизнь!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
