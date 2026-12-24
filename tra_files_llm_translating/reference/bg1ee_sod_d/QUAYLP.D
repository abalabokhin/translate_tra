// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : QUAYLP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~QUAYLP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #15849 /* ~Пожалуйста, не оставляй меня здесь! Ты слышишь стервятников? А я их слышу.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 1 // from:
  SAY #15850 /* ~Хм! Мое благополучие от тебя никак не зависит, и не могу сказать, что буду скучать по твоей орочьей морде и тролльему дыханию по утрам! Наконец-то я избавлюсь от тупого отребья!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15851 /* ~Наконец-то ты здесь! А я был уверен, что тебя постигла какая-то глупая и свойственная тебе участь, типа позабыть, как дышать, или что-нибудь в этом духе.~ */
  IF ~~ THEN REPLY #15852 /* ~Ах, как же твой очаровательный характер мог остаться для меня незамеченным. Проваливай, Квейл!~ */ GOTO 3
  IF ~~ THEN REPLY #15853 /* ~Хоть я и не слишком переношу тебя, но я снова нуждаюсь в твоих услугах.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15854 /* ~Тебе просто ума недостает, чтобы понять, как ты во мне нуждаешься. Не волнуйся, я подожду здесь, пока ты не образумишься.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #15855 /* ~Ну, конечно же! Думай ты иначе, это было бы полным и абсолютным идиотизмом! Веди.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END
