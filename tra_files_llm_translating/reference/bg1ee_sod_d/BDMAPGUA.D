// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMAPGUA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMAPGUA~

IF ~  Global("bd_crusmap_fence","bd4000",1)
~ THEN BEGIN 0 // from:
  SAY #51295 /* ~Не прикасайся к карте! Она принадлежит Сияющей Леди. Заметки на ней были написаны её собственной рукой.~ */
  IF ~~ THEN REPLY #51296 /* ~Прошу прощения. Я не знал.~ */ DO ~SetGlobal("bd_crusmap_fence","bd4000",0)
~ GOTO 2
  IF ~  OR(2)
Class(Player1,THIEF_ALL)
Class(Player1,BARD_ALL)
~ THEN REPLY #60277 /* ~Хм. Ты ставишь меня в затруднительное положение, друг мой. Я бы с удовольствием поступил так, как ты просишь, но я пришёл, чтобы украсть эту карту. И сделать это, не прикасаясь к ней, будет очень непросто. Надеюсь, ты понимаешь, в чём заключается моя проблема.~ */ DO ~SetGlobal("bd_crusmap_fence","bd4000",2)
~ GOTO 1
  IF ~~ THEN REPLY #51297 /* ~Я забираю эту карту, нравится тебе это или нет.~ */ DO ~SetGlobal("bd_crusmap_fence","bd4000",2)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #51298 /* ~Помогите! Воры!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #51299 /* ~Слава Освободительному походу.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #51294 /* ~Доброго дня тебе.~ */
  IF ~~ THEN EXIT
END
