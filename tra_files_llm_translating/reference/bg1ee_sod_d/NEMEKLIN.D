// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEMEKLIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEMEKLIN~

IF ~  IfValidForPartyDialogue("neera")
~ THEN BEGIN 0 // from:
  SAY #28227 /* ~ТЫ! Я тебя нашел! Ты вороватая дырка гоблинской задницы! Вздумалось, что сможешь удрать, да? Что ж, от Меклина так просто не уйти! Отдавай мои деньги, Нира!~ [NEE1] */
  IF ~  !IsGabber("neera")
~ THEN REPLY #28228 /* ~И кто же ты такой, полурослик?~ */ GOTO 1
  IF ~  IsGabber("neera")
~ THEN EXTERN ~NEERAJ~ 113
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #28229 /* ~К тебе я претензий не имею! Я хочу забрать свой должок, и ворюга с острыми ушами мне в этом поможет!~ [NEE2] */
  IF ~  !InParty("KHALID")
!InParty("XAN")
!InParty("CORAN")
!InParty("JAHEIRA")
!InParty("KIVAN")
!InParty("VICONIA")
~ THEN EXTERN ~NEERAJ~ 113
  IF ~  InParty("KHALID")
~ THEN EXTERN ~KHALIJ~ 6
  IF ~  InParty("XAN")
!InParty("KHALID")
~ THEN EXTERN ~XANJ~ 2
  IF ~  InParty("CORAN")
!InParty("KHALID")
!InParty("XAN")
~ THEN EXTERN ~CORANJ~ 9
  IF ~  InParty("JAHEIRA")
!InParty("CORAN")
!InParty("KHALID")
!InParty("XAN")
~ THEN EXTERN ~JAHEIJ~ 8
  IF ~  InParty("KIVAN")
!InParty("JAHEIRA")
!InParty("CORAN")
!InParty("KHALID")
!InParty("XAN")
~ THEN EXTERN ~KIVANJ~ 6
  IF ~  InParty("VICONIA")
!InParty("KIVAN")
!InParty("JAHEIRA")
!InParty("CORAN")
!InParty("KHALID")
!InParty("XAN")
~ THEN EXTERN ~VICONJ~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28230 /* ~Не ты! Уйди в сторону!~ [NEE2B] */
  IF ~  !InParty("XAN")
!InParty("CORAN")
!InParty("JAHEIRA")
!InParty("KIVAN")
!InParty("VICONIA")
~ THEN REPLY #28231 /* ~Так, минутку!~ */ EXTERN ~NEERAJ~ 113
  IF ~  InParty("XAN")
~ THEN REPLY #28231 /* ~Так, минутку!~ */ EXTERN ~XANJ~ 2
  IF ~  InParty("CORAN")
!InParty("XAN")
~ THEN REPLY #28231 /* ~Так, минутку!~ */ EXTERN ~CORANJ~ 9
  IF ~  InParty("JAHEIRA")
!InParty("CORAN")
!InParty("XAN")
~ THEN REPLY #28231 /* ~Так, минутку!~ */ EXTERN ~JAHEIJ~ 8
  IF ~  InParty("KIVAN")
!InParty("JAHEIRA")
!InParty("CORAN")
!InParty("XAN")
~ THEN REPLY #28231 /* ~Так, минутку!~ */ EXTERN ~KIVANJ~ 6
  IF ~  InParty("VICONIA")
!InParty("KIVAN")
!InParty("JAHEIRA")
!InParty("CORAN")
!InParty("XAN")
~ THEN REPLY #28231 /* ~Так, минутку!~ */ EXTERN ~VICONJ~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #28232 /* ~Проклятье, я ничего не имею против тебя! Мне нужен кое-кто еще!~ [NEE2D] */
  IF ~  !InParty("CORAN")
!InParty("JAHEIRA")
!InParty("KIVAN")
!InParty("VICONIA")
~ THEN REPLY #28233 /* ~Послушай, мы можем...~ */ EXTERN ~NEERAJ~ 113
  IF ~  InParty("CORAN")
~ THEN REPLY #28233 /* ~Послушай, мы можем...~ */ EXTERN ~CORANJ~ 9
  IF ~  InParty("JAHEIRA")
!InParty("CORAN")
~ THEN REPLY #28233 /* ~Послушай, мы можем...~ */ EXTERN ~JAHEIJ~ 8
  IF ~  InParty("KIVAN")
!InParty("JAHEIRA")
!InParty("CORAN")
~ THEN REPLY #28233 /* ~Послушай, мы можем...~ */ EXTERN ~KIVANJ~ 6
  IF ~  InParty("VICONIA")
!InParty("KIVAN")
!InParty("JAHEIRA")
!InParty("CORAN")
~ THEN REPLY #28233 /* ~Послушай, мы можем...~ */ EXTERN ~VICONJ~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28234 /* ~Нет, если ты не подлая воровка! Я и не собирался с тобой разговаривать!~ [NEE2F] */
  IF ~  !InParty("JAHEIRA")
!InParty("KIVAN")
!InParty("VICONIA")
~ THEN REPLY #28235 /* ~Может, перестанешь на секунду так орать, чтобы...~ */ EXTERN ~NEERAJ~ 113
  IF ~  InParty("JAHEIRA")
~ THEN REPLY #28235 /* ~Может, перестанешь на секунду так орать, чтобы...~ */ EXTERN ~JAHEIJ~ 8
  IF ~  InParty("KIVAN")
