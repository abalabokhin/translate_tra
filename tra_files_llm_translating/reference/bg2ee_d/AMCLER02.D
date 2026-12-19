// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMCLER02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMCLER02~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 15 even though they appear after this state */
~!Dead("balth")~ THEN BEGIN 0 // from:
  SAY #70349 /* ~Welcome to the temple of Waukeen, supplicant. Is there something that I can do for you?~ */
  IF ~~ THEN REPLY #70350 /* ~I thought Waukeen was dead. How can you still worship her?~ */ GOTO 1
  IF ~~ THEN REPLY #70365 /* ~What can you tell me about Balthazar and the monks of the monastery?~ */ GOTO 4
  IF ~~ THEN REPLY #70368 /* ~I'm looking for a woman named Melissan.~ */ GOTO 2
  IF ~Global("metbal","GLOBAL",1)
!Dead("sendai")~ THEN REPLY #73780 /* ~Do you know anything about someone named Sendai?~ */ GOTO 12
  IF ~Global("metbal","GLOBAL",1)
!Dead("abazigal")~ THEN REPLY #73781 /* ~Do you know anything about someone named Abazigal?~ */ GOTO 14
  IF ~Global("Enclave","GLOBAL",2)~ THEN REPLY #71941 /* ~Do you know any way into the monastery?~ */ GOTO 11
  IF ~~ THEN REPLY #70366 /* ~I'd like to see your services, please.~ */ GOTO 7
  IF ~~ THEN REPLY #70367 /* ~Nothing. I'll be going.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0 6.0 10.1
  SAY #70351 /* ~Lies and rumors spread by the faithless, my <GIRLBOY>. She is simply missing. Tymora, the goddess of luck and fortune, grants power to myself and my acolytes in Waukeen's stead—but we true believers know our true mistress will return soon.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2 3.1 6.1
  SAY #70352 /* ~Ah, Melissan. I know the lady, but I have not seen her in some time. She used to be here quite frequently and often stayed as a guest of Balthazar and his monks.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 1.0 13.0 14.0
  SAY #70353 /* ~I have faith, child. And that is more than enough for most here in this town, you will see.~ */
  IF ~~ THEN REPLY #70354 /* ~What can you tell me about Balthazar and the monks of the monastery?~ */ GOTO 4
  IF ~~ THEN REPLY #70371 /* ~I'm looking for a woman named Melissan.~ */ GOTO 2
  IF ~Global("metbal","GLOBAL",1)
!Dead("sendai")~ THEN REPLY #73776 /* ~Do you know anything about someone named Sendai?~ */ GOTO 12
  IF ~Global("metbal","GLOBAL",1)
!Dead("abazigal")~ THEN REPLY #73777 /* ~Do you know anything about someone named Abazigal?~ */ GOTO 14
  IF ~~ THEN REPLY #70363 /* ~I'd like to see your services, please.~ */ GOTO 7
  IF ~Global("Enclave","GLOBAL",2)~ THEN REPLY #71943 /* ~Do you know any way into the monastery?~ */ GOTO 11
  IF ~~ THEN REPLY #70364 /* ~I'll be on my way.~ */ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 0.1 3.0 10.0
  SAY #70355 /* ~I have little good to say about them! Once, the monks cared for the people of Amkethran, helping them to survive in the harsh desert. But since Balthazar took over, things have... changed.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #70356 /* ~Suddenly, the monastery is more concerned with gathering mercenaries than looking after the people who have come to depend on it for survival. Balthazar is preparing for war, but he is neglecting his true responsibilities.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 11.0
  SAY #70357 /* ~But I should not say more. For the sake of the townsfolk, I cannot risk angering Balthazar or his followers lest Amkethran suffer even more. Is there something else I can do for you, my <GIRLBOY>?~ */
  IF ~~ THEN REPLY #70358 /* ~I thought Waukeen was dead. How can you still worship her?~ */ GOTO 1
  IF ~~ THEN REPLY #70370 /* ~I'm looking for a woman named Melissan.~ */ GOTO 2
  IF ~~ THEN REPLY #70359 /* ~I'd like to see your services.~ */ GOTO 7
  IF ~~ THEN REPLY #70361 /* ~I'll be on my way.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 0.6 3.4 6.2 10.2
  SAY #70360 /* ~Of course. The Waukeenar are always willing to serve... at a fair and honest price, of course.~ */
  IF ~~ THEN DO ~StartStore("amcler02",LastTalkedToBy)~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.7 3.6 6.3 10.4
  SAY #70362 /* ~May fortune seek you, child.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.0
  SAY #70372 /* ~In fact, there are those who blame Melissan for the misfortune that has befallen our town. Some feel she is the one who convinced Balthazar to turn his back on us to serve some... other... purpose.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #70373 /* ~But I lay the blame for what has happened with the monastery at Balthazar's feet. He is the one who makes the decisions there, not Melissan. Is there anything else I can help you with, my <GIRLBOY>?~ */
  IF ~~ THEN REPLY #70374 /* ~Can you tell me anything about Balthazar and the monastery?~ */ GOTO 4
  IF ~~ THEN REPLY #70375 /* ~I thought Waukeen was dead. How can you still worship her?~ */ GOTO 1
  IF ~~ THEN REPLY #70376 /* ~May I see your services?~ */ GOTO 7
  IF ~Global("Enclave","GLOBAL",2)~ THEN REPLY #71944 /* ~Do you know any way into the monastery?~ */ GOTO 11
  IF ~~ THEN REPLY #70377 /* ~I think I'll be going now.~ */ GOTO 8
END

IF ~~ THEN BEGIN 11 // from: 0.5 3.5 10.3
  SAY #71942 /* ~No. Perhaps the smugglers do; I am not sure. Or, I should say, perhaps they did... Balthazar has taken the extreme action of ending their activities. Most brutal and sad.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 12 // from: 0.3 3.2
  SAY #73778 /* ~An unholy name, stranger, for the mistress of drow assassins. Although she is no true drow, I suppose... she is a child of Bhaal as you are, I believe. Sendai is a creature to be feared.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #73779 /* ~I am told that she raises her own army near here... and many whisper that Balthazar intends to cleanse the world of her base evil. It will be a terrible battle, if it occurs.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 14 // from: 0.4 3.3
  SAY #73782 /* ~Only that this is another of the Bhaalspawn that Balthazar intends to destroy with this... army... he has raised. This Abazigal is raising an army of his own, I believe, deep in the mountains.~ */
  IF ~~ THEN GOTO 3
END

IF WEIGHT #0 ~Dead("balth")~ THEN BEGIN 15 // from:
  SAY #73967 /* ~You have freed our village, my <LADYLORD>. The loss of the monastery will be a terrible blow to us... but we are grateful. Is there... anything I can do for you?~ */
  IF ~~ THEN REPLY #73968 /* ~Show me your services.~ */ DO ~StartStore("amcler02",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #73969 /* ~No, I'll go.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #73970 /* ~As you wish.~ */
  IF ~~ THEN EXIT
END
