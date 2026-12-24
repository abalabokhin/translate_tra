// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KEEPER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KEEPER~

IF ~~ THEN BEGIN 0 // from:
  SAY #253 /* ~Прошу прощения, но я не позволю тебе уйти. Горион хочет увидеть тебя как можно скорее.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #254 /* ~Стой, всяк сюда идущий! Тебе нужно преподнести нашим библиотекам книгу великой ценности, прежде чем тебе будет позволено войти.~ [AJAN03] */
  IF ~~ THEN REPLY #260 /* ~У меня нет книги, но большая часть моей жизни прошла здесь.~ */ GOTO 2
  IF ~  PartyHasItem("book68")
Global("Chapter","GLOBAL",6)
~ THEN REPLY #262 /* ~У меня есть подходящая книга.~ */ DO ~SetGlobal("bd_allow_rest","AR2626",1)
TakePartyItem("BOOK68")
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #255 /* ~Мне жаль. Я знаю, что ты дитя Гориона и что за этими стенами тебе пришлось провести большую часть своей жизни, но я не могу никого освободить от выполнения указаний высокопочтенного Улраунта.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #256 /* ~Не лги, дитя. У тебя нет нужной книги. Возвращайся, когда она у тебя будет, и я позволю тебе войти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #257 /* ~Тебе удалось выполнить требования, и теперь ты можешь войти в нашу священную библиотеку. Приятно снова видеть тебя в этом благословенном месте, дитя Гориона. Если с тобой будут какие-нибудь невоспитанные друзья, пожалуйста, постарайся, чтобы они не доставили нам хлопот. Как ты прекрасно знаешь, <CHARNAME>, мы очень строго относимся к букве закона.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneEx("Ch6cut01",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #258 /* ~Надеюсь, твое пребывание здесь было плодотворным.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #259 /* ~Ты обвиняешься в убийстве руководителей Железного Трона. Сдавайся и предстань перед справедливым судом!~ */
  IF ~~ THEN REPLY #7064 /* ~За мной нет ничего такого, и я не собираюсь отвечать за чужие преступления.~ */ EXIT
  IF ~~ THEN REPLY #7065 /* ~Я сдаюсь.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #265 /* ~Стой, всяк сюда идущий! Тебе нужно преподнести нашим библиотекам книгу великой ценности, прежде чем тебе будет позволено войти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #7066 /* ~Это мудрое решение.~ */
  IF ~~ THEN EXIT
END
