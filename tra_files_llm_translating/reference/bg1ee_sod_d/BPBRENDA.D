// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPBRENDA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPBRENDA~

IF ~  GlobalLT("OPENING","LOCALS",1)
OR(2)
Global("TIER","GLOBAL",0)
Global("TIER","GLOBAL",1)
~ THEN BEGIN 0 // from: 27.3
  SAY #29319 /* ~Очередная игрушка Баэлота? Они ведь только вчера вытаскивали трупы последних участников! Полагаю, тебя уже просветили, что здесь лишь необремененные тяжестью доспехов ноги продлят тебе жизнь?~ [BPE101] */
  IF ~~ THEN REPLY #29320 /* ~Совершенно верно. Что ты можешь предложить из легких доспехов?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ EXTERN ~BPMAGDA~ 7
  IF ~~ THEN REPLY #29321 /* ~Сколько народа Баэлот призвал сюда?~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ GOTO 4
  IF ~~ THEN REPLY #29322 /* ~Сейчас мне не нужны легкие доспехи. Всего хорошего.~ */ DO ~SetGlobal("OPENING","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29323 /* ~Это... сложный вопрос. Я не хочу обсуждать это с тобой.~ [BPE103] */
  IF ~~ THEN EXTERN ~BPMAGDA~ 8
END

IF ~~ THEN BEGIN 2 // from:
  SAY #29324 /* ~Это не... А, неважно. Я не намерен больше говорить об этом.~ [BPE105] */
  IF ~~ THEN EXTERN ~BPMAGDA~ 9
END

IF ~~ THEN BEGIN 3 // from:
  SAY #29325 /* ~Рад, что ты понимаешь. Тут уже и так слишком много сплетен ходит.~ [BPE107] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #29326 /* ~Десятки, а может уже и сотни. Я стараюсь держаться в стороне, потому что в Темных Копях большинство из них долго не живут. И к тебе подобным я не испытываю особой симпатии.~ [BPE108] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0
  SAY #29327 /* ~Ну что, может продать тебе какие-нибудь легкие доспехи?~ [BPE109] */
  IF ~~ THEN REPLY #29328 /* ~Да, покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPBREN01",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29329 /* ~Нет, я лучше пойду.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",2)
Global("TIER","GLOBAL",2)
~ THEN BEGIN 6 // from: 27.4
  SAY #29330 /* ~Тебе удалось произвести на арене настоящий фурор, не говоря уже о крови.~ [BPE201] */
  IF ~~ THEN REPLY #29331 /* ~Мне нужны доспехи. Покажи свой ассортимент.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
