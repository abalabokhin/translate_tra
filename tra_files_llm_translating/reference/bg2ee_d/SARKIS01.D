// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARKIS01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARKIS01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #64698 /* ~There. Surely you now see, my overzealous Captain Samand, that your egregious accusations have needlessly vilified my impeccable character.~ */
  IF ~~ THEN EXTERN ~SARMAT01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #64699 /* ~Captain, I stringently demand you incarcerate this heinous felon immediately!~ */
  IF ~~ THEN EXTERN ~SARCPT01~ 2
END

IF WEIGHT #2 /* Triggers after states #: 43 42 even though they appear after this state */
~Global("INFORMPLOTCUTACTIVE","GLOBAL",1)~ THEN BEGIN 2 // from:
  SAY #64700 /* ~Well, Captain? Am I free to go now? Is this travesty of justice, this witch hunt, this... this fiasco finally at an end?~ */
  IF ~~ THEN EXTERN ~SARCPT01~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #64713 /* ~I suppose such abuse is the best approximation of an apology I can expect from an uncouth cretin such as yourself, Captain Samand.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("INFORMPLOTCUTACTIVE","GLOBAL",2)
MoveToPoint([658.398])
EndCutSceneMode()
DestroySelf()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 43 42 even though they appear after this state */
~Global("KiserJob","GLOBAL",0)

~ THEN BEGIN 4 // from:
  SAY #64741 /* ~Interlopers in my abode? Perhaps you have mistaken this edifice for an establishment of commerce. I assure you, you are mistaken.~ [SARKIS11] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 11.1
  SAY #64744 /* ~If you vacate these premises forthwith, I shall exonerate you for the transgression of your intrusion.~ */
  IF ~Global("MateoJob","GLOBAL",1)~ THEN REPLY #72390 /* ~I have some questions for you, Kiser.~ */ GOTO 6
  IF ~Global("MateoJob","GLOBAL",1)~ THEN REPLY #72938 /* ~I'll leave.~ */ GOTO 44
  IF ~Global("MateoJob","GLOBAL",0)~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #64745 /* ~I am at a distinct disadvantage. You have the privilege of knowing my appellation, yet your own moniker remains something of an enigma.~ */
  IF ~~ THEN REPLY #64746 /* ~I am <GABBER>. I want to ask you about Mateo.~ */ GOTO 9
  IF ~~ THEN REPLY #64747 /* ~Never mind my name. I have a few questions about Mateo.~ */ GOTO 9
  IF ~~ THEN REPLY #64748 /* ~Why do you use so many big words? Are you trying to make me feel stupid?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #64749 /* ~My utilization of complex locution is more a reflection of my own superincumbent mental acuity than an aspersion on your circumscribed lexicon.~ */
  IF ~~ THEN REPLY #64751 /* ~Well, it makes you sound like a pompous ass.~ */ GOTO 8
  IF ~~ THEN REPLY #64752 /* ~Maybe your grandiose vocabulary is a pathetic compensation for an insufficiency in the nether regions of your anatomy.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #64753 /* ~Uh... ahem... well... what can I do for you?~ */
  IF ~~ THEN REPLY #64754 /* ~I want to ask you a few questions about Mateo.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 6.0 6.1 8.0
  SAY #64756 /* ~A sorrowing circumstance, to be sure. Who could have conjectured that Mateo was a traitor?~ */
  IF ~Global("CountessJob","GLOBAL",1)~ THEN REPLY #64757 /* ~Save it, Kiser—Countess Santele told me you kidnapped Ardic.~ */ GOTO 12
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #64759 /* ~I think you're involved in this somehow, Kiser.~ */ GOTO 10
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #64762 /* ~I think you're involved in this somehow, Kiser.~ */ GOTO 13
  IF ~Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #64765 /* ~I know you're involved, Kiser. I just want a piece of the action. ~ */ GOTO 13
  IF ~Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #64787 /* ~I know you're involved, Kiser. I just want a piece of the action. ~ */ GOTO 10
  IF ~Alignment(LastTalkedToBy,MASK_GENEUTRAL)
ReputationGT(LastTalkedToBy,11)
~ THEN REPLY #72474 /* ~I know you're involved, Kiser. I just want a piece of the action.~ */ GOTO 10
  IF ~Alignment(LastTalkedToBy,MASK_GENEUTRAL)
