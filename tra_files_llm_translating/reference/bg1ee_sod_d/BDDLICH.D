// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDLICH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDLICH~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #63763 /* ~Всё кончено, Колдхерт. Ты пережил трансформацию. Сохраняй свою филактерию и твоя нежизнь будет долгой.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(1)
~ EXTERN ~BDCOLDH~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #63765 /* ~Ты освободил меня от Сверхразума, и я, в свою очередь, дал тебе то, что ты хотел. Наше дело сделано. Остерегайся моего бывшего учителя - если он узнает о твоём существовании, он примет тебя так же, как и меня.~ */
  IF ~~ THEN EXTERN ~BDCOLDH~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #63767 /* ~Прощай, Колдхерт. Мы больше не увидимся.~ */
  IF ~  !PartyHasItem("BDMISC44")
~ THEN DO ~StartCutSceneMode()
CreateVisualEffectObject("SPDIMNDR","BDDLICH")
SmallWait(45)
Deactivate("BDDLICH")
Deactivate("CUTSPY")
EndCutSceneMode()
ActionOverride("BDCOLDH",MoveToPoint([4065.2187]))
MoveViewObject(Player1,INSTANT)
AddJournalEntry(64426,QUEST)
~ EXIT
  IF ~  PartyHasItem("BDMISC44")
~ THEN DO ~StartCutSceneMode()
CreateVisualEffectObject("SPDIMNDR","BDDLICH")
SmallWait(45)
Deactivate("BDDLICH")
Deactivate("CUTSPY")
EndCutSceneMode()
ActionOverride("BDCOLDH",MoveToPoint([4065.2187]))
MoveViewObject(Player1,INSTANT)
AddJournalEntry(64427,QUEST)
~ EXIT
END