StartStore("BPBREN02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29332 /* ~Что не так между тобой и Магдой? Тебе какая-то другая женщина приглянулась?~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ GOTO 7
  IF ~~ THEN REPLY #29333 /* ~Вообще-то, у меня сейчас нет времени разговаривать с тобой.~ */ DO ~SetGlobal("OPENING","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #29334 /* ~Конечно, нет! Я люблю Магду. Просто... Я не хочу, чтобы с кем-то из нас что-нибудь случилось. Баэлот издевается над нами и знает, как сильно я люблю свою жену.~ [BPE202] */
  IF ~~ THEN REPLY #29335 /* ~Ты ничего не понимаешь в этом.~ */ GOTO 9
  IF ~~ THEN REPLY #29336 /* ~Разве он запретил тебе разговаривать с ней?~ */ GOTO 9
  IF ~~ THEN REPLY #29337 /* ~Дуэргар, который любит свою жену? Думаешь, я в это поверю? Мне уже доводилось ВИДЕТЬ твою жену, знаешь ли.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #29338 /* ~Заткни свою пасть! Я люблю Магду! Вовсе не значит, что я не хочу с ней разговаривать. Просто...~ [BPE203] */
  IF ~~ THEN REPLY #29339 /* ~Да? Просто что?~ */ GOTO 9
  IF ~~ THEN REPLY #21253 /* ~Продолжай.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.0 7.1 8.0 8.1
  SAY #29340 /* ~Я уже и так сказал слишком много. Я вроде бы собирался продать тебе доспех. Нужен какой-нибудь?~ [BPE204] */
  IF ~~ THEN REPLY #29328 /* ~Да, покажи, что у тебя есть на продажу.~ */ DO ~StartStore("BPBREN02",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29341 /* ~Нет, на этом закончим.~ */ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",3)
Global("TIER","GLOBAL",3)
GlobalLT("LAST_BATTLE","GLOBAL",304)
!Global("BRENDAK_REVEAL","GLOBAL",1)
~ THEN BEGIN 10 // from: 27.5
  SAY #29342 /* ~<CHARNAME>, ты продолжаешь удивлять нас своими победами!~ [BPE301] */
  IF ~~ THEN REPLY #29343 /* ~Дай-ка мне взглянуть на твой новый ассортимент.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
StartStore("BPBREN03",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("BRENDAK_REVEAL","GLOBAL",0)
~ THEN REPLY #29344 /* ~А ты продолжаешь удивлять Магду своим отказом разговаривать с ней.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
SetGlobal("BRENDAK_REVEAL","GLOBAL",1)
StartCutSceneMode()
CreateVisualEffectObject("spdimndr","BPNAJIM")
PlaySound("EFF_M13")
SmallWait(15)
Activate("BPNAJIM")
SmallWait(75)
ActionOverride("BPNAJIM",StartDialogNoSet(Player1))
~ EXIT
  IF ~~ THEN REPLY #29345 /* ~Это всё, что мне хотелось услышать.~ */ DO ~SetGlobal("OPENING","LOCALS",3)
~ EXIT
END

IF ~  Global("BRENDAK_REVEAL","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #29346 /* ~Пусть это и была хитрость, но мне никогда не выпала бы другая возможность. Баэлот знает, как сильно я завишу от поддержки Магды во время этого тяжелого испытания. Он выдумал для меня настоящее мучение, пообещав, что убьет одного из моих родичей, если я скажу Магде хотя бы слово.~ [BPE304] */
  IF ~~ THEN DO ~SetGlobal("BRENDAK_REVEAL","GLOBAL",2)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #29347 /* ~И он пригрозил убивать еще по одному за каждое последующее слово, которое я скажу ей. Он мучил нас обоих одной подлой уловкой, поскольку знал, что мое молчание также разозлит ее.~ [BPE305] */
  IF ~~ THEN REPLY #29348 /* ~Это гнусно!~ */ GOTO 13
  IF ~~ THEN REPLY #29349 /* ~Какой хитрый трюк. Пожалуй, Баэлота не стоит недооценивать.~ */ GOTO 13
  IF ~~ THEN REPLY #29350 /* ~Но он же не предостерегал тебя от общения с кем-либо еще, так ведь?~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1
  SAY #29351 /* ~Его жестокость безгранична. И как бы Магда не злилась, я не мог ей объяснить, почему стал ее игнорировать. Но он никогда не запрещал мне общаться с кем-то еще.~ [BPE306] */
  IF ~~ THEN REPLY #29352 /* ~Кажется, я понимаю, к чему ты клонишь.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 12.2 13.0
  SAY #29353 /* ~Верно. Ты можешь рассказать ей правду про меня.~ [BPE307] */
  IF ~~ THEN REPLY #29354 /* ~Я подумаю над этим. А пока покажи мне свой новый ассортимент.~ */ DO ~StartStore("BPBREN03",LastTalkedToBy(Myself))
CreateVisualEffectObject("spdimndr","BPBAELOT")
SmallWait(15)
Activate("BPBAELOT")
~ EXIT
  IF ~~ THEN REPLY #29355 /* ~Я подумаю над этим. Всего хорошего.~ */ DO ~CreateVisualEffectObject("spdimndr","BPBAELOT")
SmallWait(15)
Activate("BPBAELOT")
~ EXIT
  IF ~~ THEN REPLY #29356 /* ~Нет, я не хочу в это ввязываться.~ */ GOTO 15
  IF ~~ THEN REPLY #29357 /* ~Нет, гораздо забавнее наблюдать за твоими трудностями.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.2 14.3
  SAY #29358 /* ~Пожалуйста, обдумай это еще раз! С твоим появлением на арене у нас впервые появилась надежда, что в один прекрасный день Баэлот будет повержен.~ [BPE308] */
  IF ~~ THEN DO ~CreateVisualEffectObject("spdimndr","BPBAELOT")
SmallWait(15)
Activate("BPBAELOT")
~ EXIT
END

IF ~  GlobalLT("OPENING","LOCALS",4)
Global("TIER","GLOBAL",3)
Global("LAST_BATTLE","GLOBAL",304)
~ THEN BEGIN 16 // from: 27.6
  SAY #29359 /* ~Приветствую тебя, победите<SONDAUGHTER> Темных Копей! Пусть Ладугвер защитит тебя в грядущей битве.~ [BPE401] */
  IF ~~ THEN REPLY #29360 /* ~Спасибо. Твоя поддержка ободряет.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 17
  IF ~~ THEN REPLY #29361 /* ~Знаешь ли, мне уже не раз приходилось сражаться за свою жизнь.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ GOTO 17
  IF ~~ THEN REPLY #29368 /* ~Давай посмотрим на твои новые доспехи.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
StartStore("BPBREN03",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #29322 /* ~Сейчас мне не нужны легкие доспехи. Всего хорошего.~ */ DO ~SetGlobal("OPENING","LOCALS",4)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #29362 /* ~Послушай, <GIRLBOY>... я, конечно, не должен к тебе вот так по-дружески обращаться, но тебе уже удалось столько сделать для боевого духа моего народа... могу я положиться на тебя?~ [BPE402] */
  IF ~~ THEN REPLY #29363 /* ~Что ты имеешь в виду?~ */ GOTO 19
  IF ~~ THEN REPLY #29364 /* ~Оказать услугу дуэргару? Ты что выжил из своего серого дворфского ума?~ */ GOTO 18
  IF ~~ THEN REPLY #29365 /* ~Пожалуй, это хорошая идея, совершить жест доброй воли между твоим и моим народом.~ */ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.1 19.2
  SAY #29366 /* ~Ну и ладно. Лучше бы я вообще не спрашивал.~ [BPE403] */
  IF ~~ THEN REPLY #29367 /* ~Мне пора идти.~ */ EXIT
  IF ~~ THEN REPLY #29368 /* ~Давай посмотрим на твои новые доспехи.~ */ DO ~StartStore("BPBREN03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.0 17.2
  SAY #29369 /* ~Мне сейчас запрещено общаться с Магдой, но тебе-то нет. Можешь передать ей послание от меня?~ [BPE404] */
  IF ~~ THEN REPLY #29370 /* ~С удовольствием.~ */ DO ~SetGlobal("BRENDAK_MESSAGE","GLOBAL",1)
~ GOTO 20
  IF ~~ THEN REPLY #1007 /* ~Почему нет?~ */ DO ~SetGlobal("BRENDAK_MESSAGE","GLOBAL",1)
~ GOTO 20
  IF ~~ THEN REPLY #29371 /* ~Забудь. Меня это не волнует.~ */ GOTO 18
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1
  SAY #29372 /* ~Скажи ей, что каждый день, когда я проходил мимо нее, не сказав ни слова, был для меня невыносимой мукой. Я молюсь Ладугверу, чтобы мы смогли вновь воссоединиться, освободившись от своего угнетателя.~ [BPE405] */
  IF ~~ THEN REPLY #29373 /* ~Кажется, ты уверен, что Баэлот будет свергнут.~ */ GOTO 21
  IF ~~ THEN REPLY #29374 /* ~Почему бы тебе самому не сказать ей это, когда я разберусь с Баэлотом?~ */ GOTO 22
  IF ~~ THEN REPLY #29375 /* ~Это всё, или в послании будет что-то еще? Просто я не слишком хорошо запоминаю длинный текст.~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #29376 /* ~До недавнего времени я не слишком на это надеялся. Наши надежды рухнули, когда однажды Баэлот одолел непревзойденного чемпиона бойцовых ям. Но что-то подсказывает мне, в этот раз всё будет по-другому.~ [BPE406] */
  IF ~~ THEN REPLY #29377 /* ~Я сделаю всё, что в моих силах.~ */ EXIT
  IF ~~ THEN REPLY #29378 /* ~Можешь на меня рассчитывать.~ */ EXIT
  IF ~~ THEN REPLY #29379 /* ~Покажи мне свои новые доспехи.~ */ DO ~StartStore("BPBREN03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #29380 /* ~Конечно, скажу. Но если со мной что-то случится в том хаосе, который обязательно начнется...~ [BPE407] */
  IF ~~ THEN REPLY #29381 /* ~Понимаю. Я передам твое послание Магде, можешь на меня рассчитывать.~ */ EXIT
  IF ~~ THEN REPLY #29382 /* ~В хаосе? Пф! Меня не пугает никакой хаос.~ */ EXIT
  IF ~~ THEN REPLY #29368 /* ~Давай посмотрим на твои новые доспехи.~ */ DO ~StartStore("BPBREN03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.2
  SAY #29383 /* ~Нет... Конечно, нет, у тебя и так полно забот в голове. Я не хотел навязываться.~ [BPE408] */
  IF ~~ THEN REPLY #29384 /* ~Всё в порядке. Забудь об этом.~ */ EXIT
  IF ~~ THEN REPLY #29385 /* ~Смотри, чтобы это не повторилось.~ */ EXIT
  IF ~~ THEN REPLY #29386 /* ~А теперь покажи мне свои новые доспехи.~ */ DO ~StartStore("BPBREN03",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #29387 /* ~Баэлот прекрасно знал, как мучить меня, удерживая в стороне от моей любимой Магды. Благодаря тебе, мы снова вместе и союз наш стал еще крепче.~ [BPTZ109] */
  IF ~~ THEN EXTERN ~BPMAGDA~ 26
END

IF ~~ THEN BEGIN 25 // from:
  SAY #29388 /* ~Магда как всегда права. Иди <CHARNAME> и захвати нашу благодарность с собой. Мы не сможем защитить тебя от нашего собственного народа.~ [BPTZ111] */
  IF ~~ THEN DO ~SetGlobalTimer("DINGUER_TIMER","OH9310",25)
~ EXTERN ~BPXITHIS~ 11
END

IF ~  Global("BAELOTH_DEFEATED","GLOBAL",1)
Global("BPMAGDA_DIALOG","GLOBAL",40)
~ THEN BEGIN 26 // from:
  SAY #29944 /* ~Беги, тупица! Мои собратья не станут больше терпеть присутствие посторонних!~ [BPTZ122] */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 27 // from:
  SAY #32141 /* ~Покупай, что надо, и быстро, у меня мало времени!~ */
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #29368 /* ~Давай посмотрим на твои новые доспехи.~ */ DO ~StartStore("BPBREN01",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #29368 /* ~Давай посмотрим на твои новые доспехи.~ */ DO ~StartStore("BPBREN02",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalGT("OPENING","LOCALS",2)
~ THEN REPLY #29368 /* ~Давай посмотрим на твои новые доспехи.~ */ DO ~StartStore("BPBREN03",LastTalkedToBy(Myself))
~ EXIT
  IF ~  Global("OPENING","LOCALS",1)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 0
  IF ~  Global("OPENING","LOCALS",2)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 6
  IF ~  Global("OPENING","LOCALS",3)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 10
  IF ~  Global("OPENING","LOCALS",4)
~ THEN REPLY #32149 /* ~О чём мы до этого говорили?~ */ GOTO 16
  IF ~~ THEN REPLY #29781 /* ~Мне ничего не надо. Я лучше пойду.~ */ EXIT
END