ReputationLT(LastTalkedToBy,12)
~ THEN REPLY #72475 /* ~I know you're involved, Kiser. I just want a piece of the action.~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 9.1 9.4 9.5
  SAY #64768 /* ~Your accusations are completely unfounded and without merit! Captain Samand has found Mateo to be the sole culpable perpetrator! ~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #64774 /* ~Conversation with you is an exercise in futility and an inconvenience I have no need of. I refuse to participate further in this implied denigration of my reputation!~ [SARKIS12] */
  IF ~Global("CountessJob","GLOBAL",1)~ THEN REPLY #64780 /* ~Save it, Kiser. Countess Santele told me you kidnapped her son!~ */ GOTO 12
  IF ~Global("CountessJob","GLOBAL",0)~ THEN GOTO 5
END

IF ~~ THEN BEGIN 12 // from: 9.0 11.0
  SAY #64785 /* ~So the countess has violated her covenant of discretion. Before you vault to spurious conclusions, however, I suggest you hear my exegesis of the extenuating circumstances, child of Bhaal.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 9.2 9.3 9.6
  SAY #64797 /* ~You are most perceptive, my Bhaalspawn friend. Oh, do not look so surprised—I knew both your identity and your ancestry long before you blundered into my not-so-humble abode.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #64798 /* ~Ah, your visage registers surprise—did you presume I did not know both your identity and ancestry long before you stumbled into my dwelling? I present you with an offer, Bhaalspawn.~ */
  IF ~
~ THEN GOTO 16
  IF ~Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN GOTO 23
  IF ~Alignment(LastTalkedToBy,MASK_GENEUTRAL)
ReputationGT(LastTalkedToBy,11)~ THEN GOTO 23
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #64800 /* ~Before you vault to spurious conclusions, however, I suggest you hear my exegesis of the extenuating circumstances. I have an offer for you, child of Bhaal.~ */
  IF ~
~ THEN GOTO 16
  IF ~Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN GOTO 23
  IF ~Alignment(LastTalkedToBy,MASK_GENEUTRAL)
ReputationGT(LastTalkedToBy,11)
~ THEN GOTO 23
END

IF ~~ THEN BEGIN 16 // from: 14.0 15.0
  SAY #64805 /* ~We are two of a kind, you and I. I admit I abducted Ardic, and even one of the dullest faculties can deduce from this that I am also the one responsible for opening the gate... though ultimately my initial plan did not see fruition.~ */
  IF ~!IsValidForPartyDialog("Sarevok")~ THEN DO ~SetGlobal("KiserEvil","GLOBAL",1)~ GOTO 17
  IF ~IsValidForPartyDialog("Sarevok")~ THEN DO ~SetGlobal("KiserEvil","GLOBAL",1)~ EXTERN ~SAREV25J~ 14
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #64809 /* ~This town is doomed regardless of my actions, and I only sought to augment my own capital before the inevitable denouement of the siege. I can offer a similar abundance of riches to you.~ */
  IF ~~ THEN REPLY #64810 /* ~You have my interest, Kiser Jhaeri. Keep talking.~ */ GOTO 19
  IF ~~ THEN REPLY #64812 /* ~Sorry, not interested.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #64813 /* ~You must hear the particulars before you repudiate my proposal.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 17.0 18.0
  SAY #64814 /* ~The defenses of Saradush are bolstered by the enchantments of the mage Errard. I intend to eradicate Errard's contributions, thus expediting the eventual subjugation of the town.~ */
  IF ~~ THEN REPLY #64815 /* ~You mean you're going to kill him off.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #64816 /* ~Inelegant, yet precisely accurate. If you exterminate the enchanter Errard, I will reveal Ardic's hidden location—and I am certain his mother will reward you most handsomely upon their reunion.~ */
  IF ~~ THEN REPLY #64817 /* ~Killing wizards is hard business. ~ */ GOTO 21
  IF ~~ THEN REPLY #64820 /* ~I've killed my share of mages in the past. One more shouldn't be too much trouble.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.1
  SAY #64818 /* ~Alternatively, the countess could be forcibly compelled into a more permanent silence, given her propensity to disseminate potentially damaging information. I would pay handsomely for that service.~ */
  IF ~~ THEN REPLY #64821 /* ~Wow—you want almost everyone dead, don't you?~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #64822 /* ~I leave the choice to you, <CHARNAME>. Kill Errard and recoup compensation from the countess for liberating Ardic, or silence the countess and I will remunerate you and kill Errard myself in due time.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #65038 /* ~Betrayal at the gates

