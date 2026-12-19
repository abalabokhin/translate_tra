// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNLANNE.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNLANNE~

IF ~~ THEN BEGIN 0 // from:
  SAY #87979 /* ~Come, child. There's no need for this. Your mother is with us—she's waiting for you!~ [OH87979] */
  IF ~~ THEN EXTERN ~OHNMERET~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #87990 /* ~Step away from the child, elf! She's ours.~ [OH87990] */
  IF ~~ THEN EXTERN ~NEERA~ 2
END

IF ~  AreaCheck("AR0500")
Global("OHNCUT01","AR0500",1)
~ THEN BEGIN 2 // from:
  SAY #88003 /* ~Another one eludes us. Why did you hesitate, Warwick? Ellis? You should have grabbed the child before she had a chance to teleport!~ [OH88003] */
  IF ~~ THEN DO ~SetGlobal("OHNCUT01","AR0500",2)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #93694 /* ~I suppose the fault is as much mine as yours. I was the one who trusted you, after all. Come along.~ [OH93694] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("OHNCUT1C")
~ EXIT
END

IF ~  AreaCheck("OH6300")
Global("OH_Talk","LOCALS",1)
~ THEN BEGIN 4 // from:
  SAY #93171 /* ~Your attempts to sabotage this operation end here, <CHARNAME>. Do not look startled; do you think I have no idea who you are? ~ [OH93171] */
  IF ~~ THEN REPLY #93173 /* ~Do you think I care? I will stop you and drive the Order from Athkatla.~ */ DO ~SetGlobal("OH_Talk","LOCALS",2)
~ GOTO 5
  IF ~~ THEN REPLY #93174 /* ~I'm not surprised you know who I am. I have a reputation—one that's well earned, I can assure you.~ */ DO ~SetGlobal("OH_Talk","LOCALS",2)
~ GOTO 9
  IF ~~ THEN REPLY #93175 /* ~I admit it, I am surprised. How did you find me out?~ */ DO ~SetGlobal("OH_Talk","LOCALS",2)
~ GOTO 10
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #93176 /* ~You may try. I have made significant progress here. I'll not leave while there's still so much to learn.~ [OH93176] */
  IF ~~ THEN GOTO 11
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 84
END

IF ~~ THEN BEGIN 6 // from:
  SAY #93178 /* ~I see you let the elf tag along.~ [OH93178] */
  IF ~~ THEN EXTERN ~NEERAJ~ 85
END

IF ~~ THEN BEGIN 7 // from:
  SAY #93181 /* ~No malice motivates me, if that's what you believe. I do not hate wild mages. I am free of the passions that govern you. I would gladly do my research in a way that did not jeopardize life—either mine or my subjects'.~ [OH93181] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #93182 /* ~Regrettably, that is not possible, so I do what I must.~ [OH93182] */
  IF ~~ THEN REPLY #93183 /* ~Your lack of compassion damns you. You will pay for what you've done.~ */ GOTO 11
  IF ~~ THEN REPLY #93184 /* ~It hardly matters how you think—or thought. Your time here is done.~ */ GOTO 11
  IF ~~ THEN REPLY #93185 /* ~That's the way I live too. And what I must do is kill you.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 4.1
  SAY #93186 /* ~If you live beyond today, that reputation will become a liability.~ [OH93186] */
  IF ~~ THEN GOTO 11
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 84
END

IF ~~ THEN BEGIN 10 // from: 4.2
  SAY #93187 /* ~Not everyone at your friend's refuge was as happy with it as she was. That hardly matters now, though.~ [OH93187] */
  IF ~~ THEN GOTO 11
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 84
END

IF ~~ THEN BEGIN 11 // from: 5.0 8.0 8.1 8.2 9.0 10.0
  SAY #93188 /* ~Know this: If you interfere with me, you kill one enemy only to anger a host. I serve the autharch Vicross, appointee of Aznar Thrul, tharchion of Priador. The Order is the autharch's masterwork.~ [OH93188] */
  IF ~  Global("ohn_fadell_plot","oh6300",8)
~ THEN REPLY #93189 /* ~I'll not "interfere" with the Order. I will end it.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohncut15")
~ EXIT
  IF ~  Global("ohn_fadell_plot","oh6300",7)
Global("ohn_ghallus_plot","oh6300",7)
~ THEN REPLY #93189 /* ~I'll not "interfere" with the Order. I will end it.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohncut16")
~ EXIT
  IF ~  GlobalLT("ohn_fadell_plot","oh6300",7)
Global("ohn_ghallus_plot","oh6300",7)
Global("ohn_mercs_dead","oh6300",1)
Global("ohn_rws_dead","oh6300",1)
~ THEN REPLY #93189 /* ~I'll not "interfere" with the Order. I will end it.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohncut16")
~ EXIT
  IF ~  GlobalLT("ohn_fadell_plot","oh6300",7)
