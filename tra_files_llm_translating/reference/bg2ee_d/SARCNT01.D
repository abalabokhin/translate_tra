// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARCNT01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARCNT01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #64495 /* ~Yes. He is the one... Mateo. He is the... traitor.~ [SARCNT12] */
  IF ~~ THEN EXTERN ~SARMAT01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #64498 /* ~I am certain. Before my beloved son, Ardic... disappeared, he told me he had witnessed... Mateo... opening the gate.~ [SARCNT13] */
  IF ~~ THEN EXTERN ~SARKIS01~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #64501 /* ~Yes, please... take me away from this place.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ActionOverride("sarkis01",Wait(3))
ActionOverride("sarkis01",CloseDoor("Secret1"))
ActionOverride("sarkis01",Lock("Secret1"))
ActionOverride("sarkis01",Wait(1))
ActionOverride("sarkis01",StartDialogNoSet(Player1))
ActionOverride("sarmat01",Unlock("Secret1"))
ActionOverride("sarmat01",OpenDoor("Secret1"))
ActionOverride("sarIPg01",MoveToPoint([553.212]))
ActionOverride("sarIPg02",MoveToPoint([553.212]))
ActionOverride("sarmat01",MoveToPoint([553.212]))
ActionOverride("sarIPg01",DestroySelf())
ActionOverride("sarIPg02",DestroySelf())
ActionOverride("sarmat01",DestroySelf())
ActionOverride("sarIPg03",MoveToPoint([658.398]))
ActionOverride("sarIPg04",MoveToPoint([658.398]))
ActionOverride("sarIPg03",DestroySelf())
ActionOverride("sarIPg04",DestroySelf())
MoveToPoint([658.398])
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 4.0 4.4
  SAY #64503 /* ~My son is... missing, my husband banished by Gromnir. Please just leave me alone with my grief.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 20 19 18 even though they appear after this state */
~Global("KiserJob","GLOBAL",0)
Global("CountessJob","GLOBAL",0)
!Dead("sarkis01")~ THEN BEGIN 4 // from:
  SAY #64507 /* ~Please, I have nothing to say to you.~ */
  IF ~Global("MateoJob","GLOBAL",0)~ THEN GOTO 3
  IF ~Global("MateoJob","GLOBAL",1)~ THEN REPLY #64508 /* ~Please, my lady. I have spoken with Mateo.~ */ GOTO 5
  IF ~Global("MateoJob","GLOBAL",1)~ THEN REPLY #64509 /* ~I know Mateo has been falsely accused, you old hag!~ */ GOTO 6
  IF ~Global("MateoJob","GLOBAL",1)~ THEN REPLY #64510 /* ~Why have you betrayed your son's dearest friend with your false accusations?~ */ GOTO 6
  IF ~!Dead("gromnir")
Global("MateoJob","GLOBAL",1)~ THEN REPLY #64566 /* ~Countess, do you know any way I can get in to the castle to see Gromnir?~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #64511 /* ~Oh, Mateo! *Sob* Forgive me—I had no choice. I could not bear to lose my son.~ */
  IF ~~ THEN REPLY #64513 /* ~How does accusing Mateo of treason and murder help your son?~ */ GOTO 6
  IF ~~ THEN REPLY #64514 /* ~I won't let an innocent man suffer for your actions, woman! ~ */ GOTO 6
  IF ~~ THEN REPLY #64515 /* ~Okay, I want the whole story—NOW!~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.2 4.3 5.0 5.1 5.2
  SAY #64512 /* ~I... I was forced to do this. By Kiser Jhaeri. He has kidnapped my boy, Ardic! He said if I accused Mateo, he would return my son to me.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #64525 /* ~But now he has gone back on his word. He says he will keep my son to guarantee my silence. I fear... I fear the worst—that Kiser has no intention of ever returning my son.~ */
  IF ~~ THEN REPLY #64527 /* ~What treachery! Kiser Jhaeri must face the wrath of justice!~ */ GOTO 8
  IF ~~ THEN REPLY #64529 /* ~What a snake. I can kill him for you, if you want.~ */ GOTO 8
  IF ~~ THEN REPLY #64530 /* ~You should have just stuck a dagger in his belly when this whole thing started.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #64551 /* ~No! Kiser must not be harmed, I beg you. He is the only one who knows where my son is.~ */
  IF ~~ THEN REPLY #64553 /* ~So what would you have me do?~ */ GOTO 9
  IF ~~ THEN REPLY #64555 /* ~Letting Kiser get away with this is not going to get you your son back, Countess.~ */ GOTO 9
  IF ~~ THEN REPLY #64556 /* ~So you just want to leave Mateo to rot in prison? Fine by me.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1 8.2
  SAY #64558 /* ~I... I don't know what to do. I wish Mateo to be free. I wish Kiser to be punished. But most of all, I just wish my son was safe by my side.~ */
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Korgan")~ THEN GOTO 10
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 14
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #64559 /* ~I have little to reward you with, but perhaps... perhaps you could go to Kiser's home and speak with him. Maybe somehow you can convince him to release my son.~ */
  IF ~~ THEN REPLY #64560 /* ~Is there anything else you can tell me?~ */ DO ~SetGlobal("CountessJob","GLOBAL",1)~ UNSOLVED_JOURNAL #65031 /* ~Betrayal at the gates

