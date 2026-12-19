// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6BODHI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6BODHI~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #55285 /* ~And so it shall end here. Welcome. You have been very resourceful in finding me, although I did not go out of my way to hide.~ [BODHIX39] */
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("MINSC")
~ THEN GOTO 14
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEIRAJ~ 488
  IF ~  IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~ANOMENJ~ 278
  IF ~  IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~HAERDAJ~ 128
  IF ~  IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~KORGANJ~ 158
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~MINSCJ~ 184
  IF ~  IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~IMOEN2J~ 36
  IF ~  Global("OHR_rint_bodhi","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rint_bodhi","GLOBAL",1)
~ EXTERN ~RASAADJ~ 312
  IF ~  Global("OHD_dint_bodhi","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dint_bodhi","GLOBAL",1)
~ EXTERN ~DORNJ~ 16
  IF ~  Global("OHH_hint_bodhi","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hint_bodhi","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 269
  IF ~  Global("OH_bodhi4","GLOBAL",0)
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OH_bodhi4","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 608
  IF ~  Global("OH_bodhi4","GLOBAL",0)
IfValidForPartyDialogue("dorn")
~ THEN DO ~SetGlobal("OH_bodhi4","GLOBAL",1)
~ EXTERN ~DORNJ~ 838
  IF ~  Global("OH_bodhi4","GLOBAL",0)
IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OH_bodhi4","GLOBAL",1)
~ EXTERN ~NEERAJ~ 134
  IF ~  Global("OH_bodhi4","GLOBAL",0)
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OH_bodhi4","GLOBAL",1)
~ EXTERN ~RASAADJ~ 789
  IF ~  Global("OHN_nint_bodhi","GLOBAL",0)
InParty("Neera")
IfValidForPartyDialogue("Neera")
~ THEN DO ~SetGlobal("OHN_nint_bodhi","GLOBAL",1)
~ EXTERN ~NEERAJ~ 437
END

IF ~~ THEN BEGIN 1 // from: 4.0 14.0
  SAY #55287 /* ~I'm sure your reasons for coming are all very important to you. Do spare me the boredom of hearing them.~ */
  IF ~~ THEN REPLY #55313 /* ~I have come for the Rhynn Lanthorn, Bodhi. You will not escape me this time.~ */ GOTO 15
  IF ~~ THEN REPLY #55314 /* ~I will avenge what you have done to me and Imoen. You will pay for your crimes.~ */ GOTO 3
  IF ~~ THEN REPLY #55315 /* ~As if your crimes against me weren't enough, you've endangered an entire elven city!~ */ GOTO 15
  IF ~~ THEN REPLY #59155 /* ~There is no escape for you now, vampire! I'll have your black heart on a pike!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.3
  SAY #55318 /* ~I have no intention of escaping. You have come to your final battle with me, <CHARNAME>, and I intend to enjoy it. I intend...~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #55319 /* ~That old tune? I grow tired of being judged by those inferior to me. First Suldanessellar, now you. They... they told of the theft in their temple, didn't they?!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 4 // from:
  SAY #55321 /* ~You may try, Imoen, but you will fail. We have worked long to realize our revenge, and it will not be stopped by you. ~ */
  IF ~~ THEN GOTO 1
END

IF ~  HPLT(Myself,10)
Global("Death","LOCALS",0)
~ THEN BEGIN 5 // from:
  SAY #55323 /* ~NO! No, it's mine! This life is mine!~ [BODHIX41] */
  IF ~~ THEN DO ~SetGlobal("Death","LOCALS",1)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(15710)
EraseJournalEntry(15784)
EraseJournalEntry(7090)
EraseJournalEntry(7236)
EraseJournalEntry(7683)
EraseJournalEntry(7737)
EraseJournalEntry(8302)
EraseJournalEntry(10269)
EraseJournalEntry(11771)
DestroyItem("MINHP1")
SetGlobal("udMind","GLOBAL",41)
~ SOLVED_JOURNAL #20214 /* ~The final battle with Bodhi

Bodhi, Irenicus's sister, has finally been defeated. This shows, at least, that the vaunted power and immortality of the brother and sister are not endless. And there is hope to regain my soul after all... although perhaps being undead meant it was harder for Bodhi to hold on to Imoen's essence; I don't know. We shall see.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 23.0 23.4 23.8 24.0
  SAY #56568 /* ~She is lost to you, <CHARNAME>. Jaheira has been quite receptive to my wiles. I doubt your fumbling could have inspired the loyalty I have taken with a bite and a gaze. ~ */
  IF ~~ THEN UNSOLVED_JOURNAL #11864 /* ~The final battle with Bodhi

Bodhi has turned Jaheira into a vampire! Or... or very nearly. The process may not have been completed in the short time Bodhi has had her. Hopefully, something can be done or I will have lost her. Perhaps the elven war sage might know some way of restoration... or Elhan...~ */ EXTERN ~VAMPJAH~ 0
END

IF ~~ THEN BEGIN 7 // from:
  SAY #56569 /* ~You see, <CHARNAME>, she is now quite agreeable. Of course, it would have taken more time to fully turn her, but she is deadly enough as she is.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 8 // from: 23.2 23.6 23.10 26.0
  SAY #56570 /* ~Here she is, though I doubt your fumbling could have inspired the loyalty I have taken with a bite and a gaze. Perhaps Fetch will be her new name. Yes, I like that.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #3374 /* ~The final battle with Bodhi

Bodhi has turned Viconia into a vampire! Or... or very nearly. The process may not have been completed in the short time Bodhi has had her. Hopefully, something can be done or I will have lost her. Perhaps the elven war sage might know some way of restoration... or Elhan...~ */ EXTERN ~VAMPVIC~ 0
END

IF ~~ THEN BEGIN 9 // from:
  SAY #56571 /* ~Yes, very docile now. Except when I wish her to be otherwise. She is not fully turned just yet, of course, but she will still obey when I send her against you now!~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 10 // from: 23.1 23.5 23.9 25.0
  SAY #56572 /* ~Here she is. A fine, obedient girl. She will not be returning to you, <CHARNAME>. I doubt your fumbling could inspire the loyalty I have taken with a bite and a gaze.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #3377 /* ~The final battle with Bodhi

Bodhi has turned Aerie into a vampire! Or... or very nearly. The process may not have been completed in the short time Bodhi has had her. Hopefully, something can be done or I will have lost her. Perhaps the elven war sage might know some way of restoration... or Elhan...~ */ EXTERN ~VAMPAER~ 0
END

IF ~~ THEN BEGIN 11 // from:
  SAY #56573 /* ~She is not even fully turned, and yet she is mine to use against you. Perhaps your connection was not as strong as you might have thought?~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 12 // from: 23.3 23.7 23.11 27.0
  SAY #56575 /* ~Ah yes, mighty Anomen. Very naughty despite his declarations otherwise. I doubt your fumbling could inspire the loyalty I have taken with a bite and a gaze.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #3927 /* ~The final battle with Bodhi

Bodhi has turned Anomen into a vampire! Or... or very nearly. The process may not have been completed in the short time Bodhi has had him. Hopefully, something can be done or I will have lost him. Perhaps the elven war sage might know some way of restoration... or Elhan...~ */ EXTERN ~VAMPANO~ 0
END

IF ~~ THEN BEGIN 13 // from:
  SAY #56576 /* ~His will is mine, even though he is not fully turned. He will carve your heart out with but a word I say, and there is nothing you can do while I live. ~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 14 // from: 0.0
  SAY #59154 /* ~I do not see Imoen with you. Has she withered to nothing just as I was destined to, or are you hiding her away from me? It doesn't really matter.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 15 // from: 1.0 1.2 3.0 17.0
  SAY #59156 /* ~You help those treacherous elves?! They deserve all they receive, and more! They will not even approach us while we destroy them, such is their arrogance! ~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #59157 /* ~Let them shiver in fear that they will die between me and Irenicus! They would not even acknowledge us as their own, and now we will bury them all! ~ */
  IF ~~ THEN REPLY #59159 /* ~Why should they acknowledge your filth?! I do not blame them in the least!~ */ GOTO 18
  IF ~~ THEN REPLY #59160 /* ~What do you mean, as their own? Elves rarely allow outsiders of any kind in their cities. ~ */ GOTO 18
  IF ~~ THEN REPLY #59161 /* ~Elhan did not even know of you! How could he acknowledge you as his own?~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 2.0
  SAY #59158 /* ~...How did you come to return here? You should have thought I was in Suldanessellar... They told you of the theft, didn't they?!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 18 // from: 16.0 16.1 16.2
  SAY #59162 /* ~Fool! They would have you think we are some foreign intruders, attacking their city for no reason! Their shame is that Irenicus and I are very familiar indeed!~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #59163 /* ~No *elf* would dare turn against the others, no *elf* would endanger the very fabric of their society, no *elf* would do as Irenicus and I have done!~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #59164 /* ~Who was it that pled their case? Elhan? He stood by while they echoed our crimes in their punishments!~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #59165 /* ~I should almost let you live so that he could have the shame of an outsider questioning him about this whole matter! Almost!~ */
  IF ~  !Global("AnomenVampire","GLOBAL",2)
!Global("ViconiaVampire","GLOBAL",2)
!Global("AerieVampire","GLOBAL",2)
!Global("JaheiraVampire","GLOBAL",2)
~ THEN GOTO 22
  IF ~  OR(4)
Global("AnomenVampire","GLOBAL",2)
Global("ViconiaVampire","GLOBAL",2)
Global("AerieVampire","GLOBAL",2)
Global("JaheiraVampire","GLOBAL",2)
~ THEN GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #59166 /* ~Your part in this ends here, <CHARNAME>. I shall feast on the blood of the gods while you enter death with questions unanswered!~ */
  IF ~~ THEN DO ~SetGlobal("C6BodhiFight","AR0809",1)
OpenDoor("DOOR01")
OpenDoor("DOOR02")
CreateCreature("BODFGT01",[1107.281],S)
CreateCreature("BODFGT01",[1667.220],SW)
Enemy()
~ UNSOLVED_JOURNAL #15710 /* ~The final battle with Bodhi

I have finally encountered Bodhi within her lair! I must be careful to use every advantage I have at my disposal, including the holy water that Elhan gave me. I doubt it will do much to her personally... but perhaps there is some way to pollute the power she draws from this place, use the holy water to dim the blood she draws...

And if I survive, I will have many questions for Elhan. He knows more than he has said about Irenicus and Bodhi.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #59167 /* ~But... no, I have already prepared much for this meeting, <CHARNAME>. I did warn you that you would suffer great loss if you continued your push towards me. I did not lie.~ */
  IF ~  Global("JaheiraVampire","GLOBAL",2)
~ THEN REPLY #59168 /* ~You have taken too much already! You will return both Imoen's soul and Jaheira!~ */ GOTO 6
  IF ~  Global("AerieVampire","GLOBAL",2)
~ THEN REPLY #59169 /* ~You have taken too much already! You will return both Imoen's soul and Aerie!~ */ GOTO 10
  IF ~  Global("ViconiaVampire","GLOBAL",2)
~ THEN REPLY #59170 /* ~You have taken too much already! You will return both Imoen's soul and Viconia!~ */ GOTO 8
  IF ~  Global("AnomenVampire","GLOBAL",2)
~ THEN REPLY #59171 /* ~You have taken too much already! You will return both Imoen's soul and Anomen!~ */ GOTO 12
  IF ~  Global("JaheiraVampire","GLOBAL",2)
~ THEN REPLY #59172 /* ~And you have delivered on that promise. Return Jaheira and perhaps I will be merciful.~ */ GOTO 6
  IF ~  Global("AerieVampire","GLOBAL",2)
~ THEN REPLY #59173 /* ~And you have delivered on that promise. Return Aerie and perhaps I will be merciful.~ */ GOTO 10
  IF ~  Global("ViconiaVampire","GLOBAL",2)
~ THEN REPLY #59174 /* ~And you have delivered on that promise. Return Viconia and perhaps I will be merciful.~ */ GOTO 8
  IF ~  Global("AnomenVampire","GLOBAL",2)
~ THEN REPLY #59175 /* ~And you have delivered on that promise. Return Anomen and perhaps I will be merciful.~ */ GOTO 12
  IF ~  Global("JaheiraVampire","GLOBAL",2)
~ THEN REPLY #59176 /* ~I would have hunted you for your theft of Jaheira alone. She is very important to me.~ */ GOTO 6
  IF ~  Global("AerieVampire","GLOBAL",2)
~ THEN REPLY #59177 /* ~I would have hunted you for your theft of Aerie alone. She is very important to me.~ */ GOTO 10
  IF ~  Global("ViconiaVampire","GLOBAL",2)
~ THEN REPLY #59178 /* ~I would have hunted you for your theft of Viconia alone. She is very important to me.~ */ GOTO 8
  IF ~  Global("AnomenVampire","GLOBAL",2)
~ THEN REPLY #59179 /* ~I would have hunted you for your theft of Anomen alone. He is very important to me.~ */ GOTO 12
  IF ~  Global("JaheiraVampire","GLOBAL",2)
~ THEN REPLY #59180 /* ~You place too much confidence in sentiment. The theft of Jaheira will not save you.~ */ GOTO 24
  IF ~  Global("AerieVampire","GLOBAL",2)
~ THEN REPLY #59181 /* ~You place too much confidence in sentiment. The theft of Aerie will not save you.~ */ GOTO 25
  IF ~  Global("ViconiaVampire","GLOBAL",2)
~ THEN REPLY #59182 /* ~You place too much confidence in sentiment. The theft of Viconia will not save you.~ */ GOTO 26
  IF ~  Global("AnomenVampire","GLOBAL",2)
~ THEN REPLY #59183 /* ~You place too much confidence in sentiment. The theft of Anomen will not save you.~ */ GOTO 27
END

IF ~~ THEN BEGIN 24 // from: 23.12
  SAY #59184 /* ~An interesting ploy, though I am sure her fate will still serve as an example, whether you wish her back or not. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 25 // from: 23.13
  SAY #59185 /* ~An interesting ploy, though I am sure her fate will still serve as an example, whether you wish her back or not. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 26 // from: 23.14
  SAY #59186 /* ~An interesting ploy, though I am sure her fate will still serve as an example, whether you wish her back or not. ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 27 // from: 23.15
  SAY #59187 /* ~An interesting ploy, though I am sure his fate will still serve as an example, whether you wish him back or not. ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 28 // from: 7.0 9.0 11.0 13.0
  SAY #59188 /* ~So let us end this, with your life crushed by the hand of your vampiric love. You won't even be reunited in death. They are mine as long as I live!~ */
  IF ~~ THEN DO ~SetGlobal("C6BodhiFight","AR0809",1)
OpenDoor("DOOR01")
OpenDoor("DOOR02")
CreateCreature("BODFGT01",[1107.281],S)
CreateCreature("BODFGT01",[1667.220],SW)
Enemy()
~ EXIT
END