OR(3)
!Global("ohn_ghallus_plot","oh6300",7)
!Global("ohn_mercs_dead","oh6300",1)
!Global("ohn_rws_dead","oh6300",1)
~ THEN REPLY #93189 /* ~I'll not "interfere" with the Order. I will end it.~ */ DO ~SetGlobal("ohn_fadell_plot","oh6300",10)
OpenDoor("Door05")
OpenDoor("Door06")
OpenDoor("Door08")
~ GOTO 17
  IF ~  Global("ohn_fadell_plot","oh6300",7)
!Global("ohn_ghallus_plot","oh6300",7)
~ THEN REPLY #93189 /* ~I'll not "interfere" with the Order. I will end it.~ */ DO ~SetGlobal("ohn_lanneth_enemy","oh6300",1)
Shout(151)
Enemy()
~ EXIT
  IF ~  Global("ohn_fadell_plot","oh6300",8)
~ THEN REPLY #93190 /* ~Even if all of Thay seeks to destroy me, I'll not hold back now. To arms!~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohncut15")
~ EXIT
  IF ~  Global("ohn_fadell_plot","oh6300",7)
Global("ohn_ghallus_plot","oh6300",7)
~ THEN REPLY #93190 /* ~Even if all of Thay seeks to destroy me, I'll not hold back now. To arms!~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohncut16")
~ EXIT
  IF ~  GlobalLT("ohn_fadell_plot","oh6300",7)
Global("ohn_ghallus_plot","oh6300",7)
Global("ohn_mercs_dead","oh6300",1)
Global("ohn_rws_dead","oh6300",1)
~ THEN REPLY #93190 /* ~Even if all of Thay seeks to destroy me, I'll not hold back now. To arms!~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohncut16")
~ EXIT
  IF ~  GlobalLT("ohn_fadell_plot","oh6300",7)
OR(3)
!Global("ohn_ghallus_plot","oh6300",7)
!Global("ohn_mercs_dead","oh6300",1)
!Global("ohn_rws_dead","oh6300",1)
~ THEN REPLY #93190 /* ~Even if all of Thay seeks to destroy me, I'll not hold back now. To arms!~ */ DO ~SetGlobal("ohn_fadell_plot","oh6300",10)
OpenDoor("Door05")
OpenDoor("Door06")
OpenDoor("Door08")
~ GOTO 17
  IF ~  Global("ohn_fadell_plot","oh6300",7)
!Global("ohn_ghallus_plot","oh6300",7)
~ THEN REPLY #93190 /* ~Even if all of Thay seeks to destroy me, I'll not hold back now. To arms!~ */ DO ~SetGlobal("ohn_lanneth_enemy","oh6300",1)
Shout(151)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #93191 /* ~I'm terrified. Really! I always smirk when I'm terrified. Nothing scares me more than a long list of ridiculous names.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.10
  SAY #93192 /* ~Mock me if you must. Powers greater than mine will prove my words.~ [OH93192] */
  IF ~  Global("ohn_fadell_plot","oh6300",8)
~ THEN REPLY #93193 /* ~Not before powers greater than yours crush you. Let's do this.~ */ DO ~StartCutSceneMode()
StartCutScene("ohncut15")
~ EXIT
  IF ~  Global("ohn_fadell_plot","oh6300",7)
Global("ohn_ghallus_plot","oh6300",7)
~ THEN REPLY #93193 /* ~Not before powers greater than yours crush you. Let's do this.~ */ DO ~StartCutSceneMode()
StartCutScene("ohncut16")
~ EXIT
  IF ~  GlobalLT("ohn_fadell_plot","oh6300",7)
Global("ohn_ghallus_plot","oh6300",7)
Global("ohn_mercs_dead","oh6300",1)
Global("ohn_rws_dead","oh6300",1)
~ THEN REPLY #93193 /* ~Not before powers greater than yours crush you. Let's do this.~ */ DO ~StartCutSceneMode()
StartCutScene("ohncut16")
~ EXIT
  IF ~  GlobalLT("ohn_fadell_plot","oh6300",7)
OR(3)
!Global("ohn_ghallus_plot","oh6300",7)
!Global("ohn_mercs_dead","oh6300",1)
!Global("ohn_rws_dead","oh6300",1)
~ THEN REPLY #93193 /* ~Not before powers greater than yours crush you. Let's do this.~ */ DO ~SetGlobal("ohn_fadell_plot","oh6300",10)
OpenDoor("Door05")
OpenDoor("Door06")
OpenDoor("Door08")
~ GOTO 17
  IF ~  Global("ohn_fadell_plot","oh6300",7)
!Global("ohn_ghallus_plot","oh6300",7)
~ THEN REPLY #93193 /* ~Not before powers greater than yours crush you. Let's do this.~ */ DO ~SetGlobal("ohn_lanneth_enemy","oh6300",1)
Shout(151)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #93195 /* ~Fadell? I thought you dead. You're just in time. Help me kill these intruders.~ [OH93195] */
  IF ~~ THEN EXTERN ~OHNFADEL~ 1
