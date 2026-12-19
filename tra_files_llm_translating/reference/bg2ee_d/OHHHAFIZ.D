// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHHAFIZ.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHHAFIZ~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #84086 /* ~Who are you? What are you doing here?~ [OH84086] */
  IF ~~ THEN REPLY #84087 /* ~I am <CHARNAME>. I seek the Shroud of the Unproved.~ */ DO ~SetGlobal("OHH_shairs","OH7200",2)
~ GOTO 15
  IF ~~ THEN REPLY #84088 /* ~I guess that would be me. <CHARNAME>. Who are you, now?~ */ DO ~SetGlobal("OHH_shairs","OH7200",2)
~ GOTO 4
  IF ~~ THEN REPLY #84089 /* ~What concern is that of yours?~ */ DO ~SetGlobal("OHH_shairs","OH7200",2)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84097 /* ~How long have we been here now, Iqbal?~ [OH84097] */
  IF ~~ THEN EXTERN ~OHHIQBAL~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84101 /* ~Only fools and madmen could fail to recognize the terrifying power we wield.~ [OH84101] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #84102 /* ~What concern is it of ours? We are the honor guard of the Unproved, you wretched clod! Divining the reason for your presence here is our ONLY concern!~ [OH84102] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 7
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #84103 /* ~You do not recognize the august personage of Diya al-Hafiz, premier sha'ir of the Hawal caliphate?~ [OH84103] */
  IF ~~ THEN REPLY #84104 /* ~Forgive me, noble sir. I do not know your name.~ */ GOTO 22
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84105 /* ~Premier what of the what now?~ */ EXTERN ~HEXXATJ~ 533
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84105 /* ~Premier what of the what now?~ */ GOTO 22
  IF ~~ THEN REPLY #84106 /* ~Diya al-Hafiz? Of the Thayan al-Hafizes?~ */ GOTO 6
  IF ~~ THEN REPLY #84107 /* ~Do you recognize the face of your destroyer?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.4
  SAY #84108 /* ~You dare threaten the greatest sha'ir in Hawal? Jackals will feast on your corpse, you impudent ruffian!~ [OH84108] */
  IF ~~ THEN DO ~AddJournalEntry(85178,INFO)
