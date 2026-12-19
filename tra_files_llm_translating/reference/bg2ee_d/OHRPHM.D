// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRPHM.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRPHM~

IF ~  Global("OHR_PENANCE_TRIAL","OH4101",0)
~ THEN BEGIN 0 // from:
  SAY #80127 /* ~Greetings, traveler on the path of light and darkness.~ */
  IF ~~ THEN REPLY #80128 /* ~And a good day to you, milady. What trial awaits us beyond this door?~ */ GOTO 1
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN REPLY #80129 /* ~Is that the path I'm on? I knew I shouldn't have taken directions from a gnome.~ */ EXTERN ~JANJ~ 190
  IF ~  !IfValidForPartyDialogue("JAN")
~ THEN REPLY #80129 /* ~Is that the path I'm on? I knew I shouldn't have taken directions from a gnome.~ */ EXIT
  IF ~~ THEN REPLY #80130 /* ~I've no time for pleasantries, crone. What is the next trial?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #80132 /* ~ 'Tis the Room of Penance.~ */
  IF ~~ THEN REPLY #80133 /* ~And what will I face in the Room of Penance?~ */ GOTO 4
  IF ~~ THEN REPLY #80134 /* ~ 'Tis another obstacle on the path to joining the Trust. Best to get this over with.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #80135 /* ~And with that, I departed.~ */ EXIT
  IF ~~ THEN REPLY #80136 /* ~Penance implies contrition. I've nothing to atone for.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.3 3.3
  SAY #80137 /* ~We've all something to atone for, <PRO_SIRMAAM>. The confessor will not be satisfied without an admission of sin. Take heart, though.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #80138 /* ~Beyond this door lies the Room of Penance.~ */
  IF ~~ THEN REPLY #80139 /* ~Can you tell me anything about it?~ */ GOTO 4
  IF ~~ THEN REPLY #80140 /* ~Sounds like fun. I'll not keep whatever lurks within waiting.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #80141 /* ~The Room of Penance, you say? Well, it's been nice talking to you.~ */ EXIT
  IF ~~ THEN REPLY #80142 /* ~The Trust would have me pay a penalty? For what?~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.0 3.0
  SAY #80143 /* ~The process here is simple enough. To become part of the Trust, the petitioner must prove their loyalty.~ */
  IF ~~ THEN REPLY #80144 /* ~How?~ */ GOTO 5
  IF ~~ THEN REPLY #80145 /* ~So who do I have to kill? I'm joking. I think. I won't have to kill someone to prove my loyalty, will I?~ */ GOTO 5
  IF ~  CheckStatGT(Player1,9,DEX)
~ THEN REPLY #80146 /* ~Prove your loyalty now, old woman. Die for your false goddess!~ */ GOTO 16
  IF ~  CheckStatLT(Player1,10,DEX)
~ THEN REPLY #80146 /* ~Prove your loyalty now, old woman. Die for your false goddess!~ */ GOTO 18
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #80147 /* ~There is nothing purely good or evil in the Twofold Goddess's eyes. There is only the Truth, and that is what you will be asked to reveal.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80148 /* ~Surely the goddess knows the Truth?~ */ EXTERN ~RASAADJ~ 618
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80148 /* ~Surely the goddess knows the Truth?~ */ GOTO 7
  IF ~~ THEN REPLY #80149 /* ~And if I don't?~ */ GOTO 6
  IF ~  CheckStatGT(Player1,9,DEX)
~ THEN REPLY #80150 /* ~So when I kill you in a few seconds, your goddess will not see that as purely evil? I'd suggest you seek a better quality of deity, but unfortunately, you've no time left to find one.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,10,DEX)
~ THEN REPLY #80150 /* ~So when I kill you in a few seconds, your goddess will not see that as purely evil? I'd suggest you seek a better quality of deity, but unfortunately, you've no time left to find one.~ */ GOTO 18
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #80152 /* ~That would be... inadvisable.~ */
  IF ~~ THEN REPLY #80153 /* ~I understand.~ */ GOTO 7
  IF ~~ THEN REPLY #80154 /* ~And that answer is... unhelpful. I'll be going now.~ */ EXIT
  IF ~  CheckStatGT(Player1,9,DEX)
~ THEN REPLY #80155 /* ~And if I slay you where you sit? Would that also be "inadvisable"?~ */ GOTO 16
  IF ~  CheckStatLT(Player1,10,DEX)
~ THEN REPLY #80155 /* ~And if I slay you where you sit? Would that also be "inadvisable"?~ */ GOTO 18
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.0
  SAY #80156 /* ~The goddess knows all, but you'll not be talking to the goddess—just one of her servants. He will ask you to reveal a wrongdoing.~ */
  IF ~~ THEN REPLY #80157 /* ~And if I've done nothing wrong?~ */ GOTO 8
  IF ~~ THEN REPLY #80158 /* ~Oh yeah? Whose?~ */ GOTO 8
  IF ~  CheckStatGT(Player1,9,DEX)
~ THEN REPLY #80159 /* ~Then I'd best do something worthy of confessing. Prepare to die, crone.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,10,DEX)
~ THEN REPLY #80159 /* ~Then I'd best do something worthy of confessing. Prepare to die, crone.~ */ GOTO 18
END

