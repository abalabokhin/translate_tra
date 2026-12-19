// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PORTAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PORTAL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17945 /* ~I see. If you are loyal followers, then I have little choice but to fight. You shall not take me peaceably to my doom at the hands of my ancestor, of that I am certain.~ */
  IF ~~ THEN REPLY #17947 /* ~If you are not, however, perhaps you'll listen to more than just reason. I have a proposal for you, if you're willing to hear me out.~ */ GOTO 1
  IF ~~ THEN REPLY #17948 /* ~Speak on, then. I would know your offer, if you have one.~ */ GOTO 3
  IF ~~ THEN REPLY #17949 /* ~I'll not renege on any deal that I have made. Put up your sword, fool!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #17950 /* ~My proposal is that we return to the city and enter the sphere. That way, I will know if Lavok lives. If he does, we can exterminate his ghoulish existence once and for all.~ */
  IF ~~ THEN REPLY #17954 /* ~You are more than welcome to whatever lies within the sphere, such as magical treasure and anything else of Lavok's. None of it interests me in the slightest.~ */ GOTO 6
  IF ~~ THEN REPLY #17955 /* ~It seems unlikely that Lavok survived these five hundred years. How could he be alive?~ */ GOTO 3
  IF ~~ THEN REPLY #17956 /* ~This story of yours sounds like a fantasy. How do I know you are not lying?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #17961 /* ~I refuse. I prefer the goodwill of the Cowled Wizards and the reward for you.~ */
  IF ~~ THEN REPLY #17963 /* ~I see no merit in your proposal. I shall leave you to your own devices.~ */ GOTO 6
  IF ~~ THEN REPLY #17993 /* ~Lavok extended his life by stealing the bodies of blood relations. If he yet lives, you can imagine my concern. My blood, then, may also be the key to entering the sphere.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #17967 /* ~The wizards have not been entirely truthful. How do you propose we solve this?~ */
  IF ~~ THEN REPLY #17969 /* ~I care not. I have been hired to turn you in, and I shall do it regardless.~ */ GOTO 4
  IF ~~ THEN REPLY #17970 /* ~I cannot prove the truth of my words, my <LADYLORD>, but compare my motivations to those of the wizards. And there is more.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #17972 /* ~The wizards will not rest until they get inside the sphere. And one cannot hope to stand up to the them for long... at least not without steady hands at one's back.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #17975 /* ~Who are you that makes you so special? How do I know you are not lying to me?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.0 2.0 3.1
  SAY #17981 /* ~Wait! I've a proposal, if you are but willing to hear it!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.1
  SAY #17992 /* ~I am the last of the Corthala line. That may mean little to you, but it means plenty to Lavok. When Lavok left Athkatla in the sphere, he was already many centuries old.~ */
  IF ~~ THEN EXIT
END