Kiser told me he kidnapped Ardic, and he made me an interesting offer. He will turn the boy over to me if I kill a wizard named Errard so that I can collect the reward from the countess. Or, I can kill the countess to ensure her silence, and Kiser will take care of Errard himself. In either case, the deed should pay handsomely.~ */ GOTO 34
  IF ~IsValidForPartyDialog("Keldorn")~ THEN UNSOLVED_JOURNAL #65038 /* ~Betrayal at the gates

Kiser told me he kidnapped Ardic, and he made me an interesting offer. He will turn the boy over to me if I kill a wizard named Errard so that I can collect the reward from the countess. Or, I can kill the countess to ensure her silence, and Kiser will take care of Errard himself. In either case, the deed should pay handsomely.~ */ EXTERN ~KELDO25J~ 15
  IF ~IsValidForPartyDialog("Mazzy")~ THEN UNSOLVED_JOURNAL #65038 /* ~Betrayal at the gates

Kiser told me he kidnapped Ardic, and he made me an interesting offer. He will turn the boy over to me if I kill a wizard named Errard so that I can collect the reward from the countess. Or, I can kill the countess to ensure her silence, and Kiser will take care of Errard himself. In either case, the deed should pay handsomely.~ */ EXTERN ~MAZZY25J~ 10
  IF ~IsValidForPartyDialog("Jaheira")~ THEN UNSOLVED_JOURNAL #65038 /* ~Betrayal at the gates

Kiser told me he kidnapped Ardic, and he made me an interesting offer. He will turn the boy over to me if I kill a wizard named Errard so that I can collect the reward from the countess. Or, I can kill the countess to ensure her silence, and Kiser will take care of Errard himself. In either case, the deed should pay handsomely.~ */ EXTERN ~JAHEI25J~ 42
  IF ~IsValidForPartyDialog("Anomen")
Alignment("Anomen",MASK_GOOD)~ THEN UNSOLVED_JOURNAL #65038 /* ~Betrayal at the gates

Kiser told me he kidnapped Ardic, and he made me an interesting offer. He will turn the boy over to me if I kill a wizard named Errard so that I can collect the reward from the countess. Or, I can kill the countess to ensure her silence, and Kiser will take care of Errard himself. In either case, the deed should pay handsomely.~ */ EXTERN ~ANOME25J~ 36
  IF ~IsValidForPartyDialog("Valygar")~ THEN UNSOLVED_JOURNAL #65038 /* ~Betrayal at the gates

Kiser told me he kidnapped Ardic, and he made me an interesting offer. He will turn the boy over to me if I kill a wizard named Errard so that I can collect the reward from the countess. Or, I can kill the countess to ensure her silence, and Kiser will take care of Errard himself. In either case, the deed should pay handsomely.~ */ EXTERN ~VALYG25J~ 22
  IF ~IsValidForPartyDialog("Edwin")~ THEN UNSOLVED_JOURNAL #65038 /* ~Betrayal at the gates

Kiser told me he kidnapped Ardic, and he made me an interesting offer. He will turn the boy over to me if I kill a wizard named Errard so that I can collect the reward from the countess. Or, I can kill the countess to ensure her silence, and Kiser will take care of Errard himself. In either case, the deed should pay handsomely.~ */ EXTERN ~EDWIN25J~ 12
END