Countess Santele's son, Ardic, has been abducted. Kiser Jhaeri, the kidnapper, forced the countess to accuse Mateo of treachery if she ever hoped to see Ardic again. The countess did as ordered, but her son has not been returned. With nothing left to lose, she wants me to speak to Kiser—but she is afraid that if Kiser is harmed, her son will suffer.~ */ GOTO 12
END

IF WEIGHT #4 /* Triggers after states #: 20 19 18 even though they appear after this state */
~Global("KiserJob","GLOBAL",0)
Global("CountessJob","GLOBAL",1)
!Dead("sarkis01")~ THEN BEGIN 11 // from:
  SAY #64562 /* ~You... you have returned? Have you spoken with Kiser yet?~ [SARCNT10] */
  IF ~~ THEN REPLY #64563 /* ~No, I have not spoken with him yet.~ */ GOTO 12
  IF ~~ THEN REPLY #64564 /* ~Not yet. Is there anything else you can tell me?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.0 11.0 11.1
  SAY #64565 /* ~I have nothing else I can tell you. Please, go to Kiser's home and speak with him.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 20 19 18 even though they appear after this state */
~OR(2)
Global("KiserJob","GLOBAL",1)
Dead("sarkis01")
~ THEN BEGIN 13 // from:
  SAY #64567 /* ~You... do you bring me news of my son?~ [SARCNT11] */
  IF ~!Dead("sarkis01")
~ THEN REPLY #64568 /* ~Kiser will return Ardic if I kill the wizard Errard.~ */ GOTO 16
  IF ~Dead("sarkis01")
~ THEN REPLY #64570 /* ~Kiser Jhaeri is dead, but I still do not know where your son is.~ */ GOTO 15
  IF ~Global("KiserEvil","GLOBAL",1)
!Dead("sarkis01")
~ THEN REPLY #64571 /* ~Sorry, Countess. Kiser made me an offer I can't refuse—eliminate the only witness!~ */ GOTO 14
  IF ~Global("KiserEvil","GLOBAL",1)
!Dead("sarkis01")
~ THEN REPLY #64576 /* ~Kiser wants you dead, Countess. I came to warn you.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.2
  SAY #64573 /* ~Help! Guards, protect me!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Valygar")~ THEN DO ~CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
Enemy()
~ EXIT
  IF ~IsValidForPartyDialog("Mazzy")
~ THEN DO ~CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
Enemy()
~ EXTERN ~MAZZY25J~ 9
  IF ~IsValidForPartyDialog("Valygar")~ THEN DO ~CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
Enemy()
~ EXTERN ~VALYG25J~ 20
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
Enemy()
~ EXTERN ~MINSC25J~ 11
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
Enemy()
~ EXTERN ~KELDO25J~ 14
  IF ~IsValidForPartyDialog("Jaheira")~ THEN DO ~CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
Enemy()
~ EXTERN ~JAHEI25J~ 41
  IF ~  IfValidForPartyDialogue("Anomen")
Alignment("Anomen",MASK_GOOD)
~ THEN DO ~CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
CreateCreatureObjectOffScreen("sargrd03",Myself(),0,0,0)
Enemy()
~ EXTERN ~ANOME25J~ 35
END

IF ~~ THEN BEGIN 15 // from: 13.1 13.3 17.0
  SAY #64579 /* ~No! No, this cannot be! You... please go speak to the wizard Errard. You will find him manning the walls of the town. Maybe... maybe he knows a way to yet save my son.~ */
  IF ~~ THEN DO ~SetGlobal("KiserJob","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.0
  SAY #64580 /* ~No—you must not do such a thing! Errard is a good man—only his intervention spared me and my son from Gromnir's wrath when he had my husband banished. ~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #64581 /* ~Only Errard's magic protects Saradush right now—if the wizard is slain, the city is as good as doomed! Oh, is there no hope?~ */
  IF ~~ THEN REPLY #64583 /* ~What do you suggest I do, Countess? ~ */ GOTO 15
END

IF WEIGHT #0 ~Dead("sarmag01")~ THEN BEGIN 18 // from:
  SAY #64585 /* ~You have doomed us all! Errard is dead—without his magic to protect us, Saradush will be destroyed!~ [SARCNT07] */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF WEIGHT #1 ~Global("ArdicSaved","GLOBAL",1)~ THEN BEGIN 19 // from:
  SAY #64588 /* ~I... I thank you for saving my son. I wish I could offer you more of a reward, but this is all I have.~ [SARCNT09] */
  IF ~~ THEN DO ~AddXP2DA("Plot8D")
GiveGoldForce(2000)
EscapeArea()
~ EXIT
END

IF WEIGHT #2 ~Dead("sarson01")~ THEN BEGIN 20 // from:
  SAY #64590 /* ~I have heard the news. My son... is dead. You could not save him. Please... leave me to my grief.~ [SARCNT08] */
  IF ~~ THEN DO ~EraseJournalEntry(65015)
EraseJournalEntry(65028)
EraseJournalEntry(65031)
EraseJournalEntry(65034)
EraseJournalEntry(65038)
EraseJournalEntry(65049)
EscapeArea()~ SOLVED_JOURNAL #65052 /* ~Betrayal at the gates

Kiser Jhaeri is dead, but Ardic was also killed. His death weighs heavily on the heart of his mother, although I imagine the charges against Mateo will still be dropped.~ */ EXIT
END
