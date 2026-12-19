// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KEEPER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KEEPER~

IF ~~ THEN BEGIN 0 // from:
  SAY #253 /* ~So be it! I'll not bother arguing with a skull as thick as yours!~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #254 /* ~1,000 then, 1,000 gold! Please, just fetch the gem.~ */
  IF ~~ THEN REPLY #260 /* ~All right, you lied to me, but you had your reasons. What can I do to help?~ */ GOTO 2
  IF ~Global("Chapter","GLOBAL",6)
~ THEN REPLY #262 /* ~A young conduit.~ */ DO ~TakePartyItem("BOOK68")
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #255 /* ~Whenever you are ready, Miss Raelis.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #256 /* ~ 'Tis true, I lied to you and not once as you might think, but twice... The stone was not even mine, but Mekrath's, and I was sent to steal it. I'm just an actor on the run, nothing more. A single play has left me a wretched man, my ravens. A single, wrongheaded satire I didn't even write...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #257 /* ~What play, Haer'Dalis, and how?~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutScene("Ch6cut01")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #258 /* ~Okay, okay, I need to know what's going on here. Who are you, where are you from, and what's going on here? Start at the beginning.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #259 /* ~I wash my hands of this... Miss Raelis, I'm leaving.~ */
  IF ~~ THEN REPLY #7064 /* ~If you do not wish to be the proud owner of a very small rug, you will get that animal away from me. ~ */ EXIT
  IF ~~ THEN REPLY #7065 /* ~I see more and more of Edwin in your tone, though still you are better company than he. Boo will forgive you for now.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #265 /* ~My saviors and my jailors both, it seems. Miss Raelis, may I present <CHARNAME>? And <CHARNAME>, Miss Raelis.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #7066 /* ~(I will kill ALL of them. Slowly. With... with HOT... pokey things and... and coals and... and prods. Yessssss, prods. Many, many prods.)~ */
  IF ~~ THEN EXIT
END
