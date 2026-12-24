// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSEMAHL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSEMAHL~

IF ~~ THEN BEGIN 0 // from:
  SAY #64530 /* ~Семал должен говорить. <PRO_RACE> знает правду. Семал знает. Колдхерт делает темные вещи, когда он думает, что он один. Он думает, что Семал не знает, но Семал знает зло. Колдхерт зло. Он... он причинил боль Семал. Сказал Семал не говорить Аучлин и другим братьям...~ */
  IF ~~ THEN EXTERN ~BDDEEP~ 46
END

IF ~~ THEN BEGIN 1 // from:
  SAY #64529 /* ~Правду <PRO_RACE> знает. Семал знает. Колдхерт делает темные вещи, когда он думает, что он один. Он думает, что Семал не знает, но Семал знает зло. Колдхерт зло. Он... он причинил боль Семал. Сказал Семал не говорить Аучлин и другим братьям...~ */
  IF ~~ THEN EXTERN ~BDDEEP~ 64
END

IF ~~ THEN BEGIN 2 // from:
  SAY #63727 /* ~Семал должен сказать. Правду <PRO_RACE> знает. Семал знает. Лучше Колдхерту умереть. Лучше для Семала. Лучше для всех.~ */
  IF ~~ THEN EXTERN ~BDDEEP~ 78
END

IF ~~ THEN BEGIN 3 // from:
  SAY #63729 /* ~Колдхерт делает плохие вещи, когда думает, что остается один. Он думает, Семал не знает, но Семал знает зло. Колдхерт злой. Он вредил Семалу. Семал не говорил Аучлину и другим братьям...~ */
  IF ~~ THEN EXTERN ~BDDEEP~ 77
END

IF ~  Global("BD_DOD_HELPED_SEMAHL_FIGHT","GLOBAL",1)
Global("SPRITE_IS_DEADBDATKSEM","GLOBAL",5)
NumTimesTalkedTo(0)
~ THEN BEGIN 4 // from:
  SAY #63900 /* ~Ты... Ты спас Семала?~ */
  IF ~~ THEN REPLY #63901 /* ~Ты выглядишь так, будто тебе не помешает помощь.~ */ GOTO 6
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #63902 /* ~Я убил<PRO_HIMHER> монстров, напавших на тебя. Теперь остался только один монстр, но это ненадолго, уверяю.~ */ DO ~SetGlobal("bd_semahl_monster","MYAREA",1)
~ GOTO 5
  IF ~~ THEN REPLY #63903 /* ~Да. Ты же не заставишь меня пожалеть об этом?~ */ GOTO 6
  IF ~~ THEN REPLY #63904 /* ~Очевидно, ты не можешь за себя постоять. И тебе не стыдно, зверь?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.1 6.3
  SAY #63899 /* ~Не надо! Не бей Семала! Ты бьёшь Семала - Семал бьёт ТЕБЯ!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  Global("BD_DOD_HELPED_SEMAHL_FIGHT","GLOBAL",0)
Global("SPRITE_IS_DEADBDATKSEM","GLOBAL",5)
NumTimesTalkedTo(0)
~ THEN BEGIN 6 // from: 4.0 4.2 4.3
  SAY #63905 /* ~Все маленькие друзья Семала мертвы. Семал остался теперь один.~ */
  IF ~  !Dead("BDDEEP")
~ THEN REPLY #63906 /* ~Маленькие друзья? Ты имеешь в виду дварфов? Они не все мертвы, Семал. Я разговаривал с одним из них по имени Аучлин у входа в пещеру.~ */ DO ~AddJournalEntry(64425,QUEST)
~ GOTO 7
  IF ~  Dead("BDDEEP")
OR(3)
!Dead("BDDCLER1")
!Dead("BDDCLER2")
!Dead("BDDCLER3")
~ THEN REPLY #64544 /* ~Маленькие друзья? Ты имеешь в виду дварфов? Они не все мертвы, Семал. Не все из них.~ */ DO ~AddJournalEntry(64425,QUEST)
~ GOTO 7
  IF ~~ THEN REPLY #63907 /* ~Не оставайся в этом месте, Семал. Ты слишком нежная душа, чтобы остаться во тьме. Ищи свой собственный вид, и, возможно, ты найдёшь немного покоя.~ */ DO ~AddJournalEntry(64425,QUEST)