Enemy()
ActionOverride("OHHIQBAL",Enemy())
ActionOverride("OHHQAIS",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.3
  SAY #84118 /* ~What...?~ [OH84118] */
  IF ~~ THEN REPLY #84119 /* ~Are you related to Rafi al-Hafiz? He and I went hunting together once. Bit full of himself, but a nice guy overall.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #84120 /* ~I know nothing of this man.~ [OH84120] */
  IF ~~ THEN REPLY #84121 /* ~Oh. Then I'm afraid I have no idea who you are.~ */ GOTO 22
  IF ~~ THEN REPLY #84122 /* ~Your ignorance astonishes me, Diya al-Hafiz.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #84123 /* ~You dare call me ignorant?~ [OH84123] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 1
END

IF ~~ THEN BEGIN 9 // from:
  SAY #84125 /* ~Be silent, Ra'id! My name is fouled when spoken by the lips of such as you.~ [OH84125] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #84131 /* ~I'll extinguish it if you don't shut up, Iqbal.~ [OH84131] */
  IF ~~ THEN EXTERN ~OHHIQBAL~ 6
END

IF ~~ THEN BEGIN 11 // from: 13.2
  SAY #84136 /* ~You would let this gnat defend your honor, Iqbal? It took some digging, but you've reached a new low.~ [OH84136] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 3
END

IF ~~ THEN BEGIN 12 // from: 13.0
  SAY #84137 /* ~No sane person could question it.~ [OH84137] */
  IF ~~ THEN EXTERN ~OHHIQBAL~ 7
END

IF ~~ THEN BEGIN 13 // from:
  SAY #84141 /* ~I did not say it, Iqbal, but you cannot deny its truth.~ [OH84141] */
  IF ~~ THEN REPLY #84142 /* ~Is it true, Iqbal? Is al-Hafiz your better?~ */ GOTO 12
  IF ~~ THEN REPLY #84143 /* ~Oooh. Are you going to let him get away with that, Iqbal?~ */ EXTERN ~OHHIQBAL~ 10
  IF ~~ THEN REPLY #84144 /* ~He insults you, mighty Iqbal. Let me punish him for you.~ */ GOTO 11
END

IF ~~ THEN BEGIN 14 // from:
  SAY #84147 /* ~You call us children, Qais Ra'id? You, whose breath still stinks of your mother's milk!~ [OH84147] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 4
END

IF ~~ THEN BEGIN 15 // from: 0.0
  SAY #84149 /* ~Then you seek your own doom!~ [OH84149] */
  IF ~~ THEN DO ~AddJournalEntry(85178,INFO)
Enemy()
ActionOverride("OHHIQBAL",Enemy())
ActionOverride("OHHQAIS",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #84164 /* ~Iqbal asked you a question, bug. Answer it.~ [OH84164] */
  IF ~~ THEN REPLY #84167 /* ~I need to get the Shroud of the Unproved.~ */ EXTERN ~OHHQAIS~ 5
  IF ~~ THEN REPLY #84168 /* ~I'd really rather not.~ */ EXTERN ~OHHIQBAL~ 18
  IF ~~ THEN REPLY #84171 /* ~My answer is this: Stand aside or be destroyed.~ */ EXTERN ~OHHIQBAL~ 17
END

IF ~~ THEN BEGIN 17 // from: 2.0
  SAY #84188 /* ~Why have you come to this place?~ [OH84188] */
  IF ~~ THEN REPLY #84190 /* ~I've come for the Shroud of the Unproved.~ */ EXTERN ~OHHQAIS~ 5
  IF ~~ THEN REPLY #84204 /* ~I am here to support a friend.~ */ EXTERN ~HEXXATJ~ 534
  IF ~~ THEN REPLY #84205 /* ~That is no concern of yours.~ */ EXTERN ~OHHIQBAL~ 13
END

IF ~~ THEN BEGIN 18 // from: 23.0
  SAY #84246 /* ~How dare you? How DARE you?~ [OH84246] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 8
END

IF ~~ THEN BEGIN 19 // from:
  SAY #84251 /* ~I'll suffer your presence no longer. Die!~ [OH84251] */
  IF ~~ THEN DO ~AddJournalEntry(85178,INFO)
Enemy()
ActionOverride("OHHIQBAL",Enemy())
ActionOverride("OHHQAIS",Enemy())
~ EXIT
END

IF ~  Global("OHH_shairs_hafiz","OH7200",1)
~ THEN BEGIN 20 // from:
  SAY #84240 /* ~O glorious day! Finally, I am rid of those vacuous simpletons!~ [OH84240] */
  IF ~~ THEN REPLY #84241 /* ~A glorious victory, mighty al-Hafiz.~ */ GOTO 21
  IF ~~ THEN REPLY #84242 /* ~They really were a couple of pompous windbags, weren't they?~ */ GOTO 21
  IF ~~ THEN REPLY #84243 /* ~With a little help from your friends.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.1 20.2
  SAY #84244 /* ~What? You're still here?~ [OH84244] */
  IF ~~ THEN DO ~SetGlobal("OHH_shairs_hafiz","OH7200",2)
AddJournalEntry(85186,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 4.0 4.2 7.0
  SAY #84109 /* ~I am the greatest sha'ir in Hawal!~ [OH84109] */
  IF ~~ THEN EXTERN ~OHHIQBAL~ 28
END

IF ~~ THEN BEGIN 23 // from:
  SAY #84114 /* ~And you are the worms that squirm in the dirt beneath my feet, Ra'id! Nay, not even that—you are the food of the worms!~ [OH84114] */
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #84115 /* ~You should not argue so, O noble and mighty sha'irs. Obviously, you are all men of great power and ability. To squabble over who is greatest demeans you all.~ */ GOTO 18
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #84115 /* ~You should not argue so, O noble and mighty sha'irs. Obviously, you are all men of great power and ability. To squabble over who is greatest demeans you all.~ */ EXTERN ~OHHQAIS~ 6
  IF ~~ THEN REPLY #84116 /* ~If one of you would be so kind as to point me in the direction of the Shroud of the Unproved, I'd be happy to leave you to your debate.~ */ EXTERN ~OHHIQBAL~ 11
  IF ~~ THEN REPLY #84117 /* ~You've spent centuries guarding a buried library in the tomb of an unborn child. You're all wormfood now, or might as well be.~ */ EXTERN ~OHHIQBAL~ 5
END
