// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRBSSM2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRBSSM2~

IF ~~ THEN BEGIN 0 // from:
  SAY #79112 /* ~No! You mustn't!~ */
  IF ~~ THEN REPLY #79113 /* ~What?~ */ GOTO 2
  IF ~~ THEN REPLY #79114 /* ~Perhaps you are gripped by madness after all...~ */ GOTO 2
  IF ~~ THEN REPLY #79115 /* ~No one tells <CHARNAME> what <PRO_HESHE> must or mustn't do.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #79116 /* ~This is the will of Collus. We endure that we may know the harm that light may bring.~ */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79117 /* ~There are better ways.~ */ EXTERN ~VICONIJ~ 305
  IF ~  !IfValidForPartyDialogue("VICONIA")
IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79117 /* ~There are better ways.~ */ EXTERN ~RASAADJ~ 509
  IF ~  !IfValidForPartyDialogue("RASAAD")
!IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79117 /* ~There are better ways.~ */ EXTERN ~OHRBSSM1~ 3
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79118 /* ~You need to be left out in the blazing sun for whichever goddess knows however long to know that?~ */ EXTERN ~VICONIJ~ 306
  IF ~  !IfValidForPartyDialogue("VICONIA")
IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79118 /* ~You need to be left out in the blazing sun for whichever goddess knows however long to know that?~ */ EXTERN ~RASAADJ~ 509
  IF ~  !IfValidForPartyDialogue("RASAAD")
!IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79118 /* ~You need to be left out in the blazing sun for whichever goddess knows however long to know that?~ */ EXTERN ~OHRBSSM1~ 3
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79119 /* ~Well... I guess I'll leave you to it, then.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXTERN ~VICONIJ~ 307
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79119 /* ~Well... I guess I'll leave you to it, then.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #79120 /* ~We do this of our own free will.~ */
  IF ~~ THEN REPLY #79121 /* ~But why?~ */ EXTERN ~OHRBSSM1~ 2
  IF ~~ THEN REPLY #79122 /* ~I'm not sure you completely grasp the free will concept...~ */ EXTERN ~OHRBSSM1~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #79128 /* ~The Sun Soul is a house built on lies. It is only through Collus that we will know the Twofold Truth.~ */
  IF ~~ THEN EXTERN ~OHRBSSM1~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #79133 /* ~Please, go! We're not to talk to anyone. If we're caught, we'll be punished.~ */
  IF ~~ THEN REPLY #79134 /* ~Think, damn you! You've been left to boil in the sun—as a lesson. And even so, you tremble at the thought of what awaits if you're caught talking. What has Collus done to earn such loyalty?~ */ GOTO 5
  IF ~~ THEN REPLY #79135 /* ~Punished? And this situation you're in is considered what, tea and crumpets?~ */ GOTO 6
  IF ~~ THEN REPLY #79136 /* ~Very well. You chose your fate; I'll leave you to it.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #79137 /* ~Collus brought us the Twofold Truth.~ */
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #79138 /* ~He brought you terror and torment. You owe him nothing—certainly not your lives.~ */ EXTERN ~OHRBSSM1~ 4
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #79138 /* ~He brought you terror and torment. You owe him nothing—certainly not your lives.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79139 /* ~And look where that truth has landed you.~ */ EXTERN ~OHRBSSM1~ 4
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79139 /* ~And look where that truth has landed you.~ */ GOTO 7
  IF ~~ THEN REPLY #79140 /* ~He's brought you madness. I bring you freedom.~ */ GOTO 8
  IF ~~ THEN REPLY #79141 /* ~He's brought you insanity and pain. I bring you freedom... and death.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #79143 /* ~Don't listen to <PRO_HIMHER>—<PRO_HESHE>'s been sent to tempt us from the true path!~ */
  IF ~~ THEN REPLY #79144 /* ~I'll not free any who do not wish it. But I beg you, use whatever reason you've got left. This is no education: It is torture, plain and simple.~ */ EXTERN ~OHRBSSM1~ 5
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79145 /* ~You're not on a path, you idiot. You're staked to the ground in the blazing sun.~ */ EXTERN ~OHRBSSM1~ 5
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79145 /* ~You're not on a path, you idiot. You're staked to the ground in the blazing sun.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79146 /* ~I offer you life. Do not be so foolish as to reject it.~ */ EXTERN ~OHRBSSM1~ 5
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79146 /* ~I offer you life. Do not be so foolish as to reject it.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.1 5.3 6.2 6.4
  SAY #79147 /* ~Begone! We belong to the Twofold now. We'll not be seduced away from the goddess!~ */
  IF ~~ THEN REPLY #79148 /* ~It is sad you value the approval of your tormenter more than you do your own lives. But they are your lives. If this is how you choose to spend them—or lose them—I'll respect your wishes.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
  IF ~~ THEN REPLY #79149 /* ~Perhaps not, but you're hardly in a position to STOP me from cutting you loose.~ */ GOTO 8
  IF ~~ THEN REPLY #79150 /* ~As you wish.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.4 7.1
  SAY #79152 /* ~Curse you, <PRO_RACE>! Your selfishness has doomed me!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_BSSM_LEAVE","OH4100",1)
SetGlobal("ohr_bssm_plot","oh4100",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("OHR_BSSM_LEAVE","OH4100",1)
SetGlobal("ohr_bssm_plot","oh4100",1)
~ EXTERN ~VICONIJ~ 309
END

IF ~  Global("OHR_BSSM_LEAVE","OH4100",0)
RandomNum(4,1)
~ THEN BEGIN 9 // from:
  SAY #95141 /* ~The light! It burns!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_BSSM_LEAVE","OH4100",0)
RandomNum(4,2)
~ THEN BEGIN 10 // from:
  SAY #95142 /* ~Leave us to our meditations.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_BSSM_LEAVE","OH4100",0)
RandomNum(4,3)
~ THEN BEGIN 11 // from:
  SAY #95143 /* ~Our lesson is harsh, but we will endure.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_BSSM_LEAVE","OH4100",0)
RandomNum(4,4)
~ THEN BEGIN 12 // from:
  SAY #95144 /* ~The Twofold will preserve me.~ */
  IF ~~ THEN EXIT
END
