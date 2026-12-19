// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DHARLOT2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHARLOT2~

IF ~Gender(LastTalkedToBy(),male)
~ THEN BEGIN 0 // from:
  SAY #22666 /* ~Hello there, good gentleman. My name is Altheia. Are you looking for a bit of company, perhaps?~ */
  IF ~!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("AERIE")~ THEN REPLY #22667 /* ~Yes, of course, I'm always interested in a beautiful woman.~ */ GOTO 2
  IF ~~ THEN REPLY #22668 /* ~I'd rather ask you a question or two, if I could.~ */ GOTO 3
  IF ~~ THEN REPLY #22669 /* ~No, not really.~ */ GOTO 4
  IF ~IsValidForPartyDialogue("JAHEIRA")~ THEN REPLY #49201 /* ~Yes, of course, I'm always interested in a beautiful woman.~ */ EXTERN ~JAHEIRAJ~ 381
  IF ~!IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("KELDORN")~ THEN REPLY #49202 /* ~Yes, of course, I'm always interested in a beautiful woman.~ */ EXTERN ~KELDORJ~ 136
  IF ~!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("KELDORN")
IsValidForPartyDialogue("AERIE")~ THEN REPLY #49203 /* ~Yes, of course, I'm always interested in a beautiful woman.~ */ EXTERN ~AERIEJ~ 80
END

IF ~Gender(LastTalkedToBy(),female)~ THEN BEGIN 1 // from:
  SAY #22670 /* ~Hello there, my dear. My name is Altheia... is there something that you wanted?~ */
  IF ~~ THEN REPLY #22671 /* ~I'd like to ask you a question or two, if I could.~ */ GOTO 3
  IF ~~ THEN REPLY #22672 /* ~No, not really.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #22673 /* ~I thank you for your compliment. You are quite kind. I... I have changed my mind, however. Perhaps it is best if you found someone else.~ */
  IF ~~ THEN REPLY #22674 /* ~Why? Is there something wrong with me?~ */ GOTO 5
  IF ~~ THEN REPLY #22675 /* ~But I want you... I can afford more money, if that's what you're wondering.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.0
  SAY #22676 /* ~Oh? If that is what you wish, my <LADYLORD>, I have no objections.~ */
  IF ~~ THEN REPLY #22677 /* ~You seem to be a woman of class. How is it that you come into this life on the streets?~ */ GOTO 6
  IF ~~ THEN REPLY #22678 /* ~I have heard rumors of thieves everywhere here in the docks... what do you know about that?~ */ GOTO 7
  IF ~~ THEN REPLY #22679 /* ~Actually, perhaps I have no questions. I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.1 3.2 7.1
  SAY #22680 /* ~Oh. Of... of course, my <LADYLORD>. As you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.1
  SAY #22681 /* ~No... it is just... I have never... *sob* done this before! I am so ashamed... but my father is dead and mother cannot feed us! I... I have to do something! *sob*~ */
  IF ~~ THEN REPLY #22682 /* ~Well, take my money, then... and let's get better acquainted, if you know what I mean.~ */ GOTO 8
  IF ~PartyGoldGT(49)~ THEN REPLY #22683 /* ~I have more than enough to spare, my dear. Would 50 gold pieces tide you and your mother over?~ */ DO ~TakePartyGold(50)~ GOTO 9
  IF ~~ THEN REPLY #22684 /* ~Well, I will not take advantage of you, then. Good luck to you.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 3.0 7.0
  SAY #22685 /* ~Is it... that obvious? *sob*... I have never... *sob* done this before! I am so ashamed... but Father is dead and Mother cannot feed us! I... I have to do something! *sob*~ */
  IF ~PartyGoldGT(49)~ THEN REPLY #22686 /* ~Here, then, child... take these 50 gold pieces. I can afford it, and I trust it will tide you over a short while?~ */ DO ~TakePartyGold(50)~ GOTO 9
  IF ~~ THEN REPLY #22687 /* ~That is terrible, child. Unfortunately, I can do nothing for you.~ */ GOTO 11
  IF ~Gender(LastTalkedToBy(),male)~ THEN REPLY #22688 /* ~I have money, my dear. Take some of it and perhaps we'll... get better acquainted, yes?~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 3.1
  SAY #22689 /* ~I know little about the thieves, my <LADYLORD>. They be all over the district... and the other women say you must never work for Mae'Var if you value your skin. ~ */
  IF ~~ THEN REPLY #22690 /* ~You seem a woman of class, Altheia... how is it that you came to this life on the streets?~ */ GOTO 6
  IF ~~ THEN REPLY #22691 /* ~Thank you for the information. I will be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 5.0 6.2
  SAY #22692 /* ~I... I cannot! *sob* I cannot, sir! Forgive me, Mother!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.1 6.0
  SAY #22693 /* ~What? Oh, but you are too kind, <SIRMAAM>! Lathander's blessing upon you! Mother shall be ever so happy! Oh, thank you, thank you!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.2
  SAY #22696 /* ~Th-thank you, my lord. I wish you well.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.1
  SAY #22697 /* ~I know, I know, my <LADYLORD>. Th-thank you anyway for your concern, truly.~ */
  IF ~~ THEN EXIT
END
