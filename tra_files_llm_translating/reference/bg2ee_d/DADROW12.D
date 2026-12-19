// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW12.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW12~

IF ~!Dead("dagenie")
!Global("OverseerComplain","AR2200",1)~ THEN BEGIN 0 // from:
  SAY #57117 /* ~Do not disturb our lessons! Benefit can be had from these simple torments.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("dagenie")
Global("OverseerComplain","AR2200",1)~ THEN BEGIN 1 // from:
  SAY #57118 /* ~You dare! Foolish <PRO_MALEFEMALE>! Your clumsy attack has freed our target! What have you to say for yourself?!~ */
  IF ~~ THEN REPLY #57119 /* ~Forgive me, mistress; it was a lapse in judgment. I meant no offense.~ */ DO ~SetGlobal("OverseerComplain","AR2200",2)~ GOTO 3
  IF ~~ THEN REPLY #57120 /* ~A simple accident. What benefit is there if I do not take advantage and experiment? ~ */ DO ~SetGlobal("OverseerComplain","AR2200",2)~ GOTO 6
  IF ~~ THEN REPLY #57121 /* ~It was the foolishness of another that delivered the killing strike, not me alone.~ */ DO ~SetGlobal("OverseerComplain","AR2200",2)~ GOTO 7
  IF ~~ THEN REPLY #57122 /* ~And I would do it again! Your villainous torture had to be stopped!~ */ DO ~SetGlobal("OverseerComplain","AR2200",2)~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.3
  SAY #57123 /* ~What? What manner of drow are you that you speak to me in this manner?! You stand at death's door and dare to hurl such comments?~ */
  IF ~~ THEN REPLY #57133 /* ~I can stand it no more! You people are brutal and cold, and I am not one of you!~ */ GOTO 8
  IF ~~ THEN REPLY #57134 /* ~Forgive me, I intended no insult. I was merely fearful of what my stupidity had wrought.~ */ GOTO 3
  IF ~~ THEN REPLY #57135 /* ~I will not accept your petty blame. Get yourself another toy; I have broken this one.~ */ GOTO 11
  IF ~GlobalGT("MatronJob","GLOBAL",0)~ THEN REPLY #57286 /* ~What manner of drow am I? I serve Matron Ardulace of the House Despana!~ */ GOTO 13
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.1
  SAY #57124 /* ~Your actions have been grave. You have destroyed a valuable asset of my House. What should be my response, hmm? Deadly force is fully warranted.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 6.0 7.0
  SAY #57125 /* ~I think, perhaps, that compensation is necessary. I have no use for your head, but a sizable donation to the coffers of my House might appease me.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #57126 /* ~What say you, fool? Have you coin enough to satiate my bloodlust? I have the right to kill you where you stand.~ */
  IF ~~ THEN REPLY #57278 /* ~Then I will do what I must to appease you, mistress.~ */ GOTO 12
  IF ~~ THEN REPLY #57279 /* ~You are welcome to try, but I'll wager it will be your corpse hitting the ground, not mine.~ */ GOTO 11
  IF ~GlobalGT("MatronJob","GLOBAL",0)~ THEN REPLY #57280 /* ~You have nothing. I serve Matron Ardulace of the House Despana!~ */ GOTO 13
END

IF ~~ THEN BEGIN 6 // from: 1.1
  SAY #57127 /* ~This was not your property to take risks with. I have no objection to the occasional jab, but intentionally destructive behavior against my possessions? ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 1.2
  SAY #57131 /* ~Ahh, but these others are in my service, whereas you are not. Moreover, they measured their attacks carefully, as demonstrated by the weeks this has gone on before you arrived. ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 2.0
  SAY #57141 /* ~I should be glad you are not. You cry like a small child. "Oh, woe is me. I'm surrounded by the cruelties of life." You make me sick.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #57143 /* ~Attention! We have pretenders! Tender enemies of Lolth and all drowkind! Come, let us show them how harsh their existence can be!~ */
  IF ~~ THEN DO ~SetGlobal("DrowCityHostile","GLOBAL",1)
Enemy()~ EXIT
END

