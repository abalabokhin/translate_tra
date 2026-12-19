// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOBGO5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOBGO5~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5096 /* ~I don't feel like exchanging childhood stories today, Yoshimo. ~ */
  IF ~~ THEN REPLY #5097 /* ~I apologize for bringing up painful memories. It is unfortunate that this Sarevok found the need to kill you. I wonder why he feared you.~ */ GOTO 2
  IF ~~ THEN REPLY #5098 /* ~He feared that I would try and take Bhaal's power for my own. He saw me as competition or at least a sacrifice to further his fiendish machinations. ~ */ GOTO 1
  IF ~~ THEN REPLY #5099 /* ~As do I, Yoshimo. The whole affair was a needless tragedy. Sarevok's evil intentions caused many to lose their lives.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.0
  SAY #5100 /* ~I tire of this conversation. Let us continue our travels, Yoshimo.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.2
  SAY #5101 /* ~I am very sorry to hear that. What was Gorion's relationship to your mother? Why did he take you in?~ */
  IF ~~ THEN REPLY #5102 /* ~I never had a real opportunity to ask him. He was murdered unexpectedly. I suppose they were friends.~ */ GOTO 1
  IF ~~ THEN REPLY #5103 /* ~I tire of this conversation. Let us continue our travels, Yoshimo.~ */ GOTO 3
  IF ~~ THEN REPLY #5104 /* ~Where are you going with these inquiries? ~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #5105 /* ~Was he right to fear your competition?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #5106 /* ~Yes, he was. If I could harness Bhaal's power, I would.~ */
  IF ~~ THEN REPLY #5107 /* ~No, he was not. I have no desire to become like a dead god of murder. I have my own life to live and my own path to choose. Those fell powers can die with Bhaal.~ */ GOTO 5
  IF ~~ THEN REPLY #5108 /* ~Was Sarevok correct in assuming that you were competition for him?~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #5109 /* ~Yes, he was. If I could harness Bhaal's power, I would.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #7013 /* ~Perform Bodhi's tasks to receive her aid

My final task has been given to me by Bodhi, and it is to kill the Shadowmaster Aran Linvail. His lair lies beneath the Shadow Thief headquarters in the Docks District, accessible only through a secret door that cannot be picked, just inside the entrance on the right.

The key for that door likely lies in the hands of my old contact Gaelan Bayle. I will need to retrieve the key from him first if I am going to be able to enter.

Once inside, I must track down Aran's inner sanctum... perhaps with the help of a captured employee of Bodhi's named Tizzak... and kill him there.~ */ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #6259 /* ~Greetings. I am Edwin Odesseiron. You simians may refer to me merely as "sir" if you prefer a less... syllable-intensive workout. ~ [EDWIN01] */
  IF ~~ THEN JOURNAL #7012 /* ~Perform Bodhi's tasks to receive her aid

I found Bodhi's man, Tizzak, who informed me the only way into Aran's inner sanctum is through two magical doors. The first is opened by pressing a button... which exists at the end of a trapped hallway to the north. The second is opened by a key... He did not know where it was, but suggested that a wizard named Haz might possess it.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #6260 /* ~Edwin! Don't you recognize me? It's <CHARNAME>.~ */
  IF ~~ THEN EXIT
END
