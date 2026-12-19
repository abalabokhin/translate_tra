// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TORGAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TORGAL~

IF ~OR(2)
!InParty("Nalia")
!Range("Nalia",30)
NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #24711 /* ~*sniff* *sniff* *sniff* *sniiiff* I smell you! I do... you gradunk no be hiding on TorGal!~ [TOGAL03] */
  IF ~~ THEN REPLY #24712 /* ~Stand forth and be judged, creature! Your reign of terror ends here!~ */ GOTO 1
  IF ~~ THEN REPLY #24713 /* ~I will not hide from such filth as you. Come and die, if you are brave enough!~ */ GOTO 2
  IF ~~ THEN REPLY #24714 /* ~I come here to speak with you. I do not wish to fight.~ */ GOTO 3
  IF ~~ THEN REPLY #24715 /* ~I wish to make a deal for the lives of your captives. I don't want anyone else to die here today!~ */ GOTO 4
  IF ~~ THEN REPLY #24716 /* ~Sorry, sorry, I rather think I've entered the wrong room. I'll just be on my way, no need to get up.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #24717 /* ~I rain 'cross many places. What think you gradunk leave here dry? I TorGal, and I trgank lead Rocksmash pack! We serve Stronger, so who traag you to say no?!~ */
  IF ~~ THEN REPLY #94 /* ~I am justice, and I don't care whom you serve—you will die for the innocents you have slain!~ */ GOTO 6
  IF ~~ THEN REPLY #95 /* ~You serve Stronger? Who is that? Who directs your actions? Speak! I demand it!~ */ GOTO 8
  IF ~~ THEN REPLY #99 /* ~Come now, who could be stronger than you? Who would dare give orders to you?~ */ GOTO 9
  IF ~~ THEN REPLY #98 /* ~Who would dare give orders to a creature like you? Who would hope to survive such a thing?~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #24718 /* ~You grrranktal no tell me what be done! None but Stronger tell TorGal what fregRrrrt be done! Who you to say to Rocksmash pack? GweRrl?~ */
  IF ~~ THEN REPLY #102 /* ~I am the person who's come here to kill you, no matter who you are or whom you serve!~ */ GOTO 6
  IF ~~ THEN REPLY #103 /* ~And who would be stronger than you? I would love to give them a taste of death as well!~ */ GOTO 8
  IF ~~ THEN REPLY #104 /* ~Ahh, I see. You are a coward. Who has you cowed? Who is better than you?~ */ GOTO 9
  IF ~~ THEN REPLY #106 /* ~And who is it that has you so afraid? Are you so weak that you can be ordered about?~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #24719 /* ~CowardalRrrrr, you no fight? We come to fight! Stronger ask for things, but we fight anyway! You worthlessrrr if you gerrtragg no fight! What good you?!~ */
  IF ~~ THEN REPLY #107 /* ~I'm sure we can deal. You are an... intelligent creature. You know opportunity when it presents itself.~ */ GOTO 10
  IF ~~ THEN REPLY #108 /* ~I am quite good at cowing even the strongest creatures with words and guile. What good am I? What good are you?~ */ GOTO 11
  IF ~~ THEN REPLY #219 /* ~I have no problem resorting to violence. I just thought I would give you a chance. ~ */ GOTO 12
  IF ~~ THEN REPLY #220 /* ~You must talk sometimes. You are obviously paid by someone, and had to reach some agreement with him or her.~ */ GOTO 13
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #24720 /* ~Who ask grgath like you what should die? Rocksmash pack think all die, now have what stronger grrreth want. TorGal do good job, now you rrrthag die for fun!~ */
  IF ~~ THEN REPLY #251 /* ~If you don't want to deal, I will have to kill you! If you value your life, you will hear me out! ~ */ GOTO 14
  IF ~~ THEN REPLY #252 /* ~Ahh, but maybe I can offer you more than this "Stronger." How will you know if you don't hear me out?~ */ GOTO 11
  IF ~~ THEN REPLY #253 /* ~So be it! I'll not bother arguing with a skull as thick as yours!~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #24721 /* ~Rocksmash pack tired from good job for Stronger, TorGal think you make good hrrtthrg fun time! We kill who own land, but kill you fergthhh for fun!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.0 2.0 4.2
  SAY #88 /* ~Foolish gtrank small-fist! Why feltthgrr help this place? You paid too? No, stronger get rid of guards with much gold. You just grrth stupid then! You die!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.3 2.3
  SAY #89 /* ~You think me stupid?! I tell you nothing of Stronger than us! Should have leaved with other grrth guards paid to go by Stronger! Now you die here and bones will feed!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.1 2.1
  SAY #92 /* ~You threaten, but we fight anyway! I tell nothing of Stronger! Should have taken Stronger's gold like all other small-head guards! Now you die!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.2 2.2
  SAY #221 /* ~He no tell us. Stronger pay in meat and land! TorGal follow what good! You should have follow gold like other grrthed guards! Now you die!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.0
  SAY #222 /* ~You presents are worthless, we have what need! Stronger pay land and meat, so TorGal tell Rocksmash follow. You should have left like other grrthed guards!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.1 4.1
  SAY #223 /* ~Your words are fancy like Stronger, but he pay in meat and land! You not strong in pay like him! Should have left with gold like other small grrthed guards!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 3.2
  SAY #224 /* ~I need no chance or words with grrthunks like you—we have Stronger to feed and land too! Why you not leaved with gold for other guards?! You stupid and die!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 3.3
  SAY #249 /* ~When meat and land are pay, maybe we speak, but he stronger too, and worthy! We do and then we paid! You, kill you! Miss kill other guards, so enjoy kill you!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 4.0
  SAY #250 /* ~My life not in danger! My life good! Life of Rocksmash good! You life end here! Should leave like other guards with gold, but you stupid g'thunk!~ */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END