IF ~OR(2)
Global("OverseerComplain","AR2200",3)
Global("OverSeerMoney","AR2200",3)~ THEN BEGIN 10 // from:
  SAY #57284 /* ~Get out of my sight. I am quite done with you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 2.2 5.1
  SAY #57285 /* ~You insult me, you stand indignantly before me, and you expect to walk away! I demand compensation for your actions! I demand it!~ */
  IF ~~ THEN REPLY #57322 /* ~I will appease you as best I can. It was merely my fear that made me obstinate.~ */ GOTO 12
  IF ~~ THEN REPLY #57323 /* ~Then I see no other recourse but violence! As you wish!~ */ GOTO 19
  IF ~GlobalGT("MatronJob","GLOBAL",0)~ THEN REPLY #57324 /* ~You demand nothing. I serve Matron Ardulace of the House Despana!~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 5.0 11.0
  SAY #57301 /* ~As you should. I expect a sizable donation to my house. I demand... oh... 4,000 gold pieces. That should suffice.~ */
  IF ~PartyGoldGT(3999)~ THEN REPLY #57303 /* ~4,000! Very well, but you are an absolute slave driver.~ */ DO ~TakePartyGold(4000)~ GOTO 15
  IF ~~ THEN REPLY #57304 /* ~I cannot afford that right now.~ */ DO ~SetGlobal("OverseerMoney","AR2200",1)~ GOTO 18
  IF ~False()~ THEN REPLY #57305 /* ~I have a replacement for your amusement. I purchased it just recently.~ */ GOTO 16
  IF ~GlobalGT("MatronJob","GLOBAL",0)~ THEN REPLY #57306 /* ~You will have nothing from me. I serve Matron Ardulace of the House Despana!~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 2.3 5.2 11.2 12.3
  SAY #57313 /* ~Of the House... Despana. I see. Do not think yourself free of all responsibility. That House is strong, but no stronger than mine!~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #57326 /* ~You still owe me. I demand compensation. Another plaything or the sum of 2,000 gold. That or you die.~ */
  IF ~PartyGoldGT(1999)~ THEN REPLY #57344 /* ~2,000! Very well, but you are an absolute slave driver.~ */ DO ~TakePartyGold(2000)~ GOTO 15
  IF ~~ THEN REPLY #57345 /* ~I cannot afford that right now.~ */ DO ~SetGlobal("OverseerMoney","AR2200",0)~ GOTO 18
  IF ~False()~ THEN REPLY #57346 /* ~I have a replacement for your amusement. I purchased it just recently.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 12.0 14.0
  SAY #57343 /* ~The family trade has little to do with this. Go, I am done with you.~ */
  IF ~~ THEN DO ~SetGlobal("OverSeerMoney","AR2200",3)~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 12.2 14.2 24.0 24.1 27.1
  SAY #57347 /* ~That will suffice. Now get out of my sight.~ */
  IF ~~ THEN DO ~SetGlobal("OverseerMoney","AR2200",3)~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #57348 /* ~Perhaps you could... Very well, I give you a day to retrieve me another creature. Beyond that, I organize a citywide hunt for your head.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 12.1 14.1 17.0
  SAY #57349 /* ~I see. Are you asking for time? That is the only concession I will yield to you. Return to this place when you have collected the proper amount. ~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 11.1 24.3 27.2
  SAY #57355 /* ~Indeed. I will wait no longer if you choose to come and taunt me so. The hunt begins now! I call upon all my brethren! This group before me are not worthy of life!~ */
  IF ~~ THEN DO ~SetGlobal("DrowCityHostile","GLOBAL",1)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.0
  SAY #58113 /* ~And I would be quick about it if I were you. I have the right to your head, and I shall enlist all that can hear me in hunting you down.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #58114 /* ~You have a day. One single day. Beyond that, you are dead.~ */
  IF ~~ THEN DO ~SetGlobalTimer("OverSeerMoneyTimer","GLOBAL",ONE_DAY)~ EXIT
END

IF ~Global("OverseerMoney","AR2200",4)~ THEN BEGIN 22 // from:
  SAY #58115 /* ~I gave fair warning, I was generous in my granting of time, and still you fail to satisfy me! So be it!~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #58116 /* ~I call upon all those that honor the Spider Queen! You have angered a favored servant, and I demand that you be hunted down!~ */
  IF ~~ THEN DO ~SetGlobal("DrowCityHostile","GLOBAL",1)
Enemy()~ EXIT
END

IF ~Global("OverseerComplain","AR2200",2)~ THEN BEGIN 24 // from:
  SAY #58117 /* ~You have returned, and none too soon for my tastes. Have you the agreed upon sum of gold? You will receive no other mercy if you do not pay.~ */
  IF ~Global("OverseerMoney","AR2200",1)
PartyGoldGT(3999)~ THEN REPLY #58118 /* ~4,000 as you wanted. Take it.~ */ DO ~TakePartyGold(4000)~ GOTO 16
  IF ~Global("OverseerMoney","AR2200",0)
PartyGoldGT(1999)~ THEN REPLY #58119 /* ~2,000 as you wished. Take it.~ */ DO ~TakePartyGold(2000)
~ GOTO 16
  IF ~~ THEN REPLY #58120 /* ~I cannot afford this yet.~ */ GOTO 25
  IF ~~ THEN REPLY #58121 /* ~You will receive nothing from me! I will not suffer this!~ */ GOTO 19
  IF ~~ THEN REPLY #58123 /* ~I am in the employ of House Despana! I should not be treated like this!~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 24.2 27.0
  SAY #58122 /* ~You will get no more time than I have already allotted you! Return quickly with the price I demand!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.4
  SAY #58124 /* ~Despana is nearly the equal of my House, but that does not release you from your debt to me. I have a right to compensation!~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #58125 /* ~2,000 will be the price of my mercy. Pay it, or face the wrath of all that follow the Spider Queen. The city is more than willing to participate in a hunt!~ */
  IF ~~ THEN REPLY #58126 /* ~I cannot afford that.~ */ GOTO 25
  IF ~PartyGoldGT(1999)~ THEN REPLY #58127 /* ~Very well, here is your gold. ~ */ DO ~TakePartyGold(2000)~ GOTO 16
  IF ~~ THEN REPLY #58128 /* ~I will not bow to extortion! I outright refuse to pay you!~ */ GOTO 19
END