~ GOTO 8
  IF ~  Alignment(Player1,MASK_GOOD)
~ THEN REPLY #63908 /* ~У такого существа, как ты, не может быть друзей. Ты мерзость, и я не позволю тебе прожить ни минутой больше.~ */ DO ~SetGlobal("bd_semahl_monster","MYAREA",1)
~ GOTO 5
  IF ~~ THEN REPLY #63909 /* ~Все умирают... в том числе и ты, если сейчас же не скроешься с моих глаз.~ */ DO ~AddJournalEntry(64425,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #63910 /* ~Они живы. Друзья Семала живы! Ох, ох, Семал, иди, иди, посмотри на них сейчас. Спасибо, маленький приятель, спасибо от Семала!~ */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[1130.1815])
SetGlobal("bd_retreat","locals",1)
SetGlobal("bd_combat","locals",0)
SetGlobal("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
AddexperienceParty(3000)
~ EXIT
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[1130.1815])
SetGlobal("bd_retreat","locals",1)
SetGlobal("bd_combat","locals",0)
SetGlobal("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
AddexperienceParty(3000)
~ EXTERN ~BDVICONJ~ 154
END

IF ~~ THEN BEGIN 8 // from: 6.2 6.4
  SAY #63914 /* ~Семал идёт, Семал идёт...~ */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[1130.1815])
SetGlobal("bd_retreat","locals",1)
SetGlobal("bd_combat","locals",0)
SetGlobal("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
AddexperienceParty(3000)
~ EXIT
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[1130.1815])
SetGlobal("bd_retreat","locals",1)
SetGlobal("bd_combat","locals",0)
SetGlobal("BD_DOD_SAVED_SEMAHL","GLOBAL",1)
AddexperienceParty(3000)
~ EXTERN ~BDVICONJ~ 154
END

IF ~  Global("BD_DOD_SEMAHL_REUNITED","MYAREA",1)
~ THEN BEGIN 9 // from:
  SAY #64706 /* ~Друзья!~ */
  IF ~  Range("BDDCLER1",50)
!Dead("BDDCLER1")
~ THEN EXTERN ~BDDCLER~ 9
  IF ~  Range("BDDCLER2",50)
!Dead("BDDCLER2")
~ THEN EXTERN ~BDDCLER~ 9
  IF ~  Range("BDDCLER3",50)
!Dead("BDDCLER3")
~ THEN EXTERN ~BDDCLER~ 9
  IF ~  Range("BDDEEP",50)
!Dead("BDDEEP")
~ THEN EXTERN ~BDDEEP~ 100
END

IF ~~ THEN BEGIN 10 // from:
  SAY #64709 /* ~Маленький друг жив. Семал жив. Это хороший день. Лучше, чем раньше. Хороший!~ */
  IF ~~ THEN DO ~AddJournalEntry(64744,QUEST)
SetGlobal("BD_DOD_SEMAHL_REUNITED","MYAREA",2)
~ EXIT
  IF ~  Range("BDDARAN",50)
!Dead("BDDARAN")
~ THEN DO ~AddJournalEntry(64744,QUEST)
SetGlobal("BD_DOD_SEMAHL_REUNITED","MYAREA",2)
~ EXTERN ~BDDARAN~ 55
END

IF ~  Global("BD_DOD_SEMAHL_REUNITED","MYAREA",2)
~ THEN BEGIN 11 // from:
  SAY #64948 /* ~Семал снова нашёл маленьких друзей. Счастлив теперь. И грустно за маленьких друзей, которые уже ушли. Семал счастлив и Семалу грустно.~ */
  IF ~~ THEN REPLY #64949 /* ~Утешься о тех, кто ушли. Не всем так повезло, как тебе.~ */ GOTO 12
  IF ~~ THEN REPLY #64950 /* ~Тебе воздастся за твою доброту, Семал.~ */ GOTO 13
  IF ~~ THEN REPLY #64951 /* ~То, что ты чувствуешь, мало что для меня значит. Точнее - совсем ничего.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.2
  SAY #64952 /* ~Будь как Семал. Будь счастлив. Не будь как Семал, не грусти. Счастлив лучше. Иди, будь счастлив сейчас.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #64953 /* ~Счастлив лучше, чем грустно. Будь счастлив. Иди, будь счастлив сейчас.~ */
  IF ~~ THEN EXIT
END
