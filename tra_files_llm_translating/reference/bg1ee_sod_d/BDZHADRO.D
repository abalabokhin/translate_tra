// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDZHADRO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDZHADRO~

IF ~  NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #45118 /* ~Я... Я свободен. После столько долгого...~ [BD45118] */
  IF ~~ THEN REPLY #45119 /* ~Приветствую. Моё имя <CHARNAME>. А ты?~ */ GOTO 1
  IF ~~ THEN REPLY #45120 /* ~Ты можешь сказать спасибо мне за это.~ */ GOTO 1
  IF ~~ THEN REPLY #45121 /* ~Я хотел бы получить награду за то, что тебя освободил.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #45122 /* ~Я Жадрот. Ты тот, кто освободил меня из моего вечного тюремного заключения в дальнем мире?~ [BD45122] */
  IF ~~ THEN REPLY #45123 /* ~Думаю, да. За что тебя лишили свободы?~ */ GOTO 2
  IF ~~ THEN REPLY #45124 /* ~Я, вообще, считаю себя путешествующим освободителем несправедливо заключённых. Тебя ведь несправедливо лишили свободы, правда?~ */ GOTO 2
  IF ~~ THEN REPLY #45125 /* ~Ты можешь отблагодарить меня золотом.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #45126 /* ~Причины не имеют никакого значения. Важно то, что теперь я могу отомстить тем, кто лишил меня свободы.~ [BD45126] */
  IF ~~ THEN REPLY #45127 /* ~Это звучит неприятно.~ */ GOTO 3
  IF ~~ THEN REPLY #45128 /* ~Мне кажется, это не самое лучшее решение.~ */ GOTO 3
  IF ~~ THEN REPLY #45130 /* ~Осуществляй свою месть после того, как вознаградишь меня.~ */ GOTO 3
  IF ~  OR(2)
Class(Player1,CLERIC_ALL)
Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #45129 /* ~Я знаю, что ты лич. Опыт научил меня иметь дело с такими существами, как ты!~ */ GOTO 4
  IF ~  !Class(Player1,CLERIC_ALL)
!Class(Player1,PALADIN_ALL)
CheckStatGT(Player1,24,LORE)
~ THEN REPLY #70399 /* ~Я осознаю силы, которыми ты владеешь, лич, и я уважаю их. Но я не могу позволить тебе покинуть это место.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.2 2.0 2.1 2.2
  SAY #45131 /* ~У меня в наличии есть только одна вещь, но ты можешь получить её. Прими мою благодарность.~ [BD45131] */
  IF ~~ THEN DO ~SetInterrupt(FALSE)
SetGlobal("bd_zhadro_free","MYAREA",1)
GiveItem("RING31",Player1)
AddJournalEntry(45255,QUEST)
CreateVisualEffectObject("SPDIMNDR",Myself)
JumpToPoint([765.513])
SetInterrupt(TRUE)
Deactivate(Myself)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #45132 /* ~Я убил столько священников, что не могу сосчитать, смертный! Пришла твоя очередь!~ [BD45132] */
  IF ~~ THEN DO ~SetGlobal("bd_zhadro_free","MYAREA",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.4
  SAY #70400 /* ~Ты думаешь, что сможешь остановить меня? Да будет так. Я убивал бесчисленное число смертных на протяжении эонов. Еще один не будет для меня проблемой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_zhadro_free","MYAREA",1)
Enemy()
~ EXIT
END

IF ~  Dead("BDENDLES")
~ THEN BEGIN 6 // from:
  SAY #45145 /* ~Теперь мы квиты, избавитель. Но если ты когда-нибудь возвысишься, пожалуйста, будь благосклонен к боли, которую я скоро причиню предателям Х'Ката.~ [BD45145] */
  IF ~~ THEN DO ~AddexperienceParty(5500)
CreateVisualEffectObject("SPDIMNDR",Myself)
DestroySelf()
~ EXIT
END
