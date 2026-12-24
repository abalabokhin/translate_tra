// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TIAXP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TIAXP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #15899 /* ~Да, да, всевидящий Тиакс думает, что ему лучше уйти. Он должен завершить свои хитрые планы и тайно посовещаться с Сириком. Ты, конечно же, встретишься с Великим Тиаксом снова, когда он совершит свое великое восхождение, и как бичеватель рабов и неверных, он укажет тебе твое подлинное место.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 1 // from:
  SAY #15900 /* ~Что?! Ты, каторжн<PRO_MANWOMAN> без штанов! Великий Тиакс не смирится с тем, что его отвергли! Он возвысится и без твоих неуклюжих поползновений! Это ж надо, предать Великого Тиакса и попытаться помешать ему обрести власть, за это он отвергает тебя в ответ, паршив<PRO_MALEFEMALE>, и изгоняет из своего рабства! Тупица! Вдохни поглубже и наполни свои злополучные легкие соленым воздухом своей же жалкой судьбы!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15901 /* ~Как и было предсказано с самого начала, заблудшее безмозглое дитя возвращается под опеку предназначенной ему богами няньки. Я, Тиакс, рад твоему возвращению в свое извечное славное служение.~ */
  IF ~~ THEN REPLY #15902 /* ~Оставь свою болтовню, мелкий надоедливый бесенок. Я не нуждаюсь в твоем бесконечном бахвальстве.~ */ GOTO 4
  IF ~~ THEN REPLY #15903 /* ~Мне наплевать твое «возвышение», и тем более на твое предсказанное «величие». Мне нужны лишние руки, так что собирайся и пошли.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #15904 /* ~Твое постоянное заблуждение о лидерстве в дальнейшем сослужит Тиаксу хорошую службу. Так что, веди, но в итоге править будет Тиакс!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15905 /* ~Похоже, ты еще не в состоянии осознать себя в роли извечной опоры Тиакса Могучего. Но это не важно. Со временем ты поймешь, где твое место. Тиакс подождет.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16654 /* ~Тиаксу суждено стать главным и пока он возвышается, ему всё больше начинает нравиться твоя компания. Возможно, он не обрушит на тебя свой гнев и не отправит патрулировать канализацию.~ */
  IF ~~ THEN EXIT
END
