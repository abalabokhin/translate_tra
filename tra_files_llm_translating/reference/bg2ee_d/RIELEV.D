// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIELEV.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIELEV~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #11556 /* ~Aaa... who be thee? Servants of the master?~ [RIELEV02] */
  IF ~~ THEN REPLY #11557 /* ~By the gods, what happened to you, man?~ */ GOTO 1
  IF ~~ THEN REPLY #11559 /* ~Who is the master that you speak of?~ */ GOTO 2
  IF ~~ THEN REPLY #11560 /* ~I am servant to no one. Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #11565 /* ~Silence yourself! I've no time to speak with... "pickled" men today.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #11584 /* ~I am... dying... or dead... I remember not which. Where is the master?~ */
  IF ~~ THEN REPLY #11591 /* ~Who is the master that you speak of?~ */ GOTO 2
  IF ~~ THEN REPLY #11592 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #11593 /* ~Silence yourself! I've no time to speak with... "pickled" men today.~ */ GOTO 4
  IF ~~ THEN REPLY #11594 /* ~I have no idea where the master is, and if he is the one who imprisoned me, he'd best not come within reach.~ */ GOTO 5
  IF ~~ THEN REPLY #11614 /* ~Tell me, friend, do you know how to leave this place? How to escape?~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0 3.1 5.4
  SAY #11595 /* ~He was my friend, I think... cast out, and one of us no longer... I cannot remember... Are you to take my place?~ */
  IF ~~ THEN REPLY #11610 /* ~As a servant of this bastard you call master? I think not. I will kill him if I can.~ */ GOTO 5
  IF ~~ THEN REPLY #11611 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #11612 /* ~I have no time to speak with dead men in jars. Leave me to my searching.~ */ GOTO 4
  IF ~~ THEN REPLY #11613 /* ~Tell me, friend, do you know how to leave this place? How to escape?~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1 2.1 5.3
  SAY #11596 /* ~It is difficult to... to remember... I was Rielev... dead, I think.~ */
  IF ~~ THEN REPLY #11615 /* ~Tell me, friend, do you know how to leave this place? How to escape?~ */ GOTO 6
  IF ~~ THEN REPLY #11616 /* ~Who is this master that you speak of?~ */ GOTO 2
  IF ~~ THEN REPLY #11617 /* ~I'm not sure that I understand what is going on here. Are you living or dead?~ */ GOTO 7
  IF ~~ THEN REPLY #11619 /* ~I have no time to speak with dead men in jars. Leave me to my searching.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.2 2.2 3.3 5.1
  SAY #11597 /* ~Suspended, I be... I am... dying... dead. No matter, I must be your cruel dream as you are mine.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.3 2.0
  SAY #11598 /* ~Strangers be ye? Aaaa... things have gone... bad... since I have died. Threaten not the master, for you shall... surely... perish... Driven is he, and power he seeks...~ */
  IF ~~ THEN REPLY #11599 /* ~Are you dead or living? I don't understand what is happening here.~ */ GOTO 7
  IF ~~ THEN REPLY #11600 /* ~I will threaten who I wish, you freak! You are dead anyway and not worth my time.~ */ GOTO 4
  IF ~~ THEN REPLY #11601 /* ~Tell me, friend, do you know how to leave this place? How to escape?~ */ GOTO 6
  IF ~~ THEN REPLY #11607 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #11609 /* ~Who is the master?~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 1.4 2.3 3.0 5.2
  SAY #11622 /* ~Prisoners be ye? Truly I have been... dead, but not dead too long. I seek... release... I have been alone for... too long. The master can take nothing more... I am forgotten.~ */
  IF ~~ THEN REPLY #11623 /* ~What do you mean by "forgotten"? Why are you in this... jar?~ */ GOTO 17
  IF ~~ THEN REPLY #11624 /* ~What release do you seek? Can I be of assistance?~ */ GOTO 10
  IF ~~ THEN REPLY #11625 /* ~This doesn't seem to be going anywhere. I shall find my own way out.~ */ GOTO 8
  IF ~~ THEN REPLY #11627 /* ~Are you dead or living? I don't understand what is happening here.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 3.2 5.0 6.3
  SAY #11626 /* ~Neither, neither. I am... between... the master has forgotten me... not killed me.~ */
  IF ~~ THEN REPLY #11628 /* ~What do you mean by "forgotten"? Why are you in this... jar?~ */ GOTO 17
  IF ~~ THEN REPLY #11629 /* ~Is it true death that you wish? You wish me to release you from this state of non-death?~ */ GOTO 10
  IF ~~ THEN REPLY #11630 /* ~This doesn't seem to be going anywhere. I shall find my own way out.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.2 7.2 9.1 10.1 11.2 12.1
  SAY #11631 /* ~Please! I am alone here. For too long, alone. If you must... escape... release me...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 17.0
  SAY #11632 /* ~Eternal... life... was to be my reward for faithful service. The master has suspended me until he can cure me... return my youth to me...~ */
  IF ~~ THEN REPLY #11733 /* ~He has forgotten you then, hasn't he...? But if you were a faithful servant, why?~ */ GOTO 18
  IF ~~ THEN REPLY #11734 /* ~I care not for your sorrowful story. I must return to my task.~ */ GOTO 8
  IF ~~ THEN REPLY #11752 /* ~You desire release from this non-death? How can I help you?~ */ GOTO 10
  IF ~~ THEN REPLY #11763 /* ~How long have you been in this... state?~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 6.1 7.1 9.2 11.0 12.0
  SAY #11785 /* ~Release... yes! Master! I—I no longer wish to come back! Let me slip into the oblivion that has been denied me! Please!~ [RIELEV08] */
  IF ~~ THEN REPLY #11786 /* ~Calmly, my friend. How is it that I can help?~ */ GOTO 19
  IF ~~ THEN REPLY #11791 /* ~This is pointless. I must return to the task of escaping.~ */ GOTO 8