IF ~~ THEN BEGIN 23 // from: 14.1 14.2 15.1 15.2
  SAY #64823 /* ~I admit my culpability in Ardic's abduction, yet this does not implicate me in the betrayal of Saradush. Ardic did indeed see me near the gates, but I was not the guilty party. ~ */
  IF ~~ THEN REPLY #64824 /* ~You expect me to buy this story?~ */ GOTO 24
  IF ~~ THEN REPLY #64825 /* ~I'll give you the benefit of the doubt. Go on.~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #64826 /* ~You are ignorant of the particulars, yet already you convict me. You are as prejudiced against me as Captain Samand.~ */
  IF ~~ THEN REPLY #64827 /* ~Very well, I'll give you the benefit of the doubt—for now.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 23.1 24.0
  SAY #64828 /* ~The real traitor is a wizard named Errard. He poses as a stalwart defender of Saradush, yet in truth he is a seditious prevaricator. The mind of that mage is convoluted beyond comprehension.~ */
  IF ~!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Edwin")~ THEN REPLY #64829 /* ~If this is true, why didn't you just tell Captain Samand?~ */ GOTO 26
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 11
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 21
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #64830 /* ~No one would believe my account—not without substantial proof. Captain Samand is driven by a perverse desire to ruin me, and he was willing to convict me based on Ardic's speculative testimony.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #64831 /* ~I was compelled to secure my own liberty so that I could pursue my investigations against the sorcerer and uncover the evidence that will implicate the renegade mage.~ */
  IF ~~ THEN REPLY #64833 /* ~But why did you frame Mateo? ~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #64834 /* ~I could not let Errard know anyone suspects his involvement, or the wizard would destroy the evidence I need to procure. And the only other people in the vicinity were Ardic and Mateo.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #64837 /* ~I had to kidnap Ardic, then use him to coerce his mother to point the finger of blame at Mateo. Only in this way could I keep myself from prison without alerting Errard of my intent to expose him.~ */
  IF ~~ THEN REPLY #64840 /* ~A farfetched tale. How do I know you are telling the truth?~ */ GOTO 30
  IF ~~ THEN REPLY #64841 /* ~I don't think I believe you. Perhaps I should just kill you now.~ */ GOTO 31
  IF ~~ THEN REPLY #64843 /* ~It sounds like you are the victim of circumstance and prejudice.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0 29.2
  SAY #64844 /* ~Ah, the eternal curse of the successful merchant. People see my affluence and are instantly predisposed to doubt me. I have no proof to offer at this time. But I do hold one card yet.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 29.1 30.0
  SAY #64848 /* ~If any harm befalls me, I guarantee Ardic will never be found alive. If you desire to aid the countess, you will help me exonerate myself. ~ */
  IF ~~ THEN REPLY #64854 /* ~I assume you want me to find evidence implicating Errard?~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #64855 /* ~Alas, such an elementary resolution is not possible. While Errard lives, he is able to obfuscate investigation into his own actions. Only his demise will allow me to clear my own name. ~ */
  IF ~~ THEN REPLY #64858 /* ~So you want me to kill the wizard Errard?~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #64859 /* ~Regrettably, yes. I could not attempt such an endeavor myself—but you might prevail where I would falter. If not for me, consider how this will benefit Ardic, the countess, and even Saradush itself.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #65034 /* ~Betrayal at the gates

Kiser Jhaeri told me he kidnapped Ardic in order to protect himself from false accusations of treason. He claims the real traitor is a wizard named Errard and promises that if I kill this mage, he will tell me where to find Ardic.~ */ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 22.0 33.0
  SAY #64861 /* ~Do we now have a full understanding of the situation? May I rely on your absolute cooperation in this matter?~ */
  IF ~~ THEN REPLY #64864 /* ~What's to stop me from telling Captain Samand what I know?~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #64865 /* ~Without some proof, no one would believe your tale. And it would be extremely detrimental to the health of Ardic.~ */
  IF ~~ THEN REPLY #64866 /* ~So what's to stop me from just killing you now?~ */ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #64867 /* ~You might make the attempt—but my death will not bring gain to anyone involved. I suggest you save your violent impulses for other individuals. Errard comes readily to mind.~ */
  IF ~!IsValidForPartyDialog("Minsc")~ THEN DO ~SetGlobal("KiserJob","GLOBAL",1)~ GOTO 37
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~SetGlobal("KiserJob","GLOBAL",1)~ EXTERN ~MINSC25J~ 12
  IF ~IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("KiserJob","GLOBAL",1)~ EXTERN ~VICON25J~ 34
END

