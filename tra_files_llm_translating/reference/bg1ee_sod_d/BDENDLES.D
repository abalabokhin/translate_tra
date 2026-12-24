// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDENDLES.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDENDLES~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #45133 /* ~Умник! Освободитель зла! Разрушитель баланса!~ [BD45133] */
  IF ~~ THEN REPLY #45134 /* ~Кто ты, дух?~ */ GOTO 1
  IF ~~ THEN REPLY #45135 /* ~Речь идёт о Жадроте, не так ли?~ */ GOTO 1
  IF ~~ THEN REPLY #45136 /* ~Прочь с дороги или я покажу тебе, насколько разрушительным я могу быть.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #45137 /* ~Веками я охранял лишённого свободы лича. В одно мгновение ты уничтожил всё, что я надёжно охранял так долго.~ [BD45137] */
  IF ~~ THEN REPLY #45138 /* ~Прости меня, пожалуйста. Я не хотел разрушать твой труд.~ */ GOTO 2
  IF ~~ THEN REPLY #45139 /* ~Ты не очень хороший страж, не так ли? Ты мог бы поднять тревогу или что-нибудь ещё.~ */ GOTO 2
  IF ~~ THEN REPLY #45140 /* ~И что такого?~ */ GOTO 2
  IF ~  Dead("BDZHADRO")
CheckStatGT(Player1,14,CHR)
~ THEN REPLY #45141 /* ~Жадрота больше нет. После того как я освободил лича, я убил его и покончил с этим злом.~ */ GOTO 4
  IF ~  Dead("BDZHADRO")
CheckStatLT(Player1,15,CHR)
~ THEN REPLY #45141 /* ~Жадрота больше нет. После того как я освободил лича, я убил его и покончил с этим злом.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2 3.0
  SAY #45142 /* ~Теперь Жадрот свободен, чтобы сеять хаос на земле. Тысячи погибнут! Это твоя ВИНА и ты поплатишься за неё!~ [BD45142] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.4
  SAY #45143 /* ~Ты лжёшь! Жадрот слишком силён, чтобы быть убитым таким, как ты.~ [BD45143] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.3
  SAY #45144 /* ~Жадрота больше нет? Тогда я свободен. Спасибо тебе, герой. Возьми моё оружие в качестве награды. Мне оно больше не нужно.~ [BD45144] */
  IF ~~ THEN DO ~AddJournalEntry(61613,QUEST)
GiveItem("BDXBOW01",Player1)
ApplySpellRES("OHDEST",Myself)
~ EXIT
END
