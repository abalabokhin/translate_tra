// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHDRAGO.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHDRAGO~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #81129 /* ~What is this I see before me? Are you real, <PRO_MANWOMAN>, or does my mind play tricks upon me?~ */
  IF ~~ THEN REPLY #81132 /* ~I am <CHARNAME>. I assure you I am real.~ */ GOTO 2
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #81134 /* ~You have to ask? Look at me! Do I look real to you?~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #81134 /* ~You have to ask? Look at me! Do I look real to you?~ */ GOTO 5
  IF ~~ THEN REPLY #81136 /* ~You'll find out how real I am in short order, monster.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #81139 /* ~You call Dragomir a monster?~ */
  IF ~~ THEN REPLY #81143 /* ~Surely not. You are merely misunderstood.~ */ GOTO 3
  IF ~~ THEN REPLY #81145 /* ~Well, it is your tomb, which means you're supposed to be dead, but you're not just walking but bellowing madly, so yeah, I don't think "monster" is out of order.~ */ GOTO 4
  IF ~~ THEN REPLY #81146 /* ~I call you what you are.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #81148 /* ~Why have you come to my tomb, <CHARNAME>?~ */
  IF ~  !IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81150 /* ~I'm here helping a friend.~ */ GOTO 18
  IF ~  IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81150 /* ~I'm here helping a friend.~ */ GOTO 17
  IF ~~ THEN REPLY #100255 /* ~I try to have at least three phenomenally bad ideas a day. I'm counting this place as two.~ */ GOTO 4
  IF ~~ THEN REPLY #81162 /* ~The Sleeper Must Awake.~ */ GOTO 23
  IF ~~ THEN REPLY #100256 /* ~I was told there was great treasure here. Tell me where it is and I'll spare you whatever passes for your life.~ */ GOTO 25
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #81158 /* ~Who are you? Why are you here?~ */
  IF ~  !IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81159 /* ~My name is <CHARNAME>. I'm here to try and help a friend.~ */ GOTO 18
  IF ~  IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81159 /* ~My name is <CHARNAME>. I'm here to try and help a friend.~ */ GOTO 17
  IF ~~ THEN REPLY #81161 /* ~I am <CHARNAME>. I try to have at least three phenomenally bad ideas a day. I'm counting this place as two.~ */ GOTO 4
  IF ~~ THEN REPLY #81166 /* ~I am called <CHARNAME>. I was told there was great treasure here. Tell me where it is and I'll spare you whatever passes for your life.~ */ GOTO 25
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1 1.2 2.2 3.2 5.5 7.0 20.2
  SAY #81168 /* ~Insolent <PRO_RACE>! Join me in death!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #81171 /* ~You look real enough...~ */
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #81173 /* ~I would though, wouldn't I?~ */ GOTO 7
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #81173 /* ~I would though, wouldn't I?~ */ GOTO 6
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #81174 /* ~Exactly my point. It's a poor mind indeed that plays tricks on its owner by presenting hallucinations that don't appear to be real.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #81174 /* ~Exactly my point. It's a poor mind indeed that plays tricks on its owner by presenting hallucinations that don't appear to be real.~ */ GOTO 6
  IF ~~ THEN REPLY #81176 /* ~Looks can be deceiving. Especially deceptive looks.~ */ GOTO 6
  IF ~~ THEN REPLY #81178 /* ~Real enough to end you.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.3 5.4
  SAY #81179 /* ~True... So you say you are of my own creation?~ */
  IF ~~ THEN REPLY #81181 /* ~What do you think?~ */ GOTO 10
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #81183 /* ~I'm not saying that. But it makes sense, doesn't it?~ */ GOTO 16
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #81183 /* ~I'm not saying that. But it makes sense, doesn't it?~ */ GOTO 9
  IF ~~ THEN REPLY #81185 /* ~No one created me. I am my own <PRO_MASTERMISTRESS>.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.2
  SAY #81186 /* ~You don't fool me!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 6.3
  SAY #81188 /* ~In life, perhaps. But in death you will serve Dragomir!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #81190 /* ~Aye... ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 6.0 9.0
  SAY #81192 /* ~In the years I've spent trapped in this accursed chamber, I've seen all manner of things, most the invention of my own distracted mind.~ */
  IF ~~ THEN REPLY #81193 /* ~How long have you been stuck here?~ */ GOTO 12
  IF ~  !IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81195 /* ~Looks like your mind is at it again.~ */ GOTO 11
  IF ~  IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81195 /* ~Looks like your mind is at it again.~ */ GOTO 16
  IF ~  !IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81197 /* ~And a most inventive mind it is.~ */ GOTO 11
  IF ~  IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81197 /* ~And a most inventive mind it is.~ */ GOTO 16
END

IF ~~ THEN BEGIN 11 // from: 10.1 10.3
  SAY #81199 /* ~I'll waste no more time with you, phantom.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_dragowarn","OH7000",1)
