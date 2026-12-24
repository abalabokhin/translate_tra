// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ANGELO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ANGELO~

IF ~~ THEN BEGIN 0 // from:
  SAY #2135 /* ~Итак, убийца с дурной славой наконец-то предстанет перед лицом правосудия. Я Анджело, главнокомандующий Пламенного Кулака. Я буду твоим судьей, присяжными и палачом. До чего же это банально.~ [ANGEL01] */
  IF ~  NumInPartyAliveGT(1)
NumInPartyAliveLT(6)
~ THEN REPLY #2144 /* ~Ты не главнокомандующий Пламенного Кулака. Это звание принадлежит герцогу Эльтану, и именно он заслуживает его. А ты, самозванец, причем уродливый и вонючий. Лоботомированный гибберлинг стал бы предводителем лучше, чем ты.~ */ GOTO 1
  IF ~  NumInPartyAlive(6)
~ THEN REPLY #2144 /* ~Ты не главнокомандующий Пламенного Кулака. Это звание принадлежит герцогу Эльтану, и именно он заслуживает его. А ты, самозванец, причем уродливый и вонючий. Лоботомированный гибберлинг стал бы предводителем лучше, чем ты.~ */ GOTO 9
  IF ~  NumInPartyAlive(1)
~ THEN REPLY #2144 /* ~Ты не главнокомандующий Пламенного Кулака. Это звание принадлежит герцогу Эльтану, и именно он заслуживает его. А ты, самозванец, причем уродливый и вонючий. Лоботомированный гибберлинг стал бы предводителем лучше, чем ты.~ */ GOTO 4
  IF ~~ THEN REPLY #2145 /* ~Эй, хватит уже. Я ведь знаю, что ты работаешь на Саревока. Я заплачу тебе больше, если отпустишь меня.~ */ GOTO 2
  IF ~~ THEN REPLY #2146 /* ~Смейся, Анджело. Когда ты будешь рыдать лежа на полу, а твои руки и ноги положат рядом с телом, вот тогда мы посмотрим, кто будет смеяться последним, хе-хе.~ */ GOTO 3
  IF ~~ THEN REPLY #11281 /* ~А ты не мог бы просто меня отпустить? Ну, пожалуйста, пожалуйста, пожалуйста? Я никому ничего не скажу. Честное слово. Очень прошу? Тебе ведь это не сложно.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #2136 /* ~В твоих словах есть доля правды. Жаль, что ты говоришь это только для того, чтобы пробудить во мне гнев. Убейте кого-нибудь! Мне всё равно, кого именно!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([1011.757]))
ActionOverride("FLAME4",FaceObject(Player2))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player2,100,PIERCING))
Wait(2)
Kill(Player2)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  InParty(Player3)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([905.709]))
ActionOverride("FLAME4",FaceObject(Player3))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player3,100,PIERCING))
Wait(2)
Kill(Player3)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  InParty(Player4)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([877.681]))
ActionOverride("FLAME4",FaceObject(Player4))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player4,100,PIERCING))
Wait(2)
Kill(Player4)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  InParty(Player5)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([1080.779]))
ActionOverride("FLAME4",FaceObject(Player5))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player5,100,PIERCING))
Wait(2)
Kill(Player5)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  InParty(Player6)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([1080.779]))
ActionOverride("FLAME4",FaceObject(Player6))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player6,100,PIERCING))
Wait(2)
Kill(Player6)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  InParty("Sharteel")
~ THEN DO ~SetGlobal("KillPC","GLOBAL",7)
~ EXTERN ~SHARTJ~ 0
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #2137 /* ~Прекрасная идея — обратиться к жадности в моем сердце, но тебе это не удалось. Я не настолько глуп, чтобы перейти дорогу кому-то вроде Саревока, подобные глупости больше свойственны тебе.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.4
  SAY #2138 /* ~Хм, ладно. Стража, увести в камеру.~ */
  IF ~~ THEN DO ~AddJournalEntry(26841,QUEST)
