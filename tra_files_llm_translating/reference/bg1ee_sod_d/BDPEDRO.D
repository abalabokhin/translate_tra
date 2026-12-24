// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPEDRO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPEDRO~

IF ~  Global("bd_sallo_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #51409 /* ~Ну же, Сэлло. Вставай! Вставай, будь ты проклят!~ */
  IF ~~ THEN DO ~SetGlobal("bd_sallo_plot","bd4000",1)
ActionOverride("bdsallo",DialogueInterrupt(FALSE))
~ EXTERN ~BDNAN~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51414 /* ~Проблема в том, что Сэлло не может жить без выпивки. Раз в несколько дней мы находим его в бессознательном состоянии.~ */
  IF ~~ THEN GOTO 2
  IF ~  IsValidForPartyDialogue("voghiln")
~ THEN EXTERN ~BDVOGHIJ~ 144
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #51416 /* ~Сэлло должен был прийти к Дреону с утренним докладом. Если Сэлло не появится, Дреон захочет узнать, почему, и отгадай, кто получит тумаков? Мы, вот кто.~ */
  IF ~~ THEN EXTERN ~BDNAN~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #51425 /* ~Возьми немного вина из этого бочонка. Затем найди офицера по морали Денелда, забери копию утреннего доклада, и отнеси доклад и вино Дреону. Не может быть проще. Если тебе нужна чистая униформа, возьми её вот в тех ящиках.~ */
  IF ~~ THEN REPLY #51426 /* ~Это достаточно просто. Хорошо, я сделаю, как вы просите.~ */ GOTO 4
  IF ~~ THEN REPLY #51423 /* ~Что я с этого буду иметь?~ */ EXTERN ~BDNAN~ 4
  IF ~~ THEN REPLY #51424 /* ~У меня есть более важные дела, чем это.~ */ EXTERN ~BDNAN~ 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #51432 /* ~Спасибо, <PRO_GIRLBOY>! Не забудь надеть чистую униформу. Денелд приверженец таких вещей.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDMISC29",Player1,0,0,0)
AddJournalEntry(61296,QUEST)
~ EXIT
END

IF ~  GlobalGT("bd_sallo_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 5 // from:
  SAY #51487 /* ~Приветствую снова. Надеюсь с тобой всё в порядке.~ */
  IF ~  Global("bd_sallo_plot","bd4000",3)
~ THEN REPLY #51488 /* ~Я отнёс доклад Дреону.~ */ DO ~SetGlobal("bd_sallo_plot","bd4000",4)
~ GOTO 6
  IF ~~ THEN REPLY #51489 /* ~Вполне.~ */ EXTERN ~BDNAN~ 9
  IF ~~ THEN REPLY #51490 /* ~Ты знаешь, как. Я не жалуюсь, но буду, для сохранения баланса.~ */ GOTO 9
  IF ~~ THEN REPLY #51491 /* ~Я очень занят. Мне нужно идти.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #51493 /* ~Отнёс? Отлично! Ты буквально спас наши шкуры. Дреон невыносимый, когда что-то идёт не по его плану.~ */
  IF ~~ THEN REPLY #51494 /* ~Вам повезло, что я оказался поблизости.~ */ EXTERN ~BDNAN~ 7
  IF ~~ THEN REPLY #51495 /* ~Я думаю, что моё вмешательство здесь стоит награды, не так ли?~ */ EXTERN ~BDNAN~ 7
  IF ~~ THEN REPLY #51496 /* ~Он немного... вспыльчивый.~ */ EXTERN ~BDNAN~ 7
END

IF ~~ THEN BEGIN 7 // from: 5.3
  SAY #51498 /* ~Заходи как-нибудь ещё.~ */
  IF ~~ THEN EXTERN ~BDNAN~ 8
END

IF ~~ THEN BEGIN 8 // from:
  SAY #51500 /* ~Можно и так сказать.~ */
  IF ~~ THEN EXTERN ~BDNAN~ 8
END

IF ~~ THEN BEGIN 9 // from: 5.2
  SAY #61282 /* ~Ха! Да ты и в офицеры годишься, друг.~ */
  IF ~~ THEN EXTERN ~BDNAN~ 8
END
