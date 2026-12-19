// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RNGWLF01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RNGWLF01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #33505 /* ~Man-things! Curse you, and curse the world! Can a wolf not enjoy her last meal in peace?~ */
  IF ~~ THEN REPLY #33506 /* ~We've come to put an end to the evil of you and your wolves! You've preyed on your last innocent!~ */ GOTO 1
  IF ~~ THEN REPLY #33508 /* ~You disgusting fiend. Make your peace with the world, for soon you shall die!~ */ GOTO 9
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #33510 /* ~My wolves? Hah! No longer, fool. The pack has fallen under the fell magics of the Shade Lord. Your hunting has gone awry.~ */
  IF ~~ THEN REPLY #33513 /* ~You suggest that this "Shade Lord" is responsible, yet here you gnaw on the carcass of a human? Why would I believe such idiocy?~ */ GOTO 2
  IF ~~ THEN REPLY #33515 /* ~Maybe so. But the villagers have spoken of a werewolf that leads her pack to murder innocent families. You must not live.~ */ GOTO 7
  IF ~~ THEN REPLY #33516 /* ~Explain yourself. Who is this Shade Lord, and what has he done to your pack?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 9.0
  SAY #33517 /* ~I don't care what you believe. I speak the truth.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.2 2.0 9.1
  SAY #33518 /* ~This place was not always like this... floating in a false and unholy darkness. It began only a short time ago. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 17.0
  SAY #33519 /* ~I've hidden these last few weeks from the shades that once were wolves and from the darkness that creeps out from the temple that once imprisoned the Shade Lord.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #33521 /* ~I will hide no more. This man I killed only to gather strength to face the Shade Lord. He wants only to kill and those he kills, be they man-thing or wolf, arise as shades in his army.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #33523 /* ~Will you allow me this revenge, or do I have to fight you as well?~ */
  IF ~~ THEN REPLY #33524 /* ~No, we will not. Your evil days will end right here and now.~ */ GOTO 7
  IF ~~ THEN REPLY #33525 /* ~If you wish to attempt to kill the Shade Lord, I will not stop you.~ */ GOTO 18
  IF ~~ THEN REPLY #41250 /* ~The Shade Lord seems to be the true source of this evil. We will help you kill him.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 1.1 6.0
  SAY #33530 /* ~So be it. I expected no understanding from cattle like you.~ */
  IF ~~ THEN DO ~Enemy()~ UNSOLVED_JOURNAL #7240 /* ~Investigate the deaths in the Umar Hills

I have encountered a werewolf by the name of Anath, who spun a tale of a "Shade Lord" that has arisen from a ruined temple to the east that once belonged to the antiquated sun god Amaunator, but is now an unholy place of darkness. This Shade Lord killed her pack, turning them into shade wolves, and she claimed to desire nothing more than revenge against him. Perhaps some of her tale was true, but she was an evil creature nonetheless, and I dispatched her.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #33532 /* ~Meet me in the temple to the east of this den. Be wary of the shadows that lurk there. Make sure you are prepared before you enter it.~ */
  IF ~~ THEN DO ~SetGlobal("AnathTemple","GLOBAL",1)
ReallyForceSpell(Myself,ANATH_WEREWOLF2)
~ UNSOLVED_JOURNAL #7169 /* ~Investigate the deaths in the Umar Hills

I have encountered Anath, a werewolf. It spun a tale of a "Shade Lord" arisen from a ruined temple to the east that belonged to the antiquated sun god Amaunator, but is now an unholy place of darkness. This Shade Lord killed her pack, turning them into shade wolves, and she desires nothing more than revenge against him. I allowed her to go on to claim revenge, and she bade me to meet her at the temple... but warned me to beware of the shadows and be prepared.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.1 12.1
  SAY #33533 /* ~Empty threats. I go willingly to my doom. I wish only to avenge my fate and that of my pack by destroying the Shade Lord.~ */
  IF ~~ THEN REPLY #33535 /* ~Lies will not spare your life. I know you and your wolves are behind the horror that stalks these hills.~ */ GOTO 2
  IF ~~ THEN REPLY #33536 /* ~Explain yourself. Who is this Shade Lord? What has he done with your pack?~ */ GOTO 3
END

IF ~~ THEN BEGIN 10 // from: 3.0
  SAY #41142 /* ~The ruins to the east of the den have long been a place of foreboding to my pack and me. We had no desire to tread the ground of the fallen temple.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #41144 /* ~The temple was once dedicated to Amaunator, a god of the sun, and a great prophetess is buried within. It was holy ground once, though now it is fouled. ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #41146 /* ~It is obvious that Amaunator's power has waned, for if this were still his consecrated ground, my doom would never have arisen from the bowels of the temple.~ */
  IF ~~ THEN REPLY #41148 /* ~Go on.~ */ GOTO 13
  IF ~~ THEN REPLY #41149 /* ~Your tale rings false. I am the only doom that you need worry yourself with.~ */ GOTO 9
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #41150 /* ~Some weeks ago, muted rumblings were heard beneath the temple. We paid little heed to them until the skies darkened and the shadows deepened. ~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #41154 /* ~It was high noon when it happened, and the pack gathered so that I might calm them. I thought it to be an eclipse. It was not.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #41174 /* ~The Shade Lord came among us then. He dominated my wolves, my children, with a glance. I changed form and leapt at his darkness, but he merely laughed.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #41177 /* ~"Anath," he said, "Bend to my will. You shall be the means of my revenge." He walked amongst the terrified wolves and killed them all with a touch.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #41182 /* ~Once they were all dead, his darkness reached out to the corpses of my children and animated them as shade wolves. Numb with terror and sorrow, I ran.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 18 // from: 6.1
  SAY #41253 /* ~I go to face him now. If you value the pitiful man-things of Imnesvale, you will follow me to the temple and kill him if I fail. Good hunting!~ */
  IF ~~ THEN DO ~Polymorph(WEREWOLF)
SetGlobal("AnathTemple","GLOBAL",1)
MoveToPointNoInterrupt([456.677])
EscapeArea()~ EXIT
END
