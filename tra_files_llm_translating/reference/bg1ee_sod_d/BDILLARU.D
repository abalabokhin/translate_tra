// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDILLARU.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDILLARU~

IF ~  GlobalLT("bd_plot","global",505)
~ THEN BEGIN 0 // from:
  SAY #38760 /* ~Вам не следовало появляться в этом месте, смертные. Но мы так рады, что вы дерзнули!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",505)
DestroyItem("minhp1")
ActionOverride("bddarnas",DestroyItem("minhp1"))
~ EXTERN ~BDDARNAS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #38765 /* ~Для вас нет ни пути назад, ни пути вперед, смертные. Ваше путешествие закончится прямо здесь!~ */
  IF ~  IsValidForPartyDialogue("glint")
~ THEN REPLY #38766 /* ~Смелее, освободители! Вместе мы одолеем этого демона.~ */ EXTERN ~BDGLINTJ~ 108
  IF ~  !IsValidForPartyDialogue("glint")
~ THEN REPLY #38766 /* ~Смелее, освободители! Вместе мы одолеем этого демона.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN REPLY #38767 /* ~Эта не та битва, в которой я хочу участвовать. Посмотрю на нее со стороны.~ */ EXTERN ~BDMINSCJ~ 95
  IF ~  !IsValidForPartyDialogue("minsc")
~ THEN REPLY #38767 /* ~Эта не та битва, в которой я хочу участвовать. Посмотрю на нее со стороны.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #38769 /* ~Ты стоишь на моем пути, тупой демон. Встречай свою смерть.~ */ EXTERN ~BDDORNJ~ 58
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #38769 /* ~Ты стоишь на моем пути, тупой демон. Встречай свою смерть.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.3
  SAY #38770 /* ~Мои когти разорвут вас на куски, глупые освободители!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.5
  SAY #38771 /* ~Чудесно... смертные снова решили развлечь Илларуэля, несущего мор! Присоединяйся к веселью!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #38775 /* ~Смертные пришли развлечь Илларуеля, несущего мор? Чудесно. Миньоны! Разорвите их на куски и принесите мне их сердца!~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN EXTERN ~BDGLINTJ~ 109
END

IF ~  GlobalLT("bd_mdd1305b","myarea",2)
~ THEN BEGIN 5 // from:
  SAY #67433 /* ~Чем это пахнет? Ещё смертная плоть? Поксбрингер будет обжираться сегодня.~ */
  IF ~~ THEN REPLY #67434 /* ~Ты сломаешь об меня зубы, чудовище.~ */ DO ~SetGlobal("bd_mdd1305b","myarea",2)
~ GOTO 6
  IF ~~ THEN REPLY #67435 /* ~Да, я немного пахну. Здесь очень жарко. Невежливо с твоей стороны указывать на это.~ */ DO ~SetGlobal("bd_mdd1305b","myarea",2)
~ GOTO 6
  IF ~~ THEN REPLY #67436 /* ~Иди ко мне, чудовище, и я положу конец твоему жалкому существованию.~ */ DO ~SetGlobal("bd_mdd1305b","myarea",2)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2
  SAY #67437 /* ~У меня уже слюна капает при мысли о твоем кровавом трупе!~ */
  IF ~~ THEN EXIT
END