RealSetGlobalTimer("OHH_dragotimer","OH7000",120)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #81202 /* ~Since before you were born, wretched <PRO_RACE>.~ */
  IF ~~ THEN REPLY #81204 /* ~It can't have been easy for you.~ */ GOTO 15
  IF ~~ THEN REPLY #81205 /* ~See, here we were having a pleasant conversation and then you have to go and be rude. Why is that?~ */ GOTO 13
  IF ~~ THEN REPLY #81206 /* ~Perhaps I can free you... if you make the right offer.~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #81207 /* ~My body is trapped within this damned hole, but my rage cannot be contained! Feel my fury, <PRO_RACE>!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.2
  SAY #81208 /* ~The only thing I'll offer you is death!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.0
  SAY #81210 /* ~It hasn't been. I— Wait... What trickery is this? You think to manipulate me by feigning sympathy? This place will echo with your screams for years to come!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 6.1 10.2 10.4 26.2
  SAY #81213 /* ~I almost believe you, <PRO_RACE>. But I sense Hexxat among you, and there's no mistaking her foul presence. Join me in death!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 2.1 3.1
  SAY #81215 /* ~Hexxat! How many more fools will you sacrifice before you realize you will never escape this place?~ */
  IF ~~ THEN EXTERN ~OHHFAK~ 35
END

IF ~~ THEN BEGIN 18 // from: 2.0 3.0
  SAY #81220 /* ~Who is this friend?~ */
  IF ~~ THEN REPLY #81222 /* ~Her name is Hexxat.~ */ GOTO 19
  IF ~~ THEN REPLY #81224 /* ~His name is Horatio Randomkettle. Do you know him?~ */ GOTO 20
  IF ~~ THEN REPLY #81227 /* ~You know Bhaal?~ */ GOTO 26
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #81230 /* ~Take some comfort in the knowledge that you aren't the first she's led to their death!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #81232 /* ~I do not.~ */
  IF ~~ THEN REPLY #81233 /* ~He sent me here to find the Gauntlet of Eternal Righteousness. Do you know where I can find that?~ */ GOTO 22
  IF ~~ THEN REPLY #81234 /* ~That damned Randomkettle! All right, here's the thing—Horatio's got a wicked sense of humor, and I'm pretty sure sending me down here is his idea of a joke. So if you'll excuse me, I'll be leaving, but I'll be having words with the man, I promise you that.~ */ GOTO 21
  IF ~~ THEN REPLY #81237 /* ~That makes sense. I did just make him up to distract you a moment.~ */ GOTO 4
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #81238 /* ~None who enter this place leave it alive. Die!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.0
  SAY #81241 /* ~There is no such item here, <PRO_RACE>. You have been deceived, sent to your death by your friend Randomkettle. Die!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 2.3
  SAY #81242 /* ~You have come for Hexxat. Curse that woman! How does she continually draw you people in?~ */
  IF ~~ THEN REPLY #81243 /* ~Draw us in?~ */ GOTO 24
  IF ~  !InParty("OHHFAK")
~ THEN REPLY #81244 /* ~Come for Hexxat? I already had her. I mean—she was with me. We were together—oh, never mind.~ */ GOTO 24
  IF ~  InParty("OHHFAK")
~ THEN REPLY #102558 /* ~Come for Hexxat? She's with me already.~ */ GOTO 24
  IF ~~ THEN REPLY #81245 /* ~You say Hexxat is the Sleeper?~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1 23.2 23.3 26.1
  SAY #81246 /* ~It matters not—like all the others, the only thing here for you is your doom!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 2.4 3.3
  SAY #81247 /* ~The only thing here for you is death.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 18.2
  SAY #81248 /* ~I know the Lord of Murder. Or rather... I knew him. From what little I have learned from the outside world, I do know that the gods have once again shifted.~ */
  IF ~  !IfValidForPartyDialogue("ohhfak")
CheckStatLT(Player1,17,CHR)
~ THEN REPLY #81249 /* ~I am his <PRO_SONDAUGHTER>.~ */ GOTO 29
  IF ~  !IfValidForPartyDialogue("ohhfak")
CheckStatGT(Player1,16,CHR)
~ THEN REPLY #81249 /* ~I am his <PRO_SONDAUGHTER>.~ */ GOTO 24
  IF ~  IfValidForPartyDialogue("ohhfak")
~ THEN REPLY #81249 /* ~I am his <PRO_SONDAUGHTER>.~ */ GOTO 16
END

IF ~~ THEN BEGIN 27 // from:
  SAY #81252 /* ~Do what you're here to do quickly, Bhaalspawn. I've little patience for visitors.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_dragowarn","OH7000",1)
RealSetGlobalTimer("OHH_dragotimer","OH7000",120)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #81253 /* ~ENOUGH! I'll suffer your presence no longer!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 26.0
  SAY #81254 /* ~Nobody defiles Dragomir's Tomb. Bhaalspawn or no, I'll tear you apart!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  Global("OHH_dragowarn","OH7000",2)
~ THEN BEGIN 30 // from:
  SAY #81253 /* ~ENOUGH! I'll suffer your presence no longer!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