IF ~InParty("Nalia")
Range("Nalia",30)
NumTimesTalkedTo(0)
~ THEN BEGIN 15 // from:
  SAY #721 /* ~Weak grrthunks! Me smell you! You stupid to come here! TorGal kill you all, make you food for Rocksmash pack!~ [TOGAL02] */
  IF ~~ THEN EXTERN ~NALIAJ~ 45
END

IF ~~ THEN BEGIN 16 // from:
  SAY #723 /* ~TorGal not die here! Only stupids who stay will die! Why you here? Too stupid to take gold and go with other grrthns?~ [TOGAL08] */
  IF ~~ THEN EXTERN ~NALIAJ~ 46
END

IF ~~ THEN BEGIN 17 // from:
  SAY #725 /* ~You live this place? Then thrrgle you die! That was deal, and you die for sure! Rocksmash pack keep deal for Stronger!~ [TOGAL09] */
  IF ~~ THEN EXTERN ~NALIAJ~ 47
END

IF ~~ THEN BEGIN 18 // from:
  SAY #727 /* ~Father dead! That deal when he not talk! You die too, and TorGal not say anything to grrthle stupid! That deal too, and Rocksmash not break good deal! You die like should!~ [TOGAL10] */
  IF ~~ THEN EXTERN ~NALIAJ~ 48
END

IF ~~ THEN BEGIN 19 // from:
  SAY #729 /* ~TorGal not talk! Rocksmash not talk! You not talk! We fight, then Rocksmash eat tthhrgunts! No talk!~ [TOGAL11] */
  IF ~~ THEN DO ~Enemy()
~ UNSOLVED_JOURNAL #16354 /* ~The de'Arnise keep has been invaded

We have finally encountered TorGal, the leader of the trolls that have invaded the keep. He intimated that he and his pack made a deal with some outside force... perhaps to make the attack in the first place and kill the family? Unfortunately, battle broke out before any more information could be found out.~ */ EXIT
END
