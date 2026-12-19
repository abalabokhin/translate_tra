// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VELVET.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VELVET~

IF ~false()~ THEN BEGIN 0 // from:
  SAY #14859 /* ~The Cowled Wizards? Are they the ones who took Imoen and the wizard? Where did they go?~ */
  IF ~~ THEN REPLY #14861 /* ~Did you see everything that happened here?~ */ DO ~~ GOTO 1
  IF ~~ THEN REPLY #14860 /* ~Could you tell me where I am?~ */ DO ~~ GOTO 1
  IF ~~ THEN REPLY #14862 /* ~Excuse me, I must be going.~ */ DO ~~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #14863 /* ~Very well. A good business to you, my <LADYLORD>.~ */
  IF ~~ THEN REPLY #14864 /* ~Athkatla? The capital of Amn? Ummm... you wouldn't know who the wizard was that was taken away, would you?~ */ DO ~~ GOTO 10
  IF ~~ THEN REPLY #14865 /* ~Athkatla? Hm. Do you know who those men were that took the wizard and my friend? Where might they have gone?~ */ DO ~~ GOTO 10
  IF ~~ THEN REPLY #14866 /* ~I see. Did you happen to witness everything that happened here?~ */ DO ~~ GOTO 10
  IF ~~ THEN REPLY #14867 /* ~I must be going. Excuse me.~ */ DO ~~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.3
  SAY #14868 /* ~Well, I have no doubt in my mind that that wizard is a criminal to begin with. Do you know who he is?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 3 // from:
  SAY #14869 /* ~And where might "here" be? Can you tell me where I am?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #14870 /* ~Did you happen to see everything that happened?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 5 // from:
  SAY #14871 /* ~Excuse me, I must be going.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 6 // from:
  SAY #14872 /* ~The promenade?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 7 // from:
  SAY #14873 /* ~The men in black who attacked the wizard, do you know who they were?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 8 // from:
  SAY #14874 /* ~You wouldn't happen to know who that wizard is, would you?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 9 // from:
  SAY #14875 /* ~He was arrested, yes, and so was a friend of mine. Do you know who arrested them and where they went?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.0 1.1 1.2
  SAY #14888 /* ~We are here to do no harm. That wizard who was taken away... do you know who he is?~ */
  IF ~~ THEN JOURNAL #15710 /* ~The final battle with Bodhi

I have finally encountered Bodhi within her lair! I must be careful to use every advantage I have at my disposal, including the holy water that Elhan gave me. I doubt it will do much to her personally... but perhaps there is some way to pollute the power she draws from this place, use the holy water to dim the blood she draws...

And if I survive, I will have many questions for Elhan. He knows more than he has said about Irenicus and Bodhi.~ */ EXIT
END

IF ~false()~ THEN BEGIN 11 // from:
  SAY #15208 /* ~Oy, my apologeesh, me <PRO_LADYLORD>. I'm told itsh been a hard day, and I shpose I'm glad I can't 'member a none o' it.~ */
  IF ~~ THEN DO ~~ EXIT
END
