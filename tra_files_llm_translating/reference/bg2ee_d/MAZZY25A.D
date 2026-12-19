// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAZZY25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAZZY25A~

IF ~Global("MazzySummoned","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #65522 /* ~This... this is a strange place that you've brought me to, my friend. I have little doubt that it's for a good reason. Do you require my assistance, or is there some other purpose to your summoning?~ [MAZZ2501] */
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN REPLY #65523 /* ~I need your help, Mazzy.~ */ DO ~SetGlobal("MazzySummoned","GLOBAL",2)~ GOTO 3
  IF ~Alignment(Player1,MASK_EVIL)~ THEN REPLY #65524 /* ~I need your help, Mazzy.~ */ DO ~SetGlobal("MazzySummoned","GLOBAL",2)~ GOTO 4
  IF ~~ THEN REPLY #65525 /* ~I could use you in my party, minus your attitude, halfling.~ */ DO ~SetGlobal("MazzySummoned","GLOBAL",2)~ GOTO 2
  IF ~~ THEN REPLY #65527 /* ~It is good to see you again, Mazzy. Everything is well?~ */ DO ~SetGlobal("MazzySummoned","GLOBAL",2)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #65528 /* ~Everything is as well as can be expected, <CHARNAME>. I still miss my poor Patrick greatly... but I am sure you did not bring me here for a mere social call. What is it you wish?~ */
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN REPLY #65529 /* ~I need your help, Mazzy.~ */ GOTO 3
  IF ~Alignment(Player1,MASK_EVIL)~ THEN REPLY #65530 /* ~I need your help, Mazzy.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #65531 /* ~If that is the way you are going to speak to me, then I am hardly inclined to help you. Your evil nature has too much control over you. While that makes me pity you, I cannot excuse it. Apologize or I leave.~ */
  IF ~~ THEN REPLY #65533 /* ~I don't need your pity, and I won't apologize. Get in the party and shut up.~ */ GOTO 5
  IF ~~ THEN REPLY #65534 /* ~Fine, I apologize. Now will you help me?~ */ GOTO 4
  IF ~~ THEN REPLY #65536 /* ~And where are you going to go? You're stuck here until I say otherwise.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0
  SAY #65537 /* ~You have often proven yourself a decent person and a worthy companion despite your heritage. I am willing to aid you and travel together again if you are.~ */
  IF ~~ THEN REPLY #65538 /* ~Certainly. Let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65539 /* ~Wait here awhile, and I will deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1 2.1 5.2
  SAY #65540 /* ~I have my doubts as to how sincere you are, <CHARNAME>. Too often have I seen the signs of your evil heritage in your actions. But what kind of Truesword would I be if I did not attempt to sway you from evil? I will accompany you, if you wish.~ */
  IF ~~ THEN REPLY #65542 /* ~Excellent, let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65543 /* ~Wait here for a while, and I will deal with you later.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.2
  SAY #65544 /* ~Base, craven cur! I am no slave, and I will not be insulted or threatened! Either prove that you can control your evil blood or I will be forced to end your life!~ */
  IF ~~ THEN REPLY #65546 /* ~Bring it on, poseur!~ */ GOTO 7
  IF ~~ THEN REPLY #65547 /* ~I'm not apologizing. You can just sit there and think about your options.~ */ GOTO 7
  IF ~~ THEN REPLY #65548 /* ~Fine, I apologize, Mazzy. Now will you help me?~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 3.1 4.1
  SAY #65549 /* ~This seems like a most unpleasant place to pass the time. But I shall wait until I am needed.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([2308.1264])
Face(6)~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.1
  SAY #65551 /* ~I shall tolerate no more! On your guard, fiend!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~Global("MazzySummoned","GLOBAL",2)~ THEN BEGIN 8 // from:
  SAY #65554 /* ~Yes? Do you require my presence in the party, then?~ [MAZZ2516] */
  IF ~~ THEN REPLY #65556 /* ~Yes, let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65557 /* ~Actually, continue waiting for a while.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #65559 /* ~Truly? If I am not needed, I would almost prefer to return to Trademeet. Seeing as home is so far away, however, it seems I am left with little choice.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #67867 /* ~<CHARNAME>, you are a vile and foul monster. All who stand for virtue raise your blades with mine in defiance of this evil tyranny!~ */
  IF ~~ THEN DO ~ActionOverride("Keldorn",LeaveParty())
ActionOverride("Keldorn",Enemy())
ActionOverride("Mazzy",LeaveParty())
ActionOverride("Mazzy",Enemy())
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",Enemy())
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())
ActionOverride("Valygar",LeaveParty())
ActionOverride("Valygar",Enemy())~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #72460 /* ~This low villain deserves nothing but contempt... as do you, <CHARNAME>, if you listen to his words!~ */
  IF ~~ THEN REPLY #72461 /* ~Calm down, Mazzy. You're judging me for things I haven't even done yet.~ */ GOTO 12
  IF ~~ THEN REPLY #72462 /* ~I'm sick of you butting in, you self-righteous bleeding heart!~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #72463 /* ~Yes, I suppose you are right. Very well, <CHARNAME>... I shall reserved judgment in this matter for now.~ */
  IF ~~ THEN EXTERN ~SARKIS01~ 34
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #72464 /* ~Your cruel tongue is a fine fit for your vile character, <CHARNAME>. I will stay with you no more!~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()~ EXTERN ~SARKIS01~ 34
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()~ EXTERN ~KELDO25J~ 17
END