StartCutSceneMode()
FadeToColor([20.0],0)
Wait(1)
MoveViewPoint([1298.216],INSTANT)
ActionOverride(Player1,JumpToPoint([1298.216]))
ActionOverride(Player1,Face(SSE))
ActionOverride(Player2,JumpToPoint([1222.304]))
ActionOverride(Player2,Face(SSE))
ActionOverride(Player3,JumpToPoint([1134.397]))
ActionOverride(Player3,Face(SSE))
ActionOverride(Player4,JumpToPoint([1610.375]))
ActionOverride(Player4,Face(NW))
ActionOverride(Player5,JumpToPoint([1519.458]))
ActionOverride(Player5,Face(NW))
ActionOverride(Player6,JumpToPoint([1441.544]))
ActionOverride(Player6,Face(NW))
FadeFromColor([20.0],0)
Wait(1)
EndCutSceneMode()
ActionOverride("FLAME1",DestroySelf())
ActionOverride("FLAME2",DestroySelf())
ActionOverride("FLAME3",DestroySelf())
ActionOverride("FLAME4",DestroySelf())
DestroySelf()
~ EXIT
  IF ~  InParty("Sharteel")
~ THEN DO ~AddJournalEntry(26841,QUEST)
~ EXTERN ~SHARTJ~ 0
END

IF ~  Global("KillPC","GLOBAL",7)
~ THEN BEGIN 4 // from: 0.2 0.5 2.0
  SAY #2139 /* ~А теперь, когда мы покончили с любезностями, я приму решение. Я долго размышлял над тем, какой вынести приговор, если ты попадешь в мои руки. Выбор очевиден. По обвинениям в убийстве, грабеже, поджогах, насилии и многих других различных преступлениях, я приговариваю тебя к казни через повешение, которая произойдет на центральной торговой площади.~ */
  IF ~~ THEN DO ~AddJournalEntry(26842,QUEST)
AddJournalEntry(26841,QUEST)
StartCutSceneMode()
FadeToColor([20.0],0)
Wait(1)
MoveViewPoint([1298.216],INSTANT)
ActionOverride(Player1,JumpToPoint([1298.216]))
ActionOverride(Player1,Face(SSE))
ActionOverride(Player2,JumpToPoint([1222.304]))
ActionOverride(Player2,Face(SSE))
ActionOverride(Player3,JumpToPoint([1134.397]))
ActionOverride(Player3,Face(SSE))
ActionOverride(Player4,JumpToPoint([1610.375]))
ActionOverride(Player4,Face(NW))
ActionOverride(Player5,JumpToPoint([1519.458]))
ActionOverride(Player5,Face(NW))
ActionOverride(Player6,JumpToPoint([1441.544]))
ActionOverride(Player6,Face(NW))
Wait(1)
FadeFromColor([20.0],0)
EndCutSceneMode()
ActionOverride("FLAME1",DestroySelf())
ActionOverride("FLAME2",DestroySelf())
ActionOverride("FLAME3",DestroySelf())
ActionOverride("FLAME4",DestroySelf())
DestroySelf()
~ EXIT
  IF ~  InParty("Sharteel")
~ THEN DO ~AddJournalEntry(26842,QUEST)
AddJournalEntry(26841,QUEST)
~ EXTERN ~SHARTJ~ 0
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2140 /* ~Кто смеет перебивать меня?~ */
  IF ~~ THEN EXTERN ~SHARTJ~ 1
END

IF ~~ THEN BEGIN 6 // from:
  SAY #2141 /* ~Я не знаю такую особу. Ты меня с кем-то перепутала, или ты просто помешалась. Стража! Отвести их в камеру.~ */
  IF ~~ THEN DO ~SetGlobal("KillPC","GLOBAL",8)