END

IF ~~ THEN BEGIN 11 // from: 9.3
  SAY #11801 /* ~I know not... Days... years... It is all the same, and my mind cannot grasp it. All alone.~ */
  IF ~~ THEN REPLY #11803 /* ~I am sorry. Is there some way that I can help you?~ */ GOTO 10
  IF ~~ THEN REPLY #11804 /* ~He has forgotten you then, hasn't he...? But if you were a faithful servant, why?~ */ GOTO 18
  IF ~~ THEN REPLY #11805 /* ~This is pointless. I must return to the task of escaping.~ */ GOTO 8
END

IF ~~ THEN BEGIN 12 // from: 18.0
  SAY #11808 /* ~He has forgotten because he does not wish to remember... what was taken... I barely remember myself.~ */
  IF ~~ THEN REPLY #11810 /* ~Do you want me to give you a release from this non-death?~ */ GOTO 10
  IF ~~ THEN REPLY #11812 /* ~This is pointless. I must return to the task of escaping.~ */ GOTO 8
END

IF ~~ THEN BEGIN 13 // from: 20.0
  SAY #11814 /* ~They may know how the master exits the complex. Will you take these cells to revive them and learn what you can, in return for this path to freedom I have offered ye?~ */
  IF ~OR(5)
!InParty("Imoen")
Dead("Imoen")
!See("Imoen")
StateCheck("Imoen",STATE_SLEEPING)
!See(Player1)
~ THEN REPLY #11839 /* ~I will take the cells and revive the other servants. Have peace at last.~ */ GOTO 14
  IF ~OR(5)
!InParty("Imoen")
Dead("Imoen")
!See("Imoen")
StateCheck("Imoen",STATE_SLEEPING)
!See(Player1)
~ THEN REPLY #11840 /* ~I don't need these cells or crystals to escape this place. I will not help you.~ */ GOTO 15
  IF ~InParty("Imoen")
See("Imoen")
!Dead("Imoen")
!StateCheck("Imoen",STATE_SLEEPING)
See(Player1)
~ THEN REPLY #37846 /* ~I will take the cells and revive the other servants. Have peace at last.~ */ GOTO 21
  IF ~InParty("Imoen")
See("Imoen")
!Dead("Imoen")
!StateCheck("Imoen",STATE_SLEEPING)
See(Player1)
~ THEN REPLY #37847 /* ~I don't need these cells or crystals to escape this place. I will not help you.~ */ GOTO 22
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #11842 /* ~I thank ye... go and leave me to oblivion at last.~ */
  IF ~!IsValidForPartyDialog("Jaheira")~ THEN DO ~GiveItemCreate("Misc4e",LastTalkedToBy,1,0,0)
AddexperienceParty(4000)
TriggerActivation("Rielevdeadtrigger",TRUE)
DestroySelf()
~ SOLVED_JOURNAL #47517 /* ~Free Rielev from his life support

Rielev has been released from his overlong life. I took the crystal that apparently powered the device that he floated in, but not before he said that it might be used to activate other servants in similar devices.~ */ EXIT
  IF ~IsValidForPartyDialog("Jaheira")~ THEN DO ~GiveItemCreate("Misc4e",LastTalkedToBy,1,0,0)
AddexperienceParty(1000)
TriggerActivation("Rielevdeadtrigger",TRUE)
DestroySelf()~ SOLVED_JOURNAL #47517 /* ~Free Rielev from his life support

Rielev has been released from his overlong life. I took the crystal that apparently powered the device that he floated in, but not before he said that it might be used to activate other servants in similar devices.~ */ EXTERN ~JAHEIRAJ~ 308
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #11843 /* ~You are heartless. I again feel hate.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 16 // from:
  SAY #11846 /* ~Leave me! Take the crystals and return me to oblivion!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 6.0 7.0
  SAY #19951 /* ~I was a... faithful hound to the master. A friend, even. I was... dying... or dead, I cannot remember which. Truly you are a stranger to this place.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 18 // from: 9.0 11.1
  SAY #19955 /* ~I begin to understand. The master has left my side for study of another. He seeks to awaken power... a study of life and death, but I cannot bear the roll of years. ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 19 // from: 10.0
  SAY #17355 /* ~This... unit that contains me is powered by cells, by crystals. Take them and I can sleep... die... again die at last.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #17356 /* ~I know you are prisoners. Some things do not change. You must escape this place and the master's experiments. There are others... like me, but of more recent experiments...~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 21 // from: 13.2
  SAY #37848 /* ~I thank thee. Go and leave me to oblivion at last. Sweet sleep...~ [RIELEV06] */
  IF ~~ THEN DO ~GiveItemCreate("Misc4e",LastTalkedToBy,1,0,0)
AddexperienceParty(4000)
TriggerActivation("Rielevdeadtrigger",TRUE)
DestroySelf()
~ SOLVED_JOURNAL #47517 /* ~Free Rielev from his life support

Rielev has been released from his overlong life. I took the crystal that apparently powered the device that he floated in, but not before he said that it might be used to activate other servants in similar devices.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 13.3
  SAY #37849 /* ~You are heartless. I again feel hate.~ */
  IF ~~ THEN EXTERN ~IMOENJ~ 4
END
