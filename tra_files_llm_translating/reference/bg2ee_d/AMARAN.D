// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMARAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMARAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 5 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #10722 /* ~And thank you for stopping by. It is always good to see old friends. Now, if you'll forgive me, I have some other tasks that must be attended to. Come again when you have the time.~ */
  IF ~~ THEN REPLY #10725 /* ~You talkin' ta ME?!~ [SSWORD34] */ GOTO 2
  IF ~~ THEN REPLY #10726 /* ~Observer~ */ GOTO 3
  IF ~~ THEN REPLY #10727 /* ~You have come at last! I have been in such a state of agitation and— Please, I need the help of a good friend such as yourself, someone who will not judge me for my weaknesses in this.~ [KELDORA1] */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #10728 /* ~Then I shall retrieve it from him and return.~ */
  IF ~~ THEN REPLY #10740 /* ~I chose you for your strength, Keldorn, and now you claim weakness. If you are in trouble, take it to your Order. I want nothing to do with it.~ */ GOTO 2
  IF ~~ THEN REPLY #10743 /* ~Your magic requires that I be activated with the stone, master. It is on the table in the room where you have kept Rielev. ~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #10735 /* ~What? What is wrong? How can I help you?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #10741 /* ~Ahh, of course. How could I forget?~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #11864 /* ~The final battle with Bodhi

Bodhi has turned Jaheira into a vampire! Or... or very nearly. The process may not have been completed in the short time Bodhi has had her. Hopefully, something can be done or I will have lost her. Perhaps the elven war sage might know some way of restoration... or Elhan...~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~InParty("Jaheira")
~ THEN BEGIN 4 // from:
  SAY #10745 /* ~I know where I keep such things, fool! I will get it when I wish!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~InParty("Faldorn")
~ THEN BEGIN 5 // from:
  SAY #10754 /* ~Master? Is it you? You have given me no eyes, and I cannot see you... I sense that you have my activation stone. Do you wish for me to open the doors and perform my duties?~ */
  IF ~~ THEN EXIT
END
