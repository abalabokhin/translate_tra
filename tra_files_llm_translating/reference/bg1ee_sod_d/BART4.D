// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART4~

IF ~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8183 /* ~Привет, <GIRLBOY>. Добро пожаловать, и чувствуй себя как дома. Только постарайся не раздражать местных, ладно? Времена сейчас нелегкие, так что им и без того хватает неприятностей. Итак, что я могу для тебя сделать?~ */
  IF ~~ THEN REPLY #15059 /* ~Покажи мне свой перечень услуг.~ */ DO ~StartStore("Inn3304",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15060 /* ~Ничего.~ */ EXIT
END

IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 1 // from:
  SAY #8184 /* ~Эй. Мне не нужны неприятности от бродяги, типа тебя. Похоже, тебя уже успели вышвырнуть из всех остальных баров в этом городе. Если будешь выпендриваться, здесь с тобой обойдутся точно так же. Если нет, то добро пожаловать. Итак, что я могу для тебя сделать?~ */
  IF ~~ THEN REPLY #15061 /* ~Покажи мне свой перечень услуг.~ */ DO ~StartStore("Inn3304",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15062 /* ~Ничего.~ */ EXIT
END
