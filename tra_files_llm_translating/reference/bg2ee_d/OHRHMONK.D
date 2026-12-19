// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHMONK.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHMONK~

IF ~~ THEN BEGIN 0 // from:
  SAY #77862 /* ~Welcome, welcome, friends.~ */
  IF ~~ THEN REPLY #77863 /* ~Thank you. ~ */ GOTO 1
  IF ~~ THEN REPLY #77864 /* ~Thanks, it's great to be here. Where's Collus Darathon?~ */ GOTO 6
  IF ~~ THEN REPLY #77865 /* ~We're no friends of yours, heretic.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #77866 /* ~What brings you here tonight?~ */
  IF ~~ THEN REPLY #77867 /* ~We would know more of this new Two-Faced Goddess.~ */ GOTO 2
  IF ~~ THEN REPLY #77868 /* ~An invitation.~ */ GOTO 7
  IF ~~ THEN REPLY #77869 /* ~Selûne's vengeance.~ */ GOTO 5
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77870 /* ~My own foolishness. We'll see if I feel more enlightened after the meeting's conclusion.~ */ EXTERN ~VICONIJ~ 210
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77870 /* ~My own foolishness. We'll see if I feel more enlightened after the meeting's conclusion.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #77871 /* ~Two-FOLD Goddess. What would you like to know?~ */
  IF ~~ THEN REPLY #77872 /* ~Everything. How this Collus Darathon came to embrace the heresy that Shar and Selûne are part of the same being, for a start.~ */ GOTO 8
  IF ~~ THEN REPLY #77873 /* ~I'd like to know the truth, but I'm resigned to having to believe.~ */ GOTO 3
  IF ~~ THEN REPLY #77874 /* ~I'd like to know how easy a heretic dies.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.1 7.1 8.0
  SAY #77875 /* ~The Twofold Goddess's existence is not something that must be taken on faith. We have the evidence of the Sun Soul and Dark Moon blasphemers' treachery.~ */
  IF ~~ THEN GOTO 4
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 211
END

IF ~~ THEN BEGIN 4 // from: 3.0 7.0 9.0
  SAY #77876 /* ~All will be revealed to you tonight—if you're willing to open your eyes.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.2 2.2 7.2 8.2 8.3 9.2
  SAY #77877 /* ~The untrue are among us! Guards! Guards!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #77878 /* ~Revealing the truth of the Twofold Goddess has made Master Darathon many enemies. He is far from the city, in a safe place.~ */
  IF ~~ THEN REPLY #77879 /* ~A shame. I'd hoped to meet him.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.1
  SAY #77880 /* ~And you came. That's wonderful. The truth will be spread by open-minded individuals like yourself.~ */
  IF ~~ THEN REPLY #77881 /* ~We'll see. I have many questions about this Two-Faced Goddess.~ */ GOTO 4
  IF ~~ THEN REPLY #77882 /* ~I'll be happy to spread the truth, once I'm satisfied I know what it is.~ */ GOTO 3
  IF ~~ THEN REPLY #77883 /* ~I wouldn't count on that, heretic.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 2.0
  SAY #77884 /* ~Collus Darathon is no heretic!~ */
  IF ~~ THEN REPLY #77885 /* ~If you insist.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #77886 /* ~No heretic, perhaps, but a coward all the same.~ */ GOTO 9
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #77886 /* ~No heretic, perhaps, but a coward all the same.~ */ GOTO 5
  IF ~~ THEN REPLY #77887 /* ~Heretic, no heretic, it matters not. His fate is sealed—as is yours.~ */ GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #77888 /* ~He's no coward, but he's also no fool. Shar's assassins would cut him down the instant he revealed himself.~ */
  IF ~~ THEN REPLY #77889 /* ~He is wise to remain in hiding. What can you tell me of him?~ */ GOTO 4
  IF ~~ THEN REPLY #77890 /* ~I'll take your word for it. I'll have to, seeing as Darathon's not here to give me his.~ */ EXIT
  IF ~~ THEN REPLY #77891 /* ~And rightly so.~ */ GOTO 5
END
