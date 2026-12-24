// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IGNATI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IGNATI~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17068 /* ~Тс-с! Эй, ты хочешь перетереть с герцогами?~ */
  IF ~~ THEN REPLY #17069 /* ~Что с кем сделать?~ */ GOTO 1
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #17070 /* ~Можешь провести меня туда?~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #17078 /* ~Можешь провести меня туда?~ */ GOTO 3
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17079 /* ~Можешь провести меня туда?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #17071 /* ~Перетереть с герцогами, посудачить с большими шишками... Видишь ли, Энтара Сильвершилда укокошили Теневые Воры, так что теперь новым Великим Герцогом выбрали того парня, Саревока. А ведь нового герцога нельзя назначить без большого приема, верно?~ */
  IF ~~ THEN REPLY #17072 /* ~Саревока?~ */ GOTO 5
  IF ~~ THEN REPLY #17073 /* ~Хм. Думаю, я лучше пропущу это. Избрание Саревока — дурная новость, и я предпочту держаться от него подальше.~ */ GOTO 6
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #17074 /* ~Это может оказаться полезным. Можешь провести меня туда?~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #17080 /* ~Это может оказаться полезным. Можешь провести меня туда?~ */ GOTO 3
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17081 /* ~Это может оказаться полезным. Можешь провести меня туда?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.2 5.0 10.1
  SAY #17075 /* ~Вот, взгляни на мой товар. Это высококачественные подделки официальных приглашений. Но тебе придется использовать их на свой страх и риск, потому что стража может устроить дополнительную проверку. И только потому, что мы теперь друзья, я уступлю тебе это за 150 золотых. Идет?~ */
  IF ~  PartyGoldGT(149)
~ THEN REPLY #17076 /* ~Отлично. Вот тебе 150 золотых.~ */ DO ~TakePartyGold(150)
GiveItem("MISC78",LastTalkedToBy)
~ GOTO 8
  IF ~~ THEN REPLY #17077 /* ~Может, в другой раз.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.3 5.1 10.2
  SAY #17082 /* ~Вот, взгляни на мой товар. Это высококачественные подделки официальных приглашений. Но тебе придется использовать их на свой страх и риск, потому что стража может устроить дополнительную проверку. С тобой непросто иметь дело, так что отдам тебе за 200 золотых. Устроит?~ */
  IF ~~ THEN REPLY #17084 /* ~Может, как-нибудь в другой раз.~ */ GOTO 7
  IF ~  PartyGoldGT(199)
~ THEN REPLY #17083 /* ~Звучит неплохо. У меня как раз есть с собой 200 золотых.~ */ DO ~TakePartyGold(200)
GiveItem("MISC78",LastTalkedToBy)
~ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.4 5.2 10.3
  SAY #17085 /* ~Вот, взгляни на мой товар. Это высококачественные подделки официальных приглашений. Но тебе придется использовать их на свой страх и риск, потому что стража может устроить дополнительную проверку. Ты же понимаешь, что я тоже очень рискую, продавая их тебе, поэтому цена будет чуть выше, чем обычно. 250 золотых устроит?~ */
  IF ~  PartyGoldGT(249)
~ THEN REPLY #17086 /* ~250 золотых! Ты не только поддельщик, ты еще и вор. Вот деньги, а теперь давай сюда приглашение.~ */ DO ~TakePartyGold(250)
GiveItem("MISC78",LastTalkedToBy)
~ GOTO 8
  IF ~~ THEN REPLY #17087 /* ~Может, как-нибудь в другой раз, Игнатио.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #17088 /* ~Да. Он в своем стиле. Весь в доспехах с шипами. Напомни мне, держаться от него с безопасной стороны... если у него вообще такая есть.~ */
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #17089 /* ~Так ты можешь провести меня туда?~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #17090 /* ~Так ты можешь провести меня туда?~ */ GOTO 3
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17091 /* ~Так ты можешь провести меня туда?~ */ GOTO 4
  IF ~~ THEN REPLY #17092 /* ~Поверь мне, у него нет такой.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.1 5.3
  SAY #17093 /* ~Да уж, по тебе видно, что ты знаешь. Ладно, ступай, пока можешь, а то у этих герцогов руки длинные, как понимаешь... Даже более длинные, чем хотелось бы таким, как ты или я.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.1 3.0 4.1 10.0
  SAY #17094 /* ~Да, ну ладно, я буду где-нибудь здесь поблизости на всякий случай, если передумаешь. Ты там не высовывайся, слышишь?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0 3.1 4.0
  SAY #17095 /* ~В таком случае, было очень приятно иметь с тобой это мелкое незаконное дело. Ты там не высовывайся, ладно?~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 9 // from:
  SAY #17096 /* ~Не советую тебе качать права в таком месте, как это. Можешь поплатиться.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #17097 /* ~Тебе, конечно же, не хочется перетереть с герцогами?~ */
  IF ~~ THEN REPLY #17098 /* ~Да, без сомнения, Игнатио.~ */ GOTO 7
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #17099 /* ~Хорошо, хорошо.~ */ GOTO 2
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #17100 /* ~Хорошо, хорошо.~ */ GOTO 3
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17101 /* ~Хорошо, хорошо.~ */ GOTO 4
END

IF ~  True()
~ THEN BEGIN 11 // from:
  SAY #17319 /* ~Привет тебе снова. Я бы на твоем месте не пропустил этот прием во дворце. Говорят, там много важных персон будет.~ */
  IF ~~ THEN EXIT
END