END

IF ~~ THEN BEGIN 14 // from:
  SAY #93197 /* ~Are you drunk?!~ [OH93197] */
  IF ~~ THEN EXTERN ~OHNFADEL~ 2
END

IF ~~ THEN BEGIN 15 // from:
  SAY #93199 /* ~You fool! These are the ones who killed your men at Delosar's!~ [OH93199] */
  IF ~~ THEN EXTERN ~OHNFADEL~ 3
END

IF ~~ THEN BEGIN 16 // from:
  SAY #93202 /* ~I see you have succeeded in overturning the enclave entirely. Your... effectiveness is impressive, but you will not find the iron will of Thay so easy to break.~ [OH93202] */
  IF ~  !Global("ohn_mercs_dead","oh6300",1)
GlobalLT("ohn_fadell_plot","oh6300",7)
~ THEN DO ~EraseJournalEntry(94484)
EraseJournalEntry(94485)
EraseJournalEntry(94486)
EraseJournalEntry(94487)
EraseJournalEntry(94488)
EraseJournalEntry(94489)
AddJournalEntry(94490,QUEST_DONE)
~ GOTO 17
  IF ~  OR(2)
Global("ohn_mercs_dead","oh6300",1)
GlobalGT("ohn_fadell_plot","oh6300",6)
~ THEN DO ~EraseJournalEntry(94484)
EraseJournalEntry(94485)
EraseJournalEntry(94486)
EraseJournalEntry(94487)
EraseJournalEntry(94488)
EraseJournalEntry(94489)
AddJournalEntry(94490,QUEST_DONE)
SetGlobal("ohn_lanneth_enemy","oh6300",1)
Shout(151)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 11.3 11.8 12.3 16.0
  SAY #93203 /* ~Mercenaries! To me!~ [OH93203] */
  IF ~~ THEN DO ~SetGlobal("ohn_lanneth_enemy","oh6300",1)
Shout(151)
Enemy()
~ EXIT
END

IF ~  Global("OH_Talk","LOCALS",3)
!IfValidForPartyDialogue("NEERA")
~ THEN BEGIN 18 // from:
  SAY #93205 /* ~STOP! Put down your weapons and cease your spellcasting, or this wild mage dies. Let me pass and I will harm no one further.~ [OH93205] */
  IF ~~ THEN DO ~SetGlobal("OH_Talk","LOCALS",4)
~ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #93206 /* ~Drop your weapons, and everyone lives.~ [OH93206] */
  IF ~~ THEN REPLY #93207 /* ~We have no choice.~ */ EXTERN ~OHNKING~ 0
  IF ~~ THEN REPLY #93208 /* ~Yeah, and I totally believe you, too.~ */ GOTO 21
  IF ~~ THEN REPLY #93209 /* ~Never. You bargain with something that means nothing to me, Lanneth.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from:
  SAY #93212 /* ~Thrice-damned fool! I told him the wards would kill him if he tried using magic. He ruins himself as well as me. Very well, then.~ [OH93212] */
  IF ~~ THEN DO ~Kill("OHNKING")
Shout(151)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.1 19.2
  SAY #93213 /* ~If you say so.~ [OH93213] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #93214 /* ~Let us fight.~ [OH93214] */
  IF ~~ THEN DO ~Shout(151)
Enemy()
~ EXIT
END

IF ~  Global("OH_Talk","LOCALS",3)
IfValidForPartyDialogue("NEERA")
~ THEN BEGIN 23 // from:
  SAY #93205 /* ~STOP! Put down your weapons and cease your spellcasting, or this wild mage dies. Let me pass and I will harm no one further.~ [OH93205] */
  IF ~~ THEN DO ~SetGlobal("OH_Talk","LOCALS",4)
~ EXTERN ~NEERAJ~ 86
END

IF ~~ THEN BEGIN 24 // from:
  SAY #93206 /* ~Drop your weapons, and everyone lives.~ [OH93206] */
  IF ~~ THEN REPLY #93207 /* ~We have no choice.~ */ EXTERN ~OHNKING~ 2
  IF ~~ THEN REPLY #93216 /* ~Not going to happen. Your word is worthless.~ */ GOTO 26
  IF ~~ THEN REPLY #93209 /* ~Never. You bargain with something that means nothing to me, Lanneth.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from:
  SAY #93218 /* ~Damn him! I told him the wards would kill him if he tried using magic.~ [OH93218] */
  IF ~~ THEN EXTERN ~NEERAJ~ 87
END

IF ~~ THEN BEGIN 26 // from: 24.1 24.2
  SAY #93213 /* ~If you say so.~ [OH93213] */
  IF ~~ THEN EXTERN ~NEERAJ~ 89
END

IF ~~ THEN BEGIN 27 // from:
  SAY #93214 /* ~Let us fight.~ [OH93214] */
  IF ~~ THEN DO ~Shout(151)
Enemy()
~ EXIT
END