StartCutSceneMode()
FadeToColor([20.0],0)
Wait(1)
MoveViewPoint([641.914],INSTANT)
CreateCreature("cutspy",[584.1190],S)
ActionOverride(Player1,JumpToPoint([641.914]))
ActionOverride(Player1,Face(SSE))
ActionOverride(Player2,JumpToPoint([538.1010]))
ActionOverride(Player2,Face(SSE))
ActionOverride(Player3,JumpToPoint([910.1082]))
ActionOverride(Player3,Face(NW))
ActionOverride(Player4,JumpToPoint([817.1169]))
ActionOverride(Player4,Face(NW))
ActionOverride(Player5,JumpToPoint([732.1258]))
ActionOverride(Player5,Face(NW))
ActionOverride(Player6,JumpToPoint([641.1340]))
ActionOverride(Player6,Face(NW))
ActionOverride("sharteel",JumpToPoint([457.1137]))
ActionOverride("sharteel",Face(SSE))
Wait(1)
StartCutScene("Capcut05")
~ EXIT
END

IF ~  Global("KillPC","GLOBAL",8)
~ THEN BEGIN 7 // from:
  SAY #2142 /* ~Здравствуй, Шар-Тил. Похоже, тебе наконец-то удалось найти того, кто разделяет твои вкусы. Я не отвечу ни на один из твоих вопросов. Наше общее прошлое — единственная причина, почему сейчас я это делаю, Шар. Вас обвинят в убийстве стражников, так что я должен поспешить. Прощай, Шар, надеюсь, мы больше никогда не встретимся.~ */
  IF ~~ THEN DO ~EraseJournalEntry(26843)
EraseJournalEntry(26844)
EraseJournalEntry(26845)
EraseJournalEntry(26841)
EraseJournalEntry(26842)
EraseJournalEntry(26846)
ClearAllActions()
StartCutSceneMode()
StartCutScene("Capcut04")
~ SOLVED_JOURNAL #26847 /* ~Наперекор закону
Оказалось, что Шар-Тил — дочь командира Анджело Досана. Поэтому он нас отпустил, хотя боюсь, это единственный раз, когда он сделал одолжение. Нужно быть осторожнее, чтобы не попасться снова.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 8 // from:
  SAY #2143 /* ~Преступн<MANWOMAN> у вас? Отлично. Приговор вы знаете. Приведите его в исполнение как можно быстрее.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.1
  SAY #2136 /* ~В твоих словах есть доля правды. Жаль, что ты говоришь это только для того, чтобы пробудить во мне гнев. Убейте кого-нибудь! Мне всё равно, кого именно!~ */
  IF ~  RandomNum(5,5)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([1011.757]))
ActionOverride("FLAME4",FaceObject(Player2))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player2,100,PIERCING))
Wait(2)
Kill(Player2)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  RandomNum(5,4)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([905.709]))
ActionOverride("FLAME4",FaceObject(Player3))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player3,100,PIERCING))
Wait(2)
Kill(Player3)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  RandomNum(5,3)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([877.681]))
ActionOverride("FLAME4",FaceObject(Player4))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player4,100,PIERCING))
Wait(2)
Kill(Player4)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  RandomNum(5,2)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([1080.779]))
ActionOverride("FLAME4",FaceObject(Player5))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player5,100,PIERCING))
Wait(2)
Kill(Player5)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  RandomNum(5,1)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("KillPC","GLOBAL",7)
ActionOverride("FLAME4",MoveToPoint([1080.779]))
ActionOverride("FLAME4",FaceObject(Player6))
ActionOverride("FLAME4",SetSequence(SEQ_ATTACK_SLASH))
ActionOverride("FLAME4",ApplyDamagePercent(Player6,100,PIERCING))
Wait(2)
Kill(Player6)
Wait(2)
EndCutSceneMode()
StartDialogNoSet([PC])
~ EXIT
  IF ~  InParty("Sharteel")
~ THEN DO ~SetGlobal("KillPC","GLOBAL",7)
~ EXTERN ~SHARTJ~ 0
END
