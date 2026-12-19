// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHQAIS.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHQAIS~

IF ~~ THEN BEGIN 0 // from:
  SAY #84099 /* ~Hah! Iqbal's arrow strikes true. You are the Great Grumbler, al-Hafiz.~ [OH84099] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 9
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84124 /* ~Hah! They know your reputation well, Hafiz!~ [OH84124] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 9
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84126 /* ~What? My even acknowledging you is a blessing you ill deserve, you piggish lout!~ [OH84126] */
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #84127 /* ~Do not argue so. Obviously, you are both men of great power and ability. To squabble over who is greatest demeans you.~ */ EXTERN ~OHHHAFIZ~ 18
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #84127 /* ~Do not argue so. Obviously, you are both men of great power and ability. To squabble over who is greatest demeans you.~ */ GOTO 6
  IF ~~ THEN REPLY #84128 /* ~If one of you would be so kind as to point me in the direction of the Shroud of the Unproved, I'd be happy to leave you to your debate.~ */ EXTERN ~OHHIQBAL~ 11
  IF ~~ THEN REPLY #84129 /* ~Be silent, the both of you. You're acting like children.~ */ EXTERN ~OHHIQBAL~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84146 /* ~Stop it, the both of you. You're acting like children!~ [OH84146] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 14
END

IF ~~ THEN BEGIN 4 // from:
  SAY #84148 /* ~You'll regret those words when this is over, you decrepit old vulture!~ [OH84148] */
  IF ~~ THEN DO ~AddJournalEntry(85178,INFO)
