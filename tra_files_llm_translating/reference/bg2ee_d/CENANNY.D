// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CENANNY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CENANNY~

IF ~Global("CerndNanny","GLOBAL",0)
OR(2)
!See("Cernd")
!InParty("Cernd")~ THEN BEGIN 0 // from:
  SAY #8939 /* ~Do I know you? I'll not abide strangers in this house.~ */
  IF ~~ THEN REPLY #8943 /* ~We have a mutual acquaintance, a man named Cernd? We are looking for his wife.~ */ GOTO 7
  IF ~~ THEN REPLY #8944 /* ~We are trying to find out what happened to the family of a friend of ours, a man named Cernd. Can you help?~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8940 /* ~I am unsure because you are probably as I remember you as well: a scared little man that runs out on those that need him most. I have nothing to say to you.~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 35
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8941 /* ~She's dead, Cernd. You needn't worry about her getting in the way of your duty any more. She's dead.~ */
  IF ~~ THEN EXTERN ~CERNDJ~ 36
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8942 /* ~I said I had nothing to say to you. Get out. ~ */
  IF ~~ THEN UNSOLVED_JOURNAL #6594 /* ~Cernd's child

Cernd spoke to Fennecia, but she is obviously angry with him, saying only that his former wife, Galia, was dead. She won't say anything more with Cernd in the room. Perhaps if I spoke to her alone?~ */ EXIT
END

IF ~GlobalGT("CerndNanny","GLOBAL",0)
Global("TalkedToCerndNanny","GLOBAL",0)
See("Cernd")~ THEN BEGIN 4 // from:
  SAY #8949 /* ~Get Cernd out of my home. I'll not say a word while he is here.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("CerndNanny","GLOBAL",0)
Global("TalkedToCerndNanny","GLOBAL",0)
OR(2)
!See("Cernd")
!InParty("Cernd")~ THEN BEGIN 5 // from:
  SAY #8950 /* ~You should choose better company. That one just ain't right. Running out on a woman like that.~ */
  IF ~~ THEN REPLY #8951 /* ~He has a different view of it. He claims it was for the best and that it was a mutual decision.~ */ GOTO 6
  IF ~~ THEN REPLY #8952 /* ~Try to be a bit more forgiving. He only wants to know what has happened.~ */ GOTO 7
  IF ~~ THEN REPLY #8953 /* ~I did not think him capable of such a thing. What happened exactly?~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8954 /* ~Yes, well he would, wouldn't he? It doesn't matter, really. What's done is done, and there's not a damn thing he can do to make it better.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 0.0 5.1
  SAY #8955 /* ~The easy way to learn what happened would have been to have not run off. I guess he didn't consider that method though. ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 0.1 5.2 6.0 7.0
  SAY #8956 /* ~I'll tell you what happened to the best of my knowledge, which will certainly be better than his recollection, I am sure.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 9 // from: 16.0
  SAY #8957 /* ~It doesn't matter, because their deal was broken when she found out she was pregnant. So Galia took comfort where she could... a local noble named Deril.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 10 // from: 17.0
  SAY #8958 /* ~Galia... died a few months ago. I ain't saying nothing, but it didn't seem natural. No fuss made... Deril's got a wallet for the guard, if you get my drift? ~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #8959 /* ~Galia's son... Cernd's son... is with Deril now. No doubt the boy will be an unthinking lout... if not from the family line, then from example.~ */
  IF ~~ THEN REPLY #8960 /* ~It sounds like this Deril is really the villain here, not Cernd.~ */ GOTO 12
  IF ~~ THEN REPLY #8961 /* ~That cannot be a healthy environment for a child. The guard will do nothing?~ */ GOTO 13
  IF ~~ THEN REPLY #8962 /* ~And you let this all happen? I thought you were the child's nanny?~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #8963 /* ~If Cernd had been man enough to stay, none of this would have happened. His lack of nerve started it all, and I'd say that to his face if I were speaking to him.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToCerndNanny","GLOBAL",1)~ GOTO 18
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #8964 /* ~The guard will do what to who? The child is an orphan of a woman whose husband ran off. They are less than garbage in this town.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToCerndNanny","GLOBAL",1)~ GOTO 18
END

IF ~~ THEN BEGIN 14 // from: 11.2
  SAY #8965 /* ~What could I do? A blood relation might have some call to take it, but with its mother dead and its father a coward, who will stand? Me? You?~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToCerndNanny","GLOBAL",1)~ GOTO 18
END

IF ~Global("TalkedToCerndNanny","GLOBAL",1)~ THEN BEGIN 15 // from:
  SAY #8945 /* ~Go on, I'm done talking to you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 8.0
  SAY #55358 /* ~He left because he was afraid; afraid of settling down and leaving his blessed nature. Galia went along with their breakup so she wouldn't "hold him back."~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 17 // from: 9.0
  SAY #55359 /* ~Fine man to look at, but cold in the eyes. Treated her bad... didn't get any better when she gave birth. Got worse, to tell th' truth. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 18 // from: 12.0 13.0 14.0
  SAY #55360 /* ~If he wants to make amends, Deril's at his home, the southernmost mansion in the Government District. Too late, though. Damage was done two years ago.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #23492 /* ~Cernd's child

Fennecia said that after the birth of Cernd's child, Galia had taken up with a cold noble named Deril. Deril didn't treat her well, and she died recently under strange circumstances. Deril, being a noble, is above investigation. The baby remains with Deril in his home, the southernmost mansion in the Government District.~ */ EXIT
END