IF WEIGHT #6 /* Triggers after states #: 39 38 43 42 even though they appear after this state */
~Global("KiserJob","GLOBAL",1)
!Dead("sarcnt01")
!Dead("sarmag01")~ THEN BEGIN 37 // from: 36.0
  SAY #64870 /* ~Return only once your task is done. Until then, we have nothing further to discuss.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 43 42 even though they appear after this state */
~Global("KiserJob","GLOBAL",1)
Dead("sarcnt01")
!Dead("sarmag01")
~ THEN BEGIN 38 // from:
  SAY #64886 /* ~I am already cognizant of your actions. The countess is no more. Please accept this payment as a token of my gratitude. I have taken the liberty of arranging Errard's death as well.~ [SARKIS13] */
  IF ~~ THEN DO ~SetGlobal("KiserJob","GLOBAL",3)
AddXP2DA("Plot8C")
GiveGoldForce(10000)~ SOLVED_JOURNAL #65045 /* ~Betrayal at the gates

The countess is dead, and Kiser has ensured Saradush will fall by arranging the death of Errard. He has given me a key and told me I can find Ardic in a secret cell in the basement—though with his mother dead, I doubt there would be any reward if I saved the young man now.~ */ GOTO 41
END

IF WEIGHT #5 /* Triggers after states #: 43 42 even though they appear after this state */
~Global("KiserJob","GLOBAL",1)
Dead("sarmag01")~ THEN BEGIN 39 // from:
  SAY #64890 /* ~I am already cognizant of your actions. Errard is no more. You will find Ardic in a secret cell within the basement; this key will grant you access. ~ [SARKIS13] */
  IF ~~ THEN DO ~SetGlobal("KiserJob","GLOBAL",2)
AddXP2DA("Plot8C")
GiveGoldForce(2000)
GiveItem("SARKEY02",LastTalkedToBy)~ UNSOLVED_JOURNAL #65041 /* ~Betrayal at the gates

The wizard is dead, and as promised, Kiser has given me a key and told me that Ardic is imprisoned in a secret cell within his basement. With that, the cowardly traitor vanished. I think Errard's death may have serious consequences for the city of Saradush.~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0 41.0
  SAY #64891 /* ~I thank you for your assistance... without your help, my plan to betray Saradush could never have succeeded! But now I must take my leave. Without the wizard defender on the walls, the town of Saradush is ultimately doomed!~ */
  IF ~~ THEN DO ~EraseJournalEntry(65015)
EraseJournalEntry(65028)
EraseJournalEntry(65031)
EraseJournalEntry(65034)
EraseJournalEntry(65038)
EraseJournalEntry(65049)
ReallyForceSpell(Myself,DRYAD_TELEPORT)
~ SOLVED_JOURNAL #65041 /* ~Betrayal at the gates

The wizard is dead, and as promised, Kiser has given me a key and told me that Ardic is imprisoned in a secret cell within his basement. With that, the cowardly traitor vanished. I think Errard's death may have serious consequences for the city of Saradush.~ */ EXIT
END

IF ~~ THEN BEGIN 41 // from: 38.0
  SAY #64896 /* ~I suppose it is purely an altruistic decision if you want to rescue Ardic now. He is in a secret cell in the basement of this edifice. This key will grant you access—I care not either way.~ */
  IF ~~ THEN DO ~GiveItem("SARKEY02",LastTalkedToBy)
~ GOTO 40
END

IF WEIGHT #0 ~Global("YouDieNow","LOCALS",1)
~ THEN BEGIN 42 // from:
  SAY #64941 /* ~<CHARNAME>, for endeavoring to divulge my machinations, I shall repay you with the gruesome demise of both Ardic and yourself!~ */
  IF ~~ THEN DO ~SetGlobal("DontLeaveSarkis02","GLOBAL",1)
Shout(151)
Enemy()
~ EXIT
END

IF WEIGHT #1 ~Global("Attacked","LOCALS",1)
~ THEN BEGIN 43 // from:
  SAY #72470 /* ~Such insolence! My sentinels shall eradicate your existence from this world!~ */
  IF ~~ THEN DO ~SetGlobal("Sarkis01Fight","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 5.1
  SAY #72939 /* ~Good riddance!~ */
  IF ~~ THEN EXIT
END
