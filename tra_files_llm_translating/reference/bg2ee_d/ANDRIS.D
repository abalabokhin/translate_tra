// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ANDRIS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ANDRIS~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23687 /* ~You should sit down and join us for a spell. Everybody's welcome.~ */
  IF ~~ THEN REPLY #23688 /* ~Lehtinan is a wonderful, wonderful man.~ */ GOTO 1
  IF ~~ THEN REPLY #23689 /* ~We have black lotus here, delivered from the farthest ports to our own luxurious laps...~ */ GOTO 3
  IF ~~ THEN REPLY #23690 /* ~How do you feel, darling...?~ */ GOTO 4
  IF ~~ THEN REPLY #23711 /* ~I saw the most beautiful young woman in here once. Sadly, she left on some sort of adventure. *sigh* I wonder if I'll see her again.~ */ GOTO 2
  IF ~~ THEN REPLY #23719 /* ~Virah~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.4
  SAY #23718 /* ~Jenthan~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.3 1.0 3.0
  SAY #23721 /* ~I've won several matches with those dogs of Surly's! What a delightfully vicious little game!~ */
  IF ~~ THEN REPLY #23726 /* ~Docks~ */ GOTO 6
  IF ~~ THEN REPLY #23727 /* ~I am the keeper of the creatures that fight in the pit. My wild ones do well... our record is excellent, especially my lovely Tabitha here. Isn't that right, my precious?~ */ GOTO 7
  IF ~~ THEN REPLY #23728 /* ~The Thumb~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #23724 /* ~Patron~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #23712 /* ~Kerstia~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #23725 /* ~Patron~ */
  IF ~~ THEN REPLY #23732 /* ~Gladiator~ */ GOTO 10
  IF ~~ THEN REPLY #23733 /* ~Gladiator~ */ GOTO 9
  IF ~~ THEN REPLY #23734 /* ~Suna Seni~ */ GOTO 6
  IF ~~ THEN REPLY #23735 /* ~Suna Seni~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 2.0 5.2
  SAY #23729 /* ~The Thumb~ */
  IF ~~ THEN REPLY #23738 /* ~Sanasha~ */ GOTO 12
  IF ~~ THEN REPLY #23749 /* ~Sanasha~ */ GOTO 11
  IF ~~ THEN REPLY #23750 /* ~I demand to speak to one of the Harpers. You people used me!~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 2.1
  SAY #23730 /* ~Gracie~ */
  IF ~~ THEN REPLY #23754 /* ~Sleeping Woman~ */ GOTO 12
  IF ~~ THEN REPLY #23755 /* ~Sleeping Woman~ */ GOTO 11
  IF ~~ THEN REPLY #23756 /* ~Tabitha~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 2.2 5.3
  SAY #23731 /* ~Gracie~ */
  IF ~~ THEN REPLY #23757 /* ~Tabitha~ */ GOTO 12
  IF ~~ THEN REPLY #23758 /* ~Have you changed your minds? Do you wish to strive for good and noble ends?~ [ANOMEN98] */ GOTO 11
  IF ~~ THEN REPLY #23759 /* ~If you have, then I am ready to add my martial skill to your repertoire. What say you?~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #23736 /* ~Pace~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.0 6.2 7.2 8.2
  SAY #23737 /* ~Pace~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.1 7.1 8.1
  SAY #23751 /* ~To maintain the balance, we will do much. But it is no concern of yours. Be thankful we found no reason to include your death with the wizard's.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 6.0 7.0 8.0
  SAY #23753 /* ~I warn you, however... if you dare to tell so much as one other person about this place... we will know about it. And you will suffer the consequences. Now go.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
