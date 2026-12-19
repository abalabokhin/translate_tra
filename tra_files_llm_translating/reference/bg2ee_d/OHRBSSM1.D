// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRBSSM1.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRBSSM1~

IF ~  Global("ohr_bssm_plot","oh4100",0)
~ THEN BEGIN 0 // from:
  SAY #79104 /* ~What is this I see before me? Are you real, or am I gripped by madness?~ */
  IF ~  Dead("ohrbssm2")
Dead("ohrbssm3")
~ THEN REPLY #79105 /* ~I'm real enough. Save your strength; I'll have you freed in a moment.~ */ DO ~SetGlobal("OHR_BSSM_TALK","GLOBAL",1)
~ GOTO 6
  IF ~  OR(2)
!Dead("ohrbssm2")
!Dead("ohrbssm3")
~ THEN REPLY #79105 /* ~I'm real enough. Save your strength; I'll have you freed in a moment.~ */ DO ~SetGlobal("OHR_BSSM_TALK","GLOBAL",1)
~ EXTERN ~OHRBSSM2~ 0
  IF ~~ THEN REPLY #79106 /* ~Quite possibly a bit of both.~ */ DO ~SetGlobal("OHR_BSSM_TALK","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #79107 /* ~This is a place of madness. But I'm real enough.~ */ DO ~SetGlobal("OHR_BSSM_TALK","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 0.3
  SAY #79108 /* ~What are you doing?~ */
  IF ~  Dead("ohrbssm2")
Dead("ohrbssm3")
~ THEN REPLY #79109 /* ~I'm freeing you.~ */ GOTO 6
  IF ~  OR(2)
!Dead("ohrbssm2")
!Dead("ohrbssm3")
~ THEN REPLY #79109 /* ~I'm freeing you.~ */ EXTERN ~OHRBSSM2~ 0
  IF ~~ THEN REPLY #79110 /* ~I haven't decided yet.~ */ EXIT
  IF ~~ THEN REPLY #79111 /* ~Putting you out of your misery.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 8.0 8.1
  SAY #79123 /* ~ 'Tis the will of Collus. We endure that we may know the harm that too much time in the light may bring.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
Dead("ohrbssm2")
Dead("ohrbssm3")
~ THEN REPLY #79124 /* ~There are better ways.~ */ GOTO 3
  IF ~  IfValidForPartyDialogue("RASAAD")
OR(2)
!Dead("ohrbssm2")
!Dead("ohrbssm3")
~ THEN REPLY #79124 /* ~There are better ways.~ */ EXTERN ~RASAADJ~ 509
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79124 /* ~There are better ways.~ */ GOTO 3
  IF ~  IfValidForPartyDialogue("RASAAD")
Dead("ohrbssm2")
Dead("ohrbssm3")
~ THEN REPLY #79125 /* ~You need to be left out in the blazing sun for whichever goddess knows however long to know that?~ */ GOTO 3
  IF ~  IfValidForPartyDialogue("RASAAD")
OR(2)
!Dead("ohrbssm2")
!Dead("ohrbssm3")
~ THEN REPLY #79125 /* ~You need to be left out in the blazing sun for whichever goddess knows however long to know that?~ */ EXTERN ~RASAADJ~ 509
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79125 /* ~You need to be left out in the blazing sun for whichever goddess knows however long to know that?~ */ GOTO 3
  IF ~~ THEN REPLY #79126 /* ~Well... I guess I'll leave you to it, then.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.2 2.3 2.5 7.0 7.1
  SAY #79129 /* ~Go now. Leave us to our meditations.~ */
  IF ~  Dead("ohrbssm2")
Dead("ohrbssm3")
~ THEN REPLY #79130 /* ~I'd gladly leave you to meditate, but not to die.~ */ GOTO 9
  IF ~  OR(2)
!Dead("ohrbssm2")
!Dead("ohrbssm3")
~ THEN REPLY #79130 /* ~I'd gladly leave you to meditate, but not to die.~ */ EXTERN ~OHRBSSM2~ 4
  IF ~  Dead("ohrbssm2")
Dead("ohrbssm3")
~ THEN REPLY #79131 /* ~This isn't meditation. I've seen people meditate, and you, my friend, are not meditating. What you're doing would be better described as "baking."~ */ GOTO 9
  IF ~  OR(2)
!Dead("ohrbssm2")
!Dead("ohrbssm3")
~ THEN REPLY #79131 /* ~This isn't meditation. I've seen people meditate, and you, my friend, are not meditating. What you're doing would be better described as "baking."~ */ EXTERN ~OHRBSSM2~ 4
  IF ~~ THEN REPLY #79132 /* ~As you wish.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 10.0 10.2
  SAY #79142 /* ~What you say makes sense...~ */
  IF ~  Dead("ohrbssm2")
Dead("ohrbssm3")
~ THEN GOTO 13
  IF ~  OR(2)
!Dead("ohrbssm2")
!Dead("ohrbssm3")
~ THEN EXTERN ~OHRBSSM2~ 6
  IF ~  Dead("ohrbssm2")
Dead("ohrbssm3")
IfValidForPartyDialogue("VICONIA")
~ THEN GOTO 13
  IF ~  OR(2)
