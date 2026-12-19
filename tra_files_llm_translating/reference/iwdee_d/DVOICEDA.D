// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DVOICEDA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DVOICEDA~

IF ~  Global("CDVoiceSpoken","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #11440 /* ~Halt. I cannot allow you to proceed.~ */
  IF ~~ THEN REPLY #11441 /* ~Says who?~ */ GOTO 2
  IF ~~ THEN REPLY #11442 /* ~You're just another obstacle I'm going to hack out of my way, bucket-head.~ */ GOTO 3
  IF ~~ THEN REPLY #11443 /* ~Why not?~ */ GOTO 2
END

IF ~  !Global("CDVoiceSpoken","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #11444 /* ~So long as I cannot rest, you shall not rest.~ */
  IF ~~ THEN REPLY #11445 /* ~Again?~ */ DO ~Enemy()
~ EXIT
  IF ~  Global("Voice_Quest","GLOBAL",1)
Global("Harken_Quest","GLOBAL",1)
~ THEN REPLY #11446 /* ~Wait! Before you strike, you should know that I have discovered what caused the rift between the dwarves and elves so long ago.~ */ DO ~SetGlobal("Voice_Quest","GLOBAL",2)
~ GOTO 14
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.2
  SAY #11447 /* ~I am the voice of Durdel Anatha. I speak on behalf of my superior, Revered Brother Poquelin. These lands are sacred to the church of Ilmater. As a paladin of Torm, it is my duty to obey his commands.~ */
  IF ~~ THEN REPLY #11448 /* ~I hate to tell you this, friend, but you're a big suit of armor. I don't think that Torm allows big suits of armor to be paladins.~ */ GOTO 4
  IF ~  Global("Know_Poquelin","GLOBAL",1)
~ THEN REPLY #11449 /* ~Poquelin? One of the priests in Kuldahar told me about him. What's he doing up here?~ */ GOTO 9
  IF ~~ THEN REPLY #11450 /* ~So, you're just going to blindly obey him?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #11451 /* ~No, I am not. My duty binds me to this place.~ */
  IF ~~ THEN REPLY #11452 /* ~What are you talking about?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.2 3.0 9.0
  SAY #11453 /* ~Once, I was like you. A paladin of Torm, it was my duty to seek out traitors, vow-breakers, and the unfaithful across the realms. When I heard of the conflict between the elves of the Hand of the Seldarine and the dwarves of Dorn's Deep, I came to investigate.~ */
  IF ~~ THEN DO ~SetGlobal("CDVoiceSpoken","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #11454 /* ~I tried to get to the root of the problem, to discover the treacherous party responsible for the pestilence of mistrust and open aggression. I swore to Torm that I would not allow the dwarves and elves to wage war against each other. This was my folly, my downfall.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #11455 /* ~In my pride, I believed I could divert the massive rivers of suspicion and hatred that flowed between the races. I was wrong. They would not hear my words. Desperate to see that my vow was not broken, I threw myself between the charging dwarven warriors and the stalwart elven archers.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #11456 /* ~So many arrows pierced my body, so many dwarven feet broke my bones. I did not feel them. But my soul... my soul felt the weight of Duty's Bond. I could not ascend to judgment. Weighted down by my guilt, I remained here, among the dead.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #34245 /* ~We entered an area of Dorn's Deep called Durdel Anatha. Standing in the doorway was an animated suit of armor that called itself "The Voice of Durdel Anatha." It claimed that in life, it was a paladin of Torm. It tried to find out what was causing conflict between the elves of the Hand of the Seldarine and the dwarves of Dorn's Deep. It failed in its duty and wandered as a restless spirit for hundreds of years. Recently, some priests of Ilmater bound his spirit into a suit of armor and now command him from afar.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #11457 /* ~Now my guilt is spread upon the table before me. Hungry, it consumes me in an eternal Holy Vigil. It will never be satiated. Despite this, I must obey. I must eternally serve the churches of the triad: Tyr, Torm and Ilmater. It is my duty. I will wait here until time itself shatters my shackles against the Spine of the World.~ */
  IF ~~ THEN REPLY #11458 /* ~Isn't there *anything* that can be done for you?~ */ GOTO 10
  IF ~~ THEN REPLY #11460 /* ~If you insist on suffering, I will oblige you. Get out of my way or I'll smash your armor into a little steel ball.~ */ GOTO 11
  IF ~~ THEN REPLY #11461 /* ~Awww... so sad. You're making me cry. Save your bardic dirges for someone who cares.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 2.1
  SAY #11462 /* ~It is not my place to question the activities or motives of an esteemed member of the holy church of suffering. Revered Brother Poquelin and Brother Harken command me in death as other holy men of the Trinity did in life. It is my eternal penance.~ */
  IF ~~ THEN REPLY #11463 /* ~What do you mean?~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from: 8.0
  SAY #11464 /* ~No. No longer. My armor is made from the shackles of slaves and my voice comes from the tongues of those slaves. They speak the words that I cannot.~ */
  IF ~~ THEN REPLY #11465 /* ~Cutting out tongues and enslaving people doesn't sound like something a good church would do. Shouldn't that free you from obligation?~ */ DO ~Enemy()
~ GOTO 13
  IF ~~ THEN REPLY #11466 /* ~Well, too bad. I'm through talking to you. Farewell.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.1
  SAY #11467 /* ~It will do you no good. My armor is made from the shackles of slaves and my voice comes from the tongues of those slaves. Even if you beat me down, I will rise again.~ */
  IF ~~ THEN REPLY #11468 /* ~Cutting out tongues and enslaving people doesn't sound like something a good church would do. Shouldn't that free you from obligation?~ */ DO ~Enemy()
~ GOTO 13
  IF ~~ THEN REPLY #11469 /* ~Well, too bad. I'm through talking to you. Farewell.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.2
  SAY #11470 /* ~Care or not, you cannot pass me. My armor is made from the shackles of slaves and my voice comes from the tongues of those slaves. Even if you beat me down, I will rise again.~ */
  IF ~~ THEN REPLY #11471 /* ~Cutting out tongues and enslaving people doesn't sound like something a good church would do. Shouldn't that free you from obligation?~ */ DO ~Enemy()
~ GOTO 13
  IF ~~ THEN REPLY #11472 /* ~Well, too bad. I'm through talking to you. Farewell.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.0 11.0 12.0
  SAY #11473 /* ~Unless I have direct proof that they do not represent Ilmater, I must serve them without question. Brother Harken can see you through my eyes now. He is commanding me to attack you. I must obey him. It is my duty.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 1.1
  SAY #11474 /* ~Tell me. If your words ring false, nothing shall keep me from my duty.~ */
  IF ~~ THEN REPLY #11475 /* ~It was Nym, a dark elven merchant. He stole the artifacts and sold them to the goblins attacking the Hand of the Seldarine. *That's* why the elves thought the dwarves sold the artifacts to the goblins.~ */ DO ~AddXP2DA("Level_11_Hard")
SetGlobal("Voice_No_Spawn","GLOBAL",1)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #11476 /* ~I can sense the truth in your words. I have also heard the words of Harken. This armor was forged to serve man. My soul was forged to serve Torm. Now that I know the truth about the dwarven artifacts, now that I know that Harken does not serve Ilmater, I am free. Now... I can use my own voice to thank you.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #11477 /* ~I will always remember what you have done for me. If you would do me one last service, please take my remains to one of the temples of the Trinity for burial. It would mean a great deal to me... knowing that I was buried on holy ground. Thank you. Farewell.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #40931 /* ~The Voice of Durdel Anatha is at rest, and asked that we return his mortal remains to consecrated ground.~ */ EXIT
END