ActionOverride("OHHIQBAL",Enemy())
ActionOverride("OHHHAFIZ",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84173 /* ~Return from whence you came, little one. The greatest sha'irs of Hawal stand between you and the Unproved's resting place.~ [OH84173] */
  IF ~~ THEN EXTERN ~OHHIQBAL~ 12
END

IF ~~ THEN BEGIN 6 // from: 2.1
  SAY #84187 /* ~They are right. This bickering is beneath us.~ [OH84187] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 17
END

IF ~~ THEN BEGIN 7 // from:
  SAY #84223 /* ~Your words are wasted on such ignorant riffraff.~ [OH84223] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 19
END

IF ~~ THEN BEGIN 8 // from:
  SAY #84247 /* ~Who are you to criticize Hawal's greatest sha'irs?~ [OH84247] */
  IF ~~ THEN EXTERN ~OHHIQBAL~ 16
END

IF ~~ THEN BEGIN 9 // from:
  SAY #84259 /* ~They are no child, Iqbal. And I am not amused.~ [OH84259] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 19
END

IF ~  Global("OHH_shairs_qais","OH7200",1)
~ THEN BEGIN 10 // from:
  SAY #84181 /* ~Good, good dog. You did well to fight with me.~ [OH84181] */
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84182 /* ~Thank you, Master Qais.~ */ DO ~SetGlobal("OHH_shairs_qais","OH7200",2)
~ EXTERN ~HEXXATJ~ 536
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84182 /* ~Thank you, Master Qais.~ */ DO ~SetGlobal("OHH_shairs_qais","OH7200",2)
~ GOTO 16
  IF ~~ THEN REPLY #84183 /* ~And you did well to have me fight with you.~ */ DO ~SetGlobal("OHH_shairs_qais","OH7200",2)
~ GOTO 11
  IF ~~ THEN REPLY #84185 /* ~You would be dead now were it not for me.~ */ DO ~SetGlobal("OHH_shairs_qais","OH7200",2)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.2 10.3
  SAY #84189 /* ~What? Nonsense! You seriously believe those fools posed even the slightest danger to me?~ [OH84189] */
  IF ~~ THEN REPLY #84191 /* ~The danger was more than slight.~ */ GOTO 12
  IF ~~ THEN REPLY #84192 /* ~No, of course not. Who could possibly threaten the great Diya al-Hafiz?~ */ GOTO 15
  IF ~~ THEN REPLY #84193 /* ~Let us pass and we'll call it even.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.2
  SAY #84194 /* ~Know your place, dog, or I'll be forced to punish you. You won't like that.~ [OH84194] */
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84195 /* ~Forgive me, master.~ */ EXTERN ~HEXXATJ~ 535
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84195 /* ~Forgive me, master.~ */ GOTO 13
  IF ~~ THEN REPLY #84196 /* ~Will I like it less than being referred to as a dog? I can't see how.~ */ GOTO 14
  IF ~~ THEN REPLY #84197 /* ~No more than you will like what happens next.~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #84200 /* ~That's better. Good dog. GOOD.~ [OH84200] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 12.2 12.3 23.0 24.0
  SAY #84201 /* ~Bad dog! BAD!~ [OH84201] */
  IF ~~ THEN DO ~AddJournalEntry(85185,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.1
  SAY #84202 /* ~Al-Hafiz—? You dare belittle the great Qais Ra'id by naming me al-Hafiz? You'll pay for this affront, you ignorant cur!~ [OH84202] */
  IF ~~ THEN DO ~AddJournalEntry(85185,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 10.1 13.0
  SAY #84208 /* ~What can I give you as a reward for your loyalty?~ [OH84208] */
  IF ~~ THEN REPLY #84209 /* ~We seek to pass through to the Tomb of the Unproved.~ */ GOTO 17
  IF ~~ THEN REPLY #84210 /* ~The Shroud of the Unproved.~ */ GOTO 18
  IF ~~ THEN REPLY #84211 /* ~You have nothing I desire. I'll settle for your life.~ */ GOTO 23
END

IF ~~ THEN BEGIN 17 // from: 16.0 18.1 19.1
  SAY #84212 /* ~You want to leave? Oh no, no, nonononononononono. Who would keep me company then?~ [OH84212] */
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #84213 /* ~Once I've explored the tomb, I'll return.~ */ GOTO 22
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #84213 /* ~Once I've explored the tomb, I'll return.~ */ GOTO 20
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #84214 /* ~Judging from the other sha'irs, I'd think you'd appreciate a little peace and quiet now.~ */ GOTO 22
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #84214 /* ~Judging from the other sha'irs, I'd think you'd appreciate a little peace and quiet now.~ */ GOTO 21
  IF ~~ THEN REPLY #84215 /* ~Iqbal and Hafiz, just as they have these past centuries.~ */ GOTO 22
  IF ~~ THEN REPLY #84216 /* ~There's a saying my people have: "If you love something, set it free. If you don't, it will kill you horribly in a library buried under the sands of the Zakharan desert."~ */ GOTO 23
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #84217 /* ~You'd like a rag to play with? I'm sure there are better ones to be found; the tomb is crawling with weavers.~ [OH84217] */
  IF ~~ THEN REPLY #84218 /* ~The Shroud of the Unproved is all that I want.~ */ GOTO 19
  IF ~~ THEN REPLY #84219 /* ~If you won't give me the Shroud, then allow me to go explore the tomb.~ */ GOTO 17
  IF ~~ THEN REPLY #84220 /* ~Give me the Shroud of the Unproved or pay the price.~ */ GOTO 23
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #84221 /* ~That's unfortunate. As one of the Unproved's honor guard, I cannot allow you to have the Shroud.~ [OH84221] */
  IF ~~ THEN REPLY #84227 /* ~I'm afraid I cannot allow you to stop me.~ */ GOTO 24
  IF ~~ THEN REPLY #84228 /* ~Can you let me explore the tomb?~ */ GOTO 17
  IF ~~ THEN REPLY #84229 /* ~Then you've outlived your usefulness. Actually, you did that several hundred years ago. Oh well, better late than never.~ */ GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 17.1
  SAY #84230 /* ~Oh. That's all right then. Be on your way, but be sure to come back soon.~ [OH84230] */
  IF ~~ THEN DO ~AddJournalEntry(85184,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 17.3
  SAY #84231 /* ~You make a good point. All right, then, be off with you. But don't stray too far—you might not like where you end up.~ [OH84231] */
  IF ~~ THEN DO ~AddJournalEntry(85184,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 17.0 17.2 17.4
  SAY #84232 /* ~Nooo, I don't think that will work for me. Best you stay here, where I can keep an eye on you.~ [OH84232] */
  IF ~~ THEN REPLY #84233 /* ~I'm afraid that arrangement doesn't work for me.~ */ GOTO 24
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #84233 /* ~I'm afraid that arrangement doesn't work for me.~ */ EXTERN ~DORNJ~ 819
  IF ~~ THEN REPLY #84234 /* ~Sorry, Qais. My favorite thing about libraries has always been leaving them.~ */ GOTO 24
  IF ~~ THEN REPLY #84235 /* ~I'll keep both your eyes on me after I cut them from your skull.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 16.2 17.5 18.2 19.2 22.3
  SAY #84236 /* ~You threaten your master?~ [OH84236] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 24 // from: 19.0 22.0 22.2
  SAY #84239 /* ~You defy your master?~ [OH84239] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 25 // from:
  SAY #84111 /* ~Dogs will eat the tongues of all those who lie and say there is any sha'ir of greater power or skill than Qais Ra'id!~ [OH84111] */
  IF ~~ THEN EXTERN ~OHHIQBAL~ 29
END

IF ~~ THEN BEGIN 26 // from:
  SAY #84113 /* ~There is no comparison to be made, Iqbal. You are dirt beneath my slippers.~ [OH84113] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 23
END
