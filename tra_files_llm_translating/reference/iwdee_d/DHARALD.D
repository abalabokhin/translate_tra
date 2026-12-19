// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHARALD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHARALD~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27325 /* ~What? More shades to haunt Harald's failing eyes? Who goes there? Am I talking aloud? Am I awake? This is not a dream. Is this a dream?~ */
  IF ~~ THEN REPLY #27336 /* ~Well met, old one. I am <GABBER>. Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #27337 /* ~What seems to be the problem?~ */ GOTO 7
  IF ~~ THEN REPLY #27338 /* ~Farewell, Harald.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27326 /* ~I am just a man. When I had use for a name, others called me Harald. I was a holy warrior, you know. I was a paladin of Tyr. Once.~ */
  IF ~~ THEN REPLY #540 /* ~What happened?~ */ DO ~SetGlobal("Harald_Story","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #27338 /* ~Farewell, Harald.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 7.0 10.0 10.1
  SAY #27327 /* ~In my heart, I knew it was for money. That's why we came, Dabath. I knew, I knew. I tricked myself into believing it was for some noble purpose. I don't know which was greater, the lie to the church or the lies I told to myself.~ */
  IF ~~ THEN REPLY #27341 /* ~Who is Dabath?~ */ GOTO 3
  IF ~~ THEN REPLY #27342 /* ~Aren't paladins supposed to avoid greed?~ */ GOTO 8
  IF ~~ THEN REPLY #27338 /* ~Farewell, Harald.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 8.0
  SAY #27328 /* ~Poor Dabath. I think he was my friend. Did I have any friends? He was my comrade. I know that. He died in one of the traps. I saw him bleeding there with the others and... I ran. I was afraid.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #27329 /* ~Do you know what it's like to be afraid? I thought that Tyr had left me. He didn't. I left him. Now, there is no god left in me. There is no god in this desert. It's all dead. Do you understand?~ */
  IF ~~ THEN REPLY #27344 /* ~Yes, I understand.~ */ GOTO 5
  IF ~~ THEN REPLY #27345 /* ~No, I don't understand.~ */ GOTO 9
  IF ~~ THEN REPLY #27338 /* ~Farewell, Harald.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #27330 /* ~Good, good. I don't want to see it coming, you see. Just make it quick and clean, when I'm not expecting it. Thank you, Dabath.~ */
  IF ~~ THEN REPLY #27347 /* ~You want me to kill you? I'm no executioner.~ */ GOTO 6
  IF ~~ THEN REPLY #6280 /* ~You're welcome.~ */ EXIT
  IF ~~ THEN REPLY #27349 /* ~Uh, okay Harald. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0 9.0
  SAY #27331 /* ~THEN WHAT GOOD ARE YOU?! WHAT GOOD ARE YOU?! Why can't you just put on a mask and pretend for a moment?! Just lie to me the way I lied to myself! Why can't you do that?! *sob* WHY?! *sob*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.1
  SAY #27332 /* ~I've lost my way. I'm lost in the desert. I wasn't always lost, you know. Once, I was a holy warrior. A paladin. I served Tyr. Who brings justice in the desert? I have had dead men's food and water for ages, but not a sip of justice.~ */
  IF ~~ THEN REPLY #540 /* ~What happened?~ */ DO ~SetGlobal("Harald_Story","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #27333 /* ~Yes, yes... they are. I told myself it wasn't for the money. And really, it wasn't. I was greedy for fame, for glory. I wanted to be *spectacular* in my humility. What a fool I was then. Too bad the currency for my payment was minted in my comrades. Like Dabath.~ */
  IF ~~ THEN REPLY #27341 /* ~Who is Dabath?~ */ GOTO 3
  IF ~~ THEN REPLY #27338 /* ~Farewell, Harald.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.1
  SAY #27334 /* ~You must be the water bearer, and I the one who drinks from your pitcher. Is it clear yet? I don't care if it's only in a dream. Just let me die. Please.~ */
  IF ~~ THEN REPLY #27347 /* ~You want me to kill you? I'm no executioner.~ */ GOTO 6
  IF ~~ THEN REPLY #24294 /* ~I will do as you ask.~ */ EXIT
  IF ~~ THEN REPLY #27338 /* ~Farewell, Harald.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 10 // from:
  SAY #27335 /* ~That is the wrong pitcher. The one I seek contains water as red as wine.~ */
  IF ~  Global("Harald_Story","GLOBAL",0)
~ THEN REPLY #27359 /* ~What happened to you?~ */ GOTO 2
  IF ~  Global("Harald_Story","GLOBAL",1)
~ THEN REPLY #27360 /* ~Tell us again, old man. What happened to you?~ */ GOTO 2
  IF ~~ THEN REPLY #27361 /* ~Right. Farewell, Harald.~ */ EXIT
END