!InParty("JAHEIRA")
~ THEN REPLY #28235 /* ~Может, перестанешь на секунду так орать, чтобы...~ */ EXTERN ~KIVANJ~ 6
  IF ~  InParty("VICONIA")
!InParty("KIVAN")
!InParty("JAHEIRA")
~ THEN REPLY #28235 /* ~Может, перестанешь на секунду так орать, чтобы...~ */ EXTERN ~VICONJ~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #28236 /* ~Плевать я хотел на твой посох, женщина! Я говорил не о твоих острых ушах!~ [NEE2H] */
  IF ~  !InParty("KIVAN")
!InParty("VICONIA")
~ THEN REPLY #28237 /* ~Умерь свой пыл, мелкий...~ */ EXTERN ~NEERAJ~ 113
  IF ~  InParty("KIVAN")
~ THEN REPLY #28237 /* ~Умерь свой пыл, мелкий...~ */ EXTERN ~KIVANJ~ 6
  IF ~  InParty("VICONIA")
!InParty("KIVAN")
~ THEN REPLY #28237 /* ~Умерь свой пыл, мелкий...~ */ EXTERN ~VICONJ~ 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #28238 /* ~Я даже не знаю, кто ты! Замолкни! Мне нужна вон та девка!~ [NEE2J] */
  IF ~  !InParty("VICONIA")
~ THEN REPLY #28239 /* ~Может, я просто...~ */ EXTERN ~NEERAJ~ 113
  IF ~  InParty("VICONIA")
~ THEN REPLY #28239 /* ~Может, я просто...~ */ EXTERN ~VICONJ~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #28240 /* ~Я это не тебе! О боги, вы просто непробиваемые! Мне нужна лишь одна девка!~ [NEE2M] */
  IF ~~ THEN REPLY #28241 /* ~Нира?~ */ EXTERN ~NEERAJ~ 113
END

IF ~~ THEN BEGIN 8 // from:
  SAY #28242 /* ~Заклинаний!? ТЫ НАЦЕПИЛА ГОРШОК МНЕ НА ГОЛОВУ И БИЛА ПО НЕМУ, ПОКА Я НЕ ПОТЕРЯЛ СОЗНАНИЕ, ТУПАЯ БАБА! Хватит болтовни! Я хочу назад деньги, которые ты украла, или я их сам вытащу из твоей мягкой эльфийской промежности!~ [NEE4] */
  IF ~~ THEN EXTERN ~NEERAJ~ 114
END

IF ~~ THEN BEGIN 9 // from:
  SAY #28243 /* ~Там было больше двух сотен золотых! Ты вырубила меня и убежала ночью после того, как рассказала сказку о бегстве от злобных волшебников, тем самым усыпив мою бдительность. Что в этот раз наплетешь? Дракон всё сожрал? Тьфу! Отдавай мое золото или получишь кинжалом промеж ребер!~ [NEE6] */
  IF ~~ THEN EXTERN ~NEERAJ~ 115
END

IF ~~ THEN BEGIN 10 // from:
  SAY #28244 /* ~О, думаю, ты знаешь. Пришло время расплаты, сучка!~ [NEE13] */
  IF ~~ THEN DO ~ChangeAIScript("OHTHDD01",CLASS)
SetGlobal("NEMEKIN_ENCOUNTER","AR0200",1)
Enemy()
StartCutSceneMode()
StartCutScene("CUTNE2A")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #28245 /* ~Мне плевать, работай ты хоть посудомойкой в какой-нибудь гоблинской дыре! Если я не получу свои деньги прямо сейчас, я порежу тебя на куски! Уверен, я смогу найти покупателя на пару эльфийских ушей, даже если отдам их за бесценок!~ [NEE14] */
  IF ~~ THEN REPLY #28246 /* ~Можешь попробовать.~ */ GOTO 15
  IF ~  PartyGoldGT(199)
~ THEN REPLY #28247 /* ~А если я оплачу ее долг?~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from:
  SAY #28248 /* ~О! Куриные кости, значит? Понятно. Что ж, думаю, теперь моя очередь. ВЫКИНЬ ДУРЬ ИЗ СВОЕЙ ГОЛОВЫ И ДАВАЙ СЮДА МОИ ДЕНЬГИ!~ [NEE15] */
  IF ~~ THEN REPLY #28249 /* ~Боюсь, не повезло тебе, Меклин.~ */ GOTO 15
  IF ~  PartyGoldGT(199)
~ THEN REPLY #28250 /* ~А если я оплачу долг Ниры?~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.1 12.1
  SAY #28251 /* ~Мне без разницы, от кого я получу деньги, я просто хочу их вернуть! Все 200 золотых! Плати, или она отправится... кое-куда. Туда, куда попадают долбаные эльфы после того, как их выпотрошат!~ [NEE16] */
  IF ~~ THEN REPLY #28252 /* ~Хорошо, забирай деньги и уходи.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #28253 /* ~Хм! Рад был встрече, Нира. Пока что я пойду. Но если поймаю тебя, когда опять ты будешь что-то разнюхивать возле меня, я вырежу твое маленькое черное сердце.~ [NEE17] */
  IF ~~ THEN DO ~TakePartyGold(200)
SetGlobal("NEMEKIN_ENCOUNTER","AR0200",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.0 12.0
  SAY #28254 /* ~Тогда останется от вас кучка окровавленных костей!~ [NEE18] */
  IF ~~ THEN DO ~ChangeAIScript("OHTHDD01",CLASS)
SetGlobal("NEMEKIN_ENCOUNTER","AR0200",1)
Enemy()
StartCutSceneMode()
StartCutScene("CUTNE2A")
~ EXIT
END