!Dead("ohrbssm2")
!Dead("ohrbssm3")
IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 308
END

IF ~~ THEN BEGIN 5 // from:
  SAY #79151 /* ~The <PRO_RACE> is right. This is madness. No more! Who is with me?~ */
  IF ~~ THEN DO ~SetGlobal("OHR_BSSM_LEAVE","OH4100",1)
AddJournalEntry(85047,INFO)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
DropInventory()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.0 1.0
  SAY #79112 /* ~No! You mustn't!~ */
  IF ~~ THEN REPLY #79113 /* ~What?~ */ GOTO 8
  IF ~~ THEN REPLY #79114 /* ~Perhaps you are gripped by madness after all...~ */ GOTO 8
  IF ~~ THEN REPLY #79115 /* ~No one tells <CHARNAME> what <PRO_HESHE> must or mustn't do.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #79116 /* ~This is the will of Collus. We endure that we may know the harm that light may bring.~ */
  IF ~~ THEN REPLY #79117 /* ~There are better ways.~ */ GOTO 3
  IF ~~ THEN REPLY #79118 /* ~You need to be left out in the blazing sun for whichever goddess knows however long to know that?~ */ GOTO 3
  IF ~~ THEN REPLY #79119 /* ~Well... I guess I'll leave you to it, then.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0 6.1
  SAY #79120 /* ~We do this of our own free will.~ */
  IF ~~ THEN REPLY #79121 /* ~But why?~ */ GOTO 2
  IF ~~ THEN REPLY #79122 /* ~I'm not sure you completely grasp the free will concept...~ */ GOTO 2
END

IF ~~ THEN BEGIN 9 // from: 3.0 3.2
  SAY #79133 /* ~Please, go! We're not to talk to anyone. If we're caught, we'll be punished.~ */
  IF ~~ THEN REPLY #79134 /* ~Think, damn you! You've been left to boil in the sun—as a lesson. And even so, you tremble at the thought of what awaits if you're caught talking. What has Collus done to earn such loyalty?~ */ GOTO 10
  IF ~~ THEN REPLY #79135 /* ~Punished? And this situation you're in is considered what, tea and crumpets?~ */ GOTO 10
  IF ~~ THEN REPLY #79136 /* ~Very well. You chose your fate; I'll leave you to it.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1
  SAY #79137 /* ~Collus brought us the Twofold Truth.~ */
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #79138 /* ~He brought you terror and torment. You owe him nothing—certainly not your lives.~ */ GOTO 4
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #79138 /* ~He brought you terror and torment. You owe him nothing—certainly not your lives.~ */ GOTO 11
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79139 /* ~And look where that truth has landed you.~ */ GOTO 4
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79139 /* ~And look where that truth has landed you.~ */ GOTO 11
  IF ~~ THEN REPLY #79140 /* ~He's brought you madness. I bring you freedom.~ */ GOTO 12
  IF ~~ THEN REPLY #79141 /* ~He's brought you insanity and pain. I bring you freedom... and death.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.1 10.3
  SAY #79147 /* ~Begone! We belong to the Twofold now. We'll not be seduced away from the goddess!~ */
  IF ~~ THEN REPLY #79148 /* ~It is sad you value the approval of your tormenter more than you do your own lives. But they are your lives. If this is how you choose to spend them—or lose them—I'll respect your wishes.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
  IF ~~ THEN REPLY #79149 /* ~Perhaps not, but you're hardly in a position to STOP me from cutting you loose.~ */ GOTO 12
  IF ~~ THEN REPLY #79150 /* ~As you wish.~ */ DO ~SetGlobal("ohr_bssm_plot","oh4100",1)
AddJournalEntry(85045,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.4 11.1
  SAY #79152 /* ~Curse you, <PRO_RACE>! Your selfishness has doomed me!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_BSSM_LEAVE","OH4100",1)
SetGlobal("ohr_bssm_plot","oh4100",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 4.0 4.2
  SAY #79156 /* ~Yes, free me!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_BSSM_LEAVE","OH4100",1)
AddJournalEntry(85046,INFO)
AddXPObject(Player1,500)
AddXPObject(Player2,500)
AddXPObject(Player3,500)
AddXPObject(Player4,500)
AddXPObject(Player5,500)
AddXPObject(Player6,500)
DropInventory()
EscapeArea()
~ EXIT
END

IF ~  Global("ohr_bssm_plot","oh4100",1)
RandomNum(4,1)
~ THEN BEGIN 14 // from:
  SAY #95141 /* ~The light! It burns!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_bssm_plot","oh4100",1)
RandomNum(4,2)
~ THEN BEGIN 15 // from:
  SAY #95142 /* ~Leave us to our meditations.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_bssm_plot","oh4100",1)
RandomNum(4,3)
~ THEN BEGIN 16 // from:
  SAY #95143 /* ~Our lesson is harsh, but we will endure.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_bssm_plot","oh4100",1)
RandomNum(4,4)
~ THEN BEGIN 17 // from:
  SAY #95144 /* ~The Twofold will preserve me.~ */
  IF ~~ THEN EXIT
END
