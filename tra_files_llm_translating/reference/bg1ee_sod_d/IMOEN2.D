// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IMOEN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IMOEN2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16402 /* ~Прости, что увязалась за тобой, но я еще никогда не покидала Кендлкип, а эти монахи такие зануды. И в карманах у них одна мелочь. Я... я видела Гориона, мне ТАК жаль! Я будто знала, что с тобой здесь может случиться что-то ужасное.~ */
  IF ~~ THEN REPLY #16404 /* ~Откуда ты могла знать? Горион даже мне ничего не сказал.~ */ GOTO 1
  IF ~~ THEN REPLY #16405 /* ~Я не хочу, чтобы ты следила за каждым моим шагом во время путешествия. Оставь при себе свое любопытство и возвращайся обратно в крепость, пока Винтроп не заметил, что тебя нет!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #16403 /* ~Вчера я... случайно... прочитала письмо, которое лежало на его столе. Я точно не помню, о чём там говорилось, но оно всё еще... Оно может быть у него... у него при себе. В любом случае, я не позволю тебе бродить здесь в одиночку. Своих в беде не бросаю, никогда! Я останусь с тобой, пока ты меня не прогонишь, честно!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #16406 /* ~Ну... и здорово! Хотя ты может, так и не думаешь, но я нужна тебе. Поэтому, несмотря на всё, что ты скажешь, я пойду с тобой. Вот так!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #16407 /* ~Ну, предположим, я уйду. Мы ведь с тобой не разлей вода и всё такое, так что лучше я просто подожду, пока у тебя переменится настроение. Я буду тут поблизости, если понадоблюсь.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("ImoenP")
~ EXIT
END

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 4 // from:
  SAY #16409 /* ~Ну и ладно! В любом случае, тебя словно подменили с тех пор, как наша дружба дала трещину. Теперь с тобой уже не так весело. Надо мне было остаться в Кендлкипе, вместо того, чтобы тратить время с такой помойной дешевкой, как ты.~ */
  IF ~~ THEN DO ~LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #28310 /* ~У меня дурное предчувствие насчет этого парня, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~DORN~ 16
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 9
  IF ~  InParty("XAN")
~ THEN EXTERN ~XANJ~ 4
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 9
END

IF ~~ THEN BEGIN 6 // from:
  SAY #30373 /* ~Я знаю, ты НЕ можешь сказать такое обо мне.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 89
END

IF ~~ THEN BEGIN 7 // from:
  SAY #30520 /* ~Скажи ему, что ты шутишь, <CHARNAME>! Что? Я не... Я никогда...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 140
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30373 /* ~Я знаю, ты НЕ можешь сказать такое обо мне.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 180
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30520 /* ~Скажи ему, что ты шутишь, <CHARNAME>! Что? Я не... Я никогда...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 231
END
