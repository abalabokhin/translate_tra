// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART9~

IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8380 /* ~Приветствую. В гостинице «Шлем и плащ» готовы быстро обслужить тебя и предоставить спокойных отдых. Надеюсь, ты знаешь, что цены у нас немного выше, чем в некоторых менее респектабельных заведениях этого города? Это действительно так, хотя я всегда считал, что каждый должен получать то, за что платит. Могу я что-нибудь для тебя сделать?~ */
  IF ~~ THEN REPLY #15076 /* ~Да.~ */ DO ~StartStore("Inn0116",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15077 /* ~Нет.~ */ EXIT
END

IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8381 /* ~Хм-м? Привет. Добро пожаловать в гостиницу «Шлем и плащ». Здесь ты можешь рассчитывать на отличный сервис и превосходное качество обслуживания. Э-э... ты ведь в состоянии ЗАПЛАТИТЬ, да? Пока это так, мы будем отлично ладить. Пожалуйста, постарайся не доставлять неприятностей во время своего пребывания здесь. Это место хорошо охраняется, так что любой переполох не более чем потревожит остальных гостей. Могу я что-нибудь для тебя сделать?~ */
  IF ~~ THEN REPLY #15078 /* ~Да.~ */ DO ~StartStore("Inn0116",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15079 /* ~Нет.~ */ EXIT
END

IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #8382 /* ~О, нет, нет, нет. Мне кажется, что «Шлем и плащ» не соответствует некоторым привычным для тебя стандартам. Мы гордимся тем, что в нашем заведении гости могут расслабиться, хотя и за немалые деньги, а тебе, судя по всему, комфортнее было бы, скажем в таверне «Стыдливая русалка». Мне жаль говорить такое, но это и не было комплиментом. А теперь будет лучше, если ты уйдешь, потому что если останешься, неприятностей не избежать. Могу я что-нибудь для тебя сделать?~ */
  IF ~~ THEN REPLY #15080 /* ~Да.~ */ DO ~StartStore("Inn0116",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15081 /* ~Нет.~ */ EXIT
END