IF ~~ THEN BEGIN 8 // from: 2.0 7.0 7.1
  SAY #80160 /* ~The wrongdoing need not be yours.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80161 /* ~Ah. I see.~ */ EXTERN ~RASAADJ~ 619
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80161 /* ~Ah. I see.~ */ GOTO 9
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80162 /* ~That's convenient. And a tad unsettling.~ */ EXTERN ~RASAADJ~ 619
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80162 /* ~That's convenient. And a tad unsettling.~ */ GOTO 9
  IF ~~ THEN REPLY #80163 /* ~What of the penance?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1 8.3 8.4
  SAY #80165 /* ~After the confession, you will be assigned an act of penance.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80166 /* ~Why should I pay penance if I've done nothing wrong?~ */ EXTERN ~RASAADJ~ 620
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80166 /* ~Why should I pay penance if I've done nothing wrong?~ */ GOTO 12
  IF ~~ THEN REPLY #80167 /* ~That sounds like the exact opposite of fun. So I'll be taking my leave of you now.~ */ EXIT
  IF ~~ THEN REPLY #80168 /* ~And if I refuse to accept it?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.3
  SAY #80169 /* ~Then you will have failed the test.~ */
  IF ~~ THEN REPLY #80170 /* ~Then I guess I'd best accept my confessor's judgment.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #80171 /* ~Well, that's not so bad.~ */ GOTO 11
  IF ~~ THEN REPLY #80172 /* ~Failing a meaningless test? I'll not lose sleep over that.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.1 10.2
  SAY #80173 /* ~And you will be killed.~ */
  IF ~~ THEN REPLY #80174 /* ~Hm. Best for everyone then if I don't fail the test.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #80175 /* ~A suggestion, for future discussions? Next time, lead with the "being killed" part. Far more dramatic that way.~ */ GOTO 12
  IF ~  CheckStatGT(Player1,9,DEX)
~ THEN REPLY #80176 /* ~Perhaps I will, but I'll see you dead first, witch!~ */ GOTO 16
  IF ~  CheckStatLT(Player1,10,DEX)
~ THEN REPLY #80176 /* ~Perhaps I will, but I'll see you dead first, witch!~ */ GOTO 18
END

IF ~~ THEN BEGIN 12 // from: 9.1 11.1
  SAY #80178 /* ~If you've a problem with the arrangement, take it up with your brother-confessor.~ */
  IF ~~ THEN REPLY #80179 /* ~Perhaps I'll do that.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #80180 /* ~I think I'd rather take it up with... someone else. Someone who's not in something called the Room of Penance.~ */ EXIT
  IF ~~ THEN REPLY #80181 /* ~I'd rather take it up with Collus Darathon.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #80182 /* ~Only those who pass the tests and join the Trust may speak with Collus.~ */
  IF ~~ THEN REPLY #80183 /* ~I'd best be about this, then.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80184 /* ~Wellll... I don't need to talk with him THAT badly...~ */ EXTERN ~RASAADJ~ 621
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #80184 /* ~Wellll... I don't need to talk with him THAT badly...~ */ GOTO 15
  IF ~~ THEN REPLY #80185 /* ~We'll see, old woman. We'll see.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #80186 /* ~I said nothing of speaking with him.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.4
  SAY #80188 /* ~Explain yourself, <PRO_SIRMAAM>.~ */
  IF ~~ THEN REPLY #80189 /* ~I think I will—to my confessor.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #80190 /* ~I think I'll pass on that for the moment. Farewell.~ */ EXIT
  IF ~  CheckStatGT(Player1,9,DEX)
~ THEN REPLY #80191 /* ~I will kill Collus Darathon. Is that explanation enough for you, you addled old hag?~ */ GOTO 17
  IF ~  CheckStatLT(Player1,10,DEX)
~ THEN REPLY #80191 /* ~I will kill Collus Darathon. Is that explanation enough for you, you addled old hag?~ */ GOTO 18
END

IF ~~ THEN BEGIN 15 // from: 13.2
  SAY #80192 /* ~Will you join the Twofold Trust, then? Will you enter the Room of Penance?~ */
  IF ~~ THEN REPLY #80193 /* ~I will.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #80194 /* ~Maybe later. Much, much later.~ */ EXIT
  IF ~  CheckStatGT(Player1,9,DEX)
~ THEN REPLY #80195 /* ~I'll decide after I've finished killing you.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,10,DEX)
~ THEN REPLY #80195 /* ~I'll decide after I've finished killing you.~ */ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 4.2 5.3 6.2 7.2 11.2 15.2
  SAY #80196 /* ~O Twofold Goddess, guide my hand! Help me smite this unbeliever!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.2
  SAY #80197 /* ~I give my life gladly for my savior, Collus!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 4.3 5.4 6.3 7.3 11.3 14.3 15.3
  SAY #80198 /* ~ASSASSINS! Cutthroats are loose in the temple! Guards, to me!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~  Global("OHR_PENANCE_TRIAL","OH4101",9)
~ THEN BEGIN 19 // from:
  SAY #100268 /* ~I trust your assigned act of penance will keep you occupied for a time. Go now and carry out your task.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_PENANCE_TRIAL","OH4101",7)
~ THEN BEGIN 20 // from:
  SAY #80182 /* ~Only those who pass the tests and join the Trust may speak with Collus.~ */
  IF ~~ THEN EXIT
END
