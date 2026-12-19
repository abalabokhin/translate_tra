// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BAZMONK.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BAZMONK~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #67632 /* ~Don't touch me with your scaly claws! *cough* ...no more torture... I beg you.~ */
  IF ~~ THEN REPLY #67633 /* ~Who are you and what are you doing here?~ */ GOTO 1
  IF ~~ THEN REPLY #67634 /* ~Claws? You must be delirious from your injuries.~ */ GOTO 1
  IF ~~ THEN REPLY #67635 /* ~Are you hurt? How can I help you?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #67636 /* ~You... you have no scales. You are no fish man! Please, you must listen to me. Abazigal must be stopped!~ */
  IF ~~ THEN REPLY #67641 /* ~That is why I am here.~ */ GOTO 2
  IF ~~ THEN REPLY #67642 /* ~I would stop Abazigal... if I could find him.~ */ GOTO 2
  IF ~~ THEN REPLY #67643 /* ~I want to know who you are before I trust you!~ */ GOTO 13
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 13.0
  SAY #67637 /* ~I... I can help you. Help you to defeat Abazigal. I know the secrets of this place. I feared my knowledge would die with me, but now I can pass it on to you! ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 6.1 14.0
  SAY #67644 /* ~My injuries are too severe, my tortured body defiled so that even healing magics can no longer save me. *cough* I resisted death's soothing embrace only out of duty to Balthazar. *cough* *hack* But now you will kill Abazigal, and I am freed from my obligations in this world.~ */
  IF ~~ THEN DO ~Kill(Myself)~ EXIT
  IF ~IsValidForPartyDialog("Sarevok")~ THEN DO ~Kill(Myself)~ EXTERN ~SAREV25J~ 9
  IF ~IsValidForPartyDialog("Imoen2")~ THEN DO ~Kill(Myself)~ EXTERN ~IMOEN25J~ 22
  IF ~IsValidForPartyDialog("Viconia")~ THEN DO ~Kill(Myself)~ EXTERN ~VICON25J~ 20
  IF ~IsValidForPartyDialog("Aerie")~ THEN DO ~Kill(Myself)~ EXTERN ~AERIE25J~ 22
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #72214 /* ~The tunnels. *cough* The tunnels are the key. Abazigal's caverns are connected by underground tunnels. You will have to explore them to find your way through this maze of caves. ~ */
  IF ~~ THEN REPLY #72221 /* ~I already know about the tunnels. That's how I got here.~ */ GOTO 7
  IF ~~ THEN REPLY #72222 /* ~But I can't get past some of the tunnels! ~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 12.0
  SAY #72218 /* ~Since you found your way into this chamber, you must already have discovered that certain pools within this complex contain a liquid which will allow your lungs to breathe water for a short time. *cough* *hack* *cough*~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToBazmonk","GLOBAL",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #72219 /* ~You must have already found some to get this far. Don't lose it!~ */
  IF ~~ THEN REPLY #72220 /* ~I still want to know why Balthazar sent you here alone in the first place.~ */ GOTO 14
  IF ~~ THEN REPLY #72239 /* ~Don't worry... I'll find a way to get you out of here.~ */ GOTO 3
END

IF ~~ THEN BEGIN 7 // from: 4.0 4.1
  SAY #72223 /* ~Some of the tunnels are long and dark. *cough* It is easy to get lost within their vast expanse. *hack* *cough* If you had a rope, you could tether it in place and use it to guide you through the darkness.~ */
  IF ~~ THEN REPLY #72224 /* ~Please tell me you have some rope.~ */ GOTO 8
  IF ~~ THEN REPLY #72225 /* ~Let me guess... you've got some rope right here.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #72226 /* ~I hid this rope within the hem of my robes in case a chance to escape this horrid place ever came. *cough* *cough* Take it. It will guide you through even the longest tunnels.~ */
  IF ~~ THEN REPLY #72227 /* ~Is there anything else you need to tell me?~ */ DO ~GiveItem("BAZPLO05",LastTalkedToBy)
~ GOTO 9
  IF ~~ THEN REPLY #72228 /* ~Thanks for the rope, sucker! I'll just leave you here and be on my way! ~ */ DO ~GiveItem("BAZPLO05",LastTalkedToBy)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1
  SAY #72229 /* ~There is something else. *cough* Something you must do before you can face Abazigal. The entrance to Abazigal's inner sanctum is protected by a dragon.~ */
  IF ~~ THEN REPLY #72230 /* ~The foul wyrm shall not stop me from reaching Abazigal!~ */ GOTO 10
  IF ~~ THEN REPLY #72231 /* ~Worry not. I'm quite used to killing dragons by now.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1
  SAY #72232 /* ~The dragon does not serve Abazigal willingly. *cough* She is under a geas which compels her to defend the entrance to his inner sanctum. *cough* *cough* Yet even should you defeat her, the spell which seals Abazigal's gates will not be broken.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #72233 /* ~When Balthazar sent me here on my... mission, *cough* I brought a powerful scroll of reversal to break the geas and open the entrance to Abazigal's private chambers. *hack* *cough* ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #72234 /* ~The scroll was taken from me, but it cannot be destroyed. *cough* I suspect it is still in the possession of Abazigal's minions. *cough* *hack* You must find that scroll to break the geas and gain access to Abazigal himself.~ */
  IF ~~ THEN REPLY #72236 /* ~Is there anything else you need to tell me?~ */ UNSOLVED_JOURNAL #72245 /* ~Abazigal's enclave

I discovered one of Balthazar's followers imprisoned here. Before he died, the monk explained how I can find and defeat Abazigal. I need to find the scroll of reversal to break the geas that both enslaves a dragon guardian and seals the entrance to Abazigal's inner enclave.

The caverns here are all connected by underwater tunnels. Luckily, I now have a rope and some more of the water breathing potion to allow me to explore the various tunnels. Like it or not, I guess I'm going spelunking.~ */ GOTO 5
END

IF ~~ THEN BEGIN 13 // from: 1.2
  SAY #72235 /* ~I serve Balthazar. *cough* The fish men tortured me for weeks, yet I would not tell them more than that. But my mission is no longer important. Abazigal must be destroyed; that is all that matters.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 14 // from: 6.0
  SAY #72238 /* ~That you shall not know. *cough* My mission dies with me. *cough* *hack* I now accept that I shall never leave this place alive.~ */
  IF ~~ THEN GOTO 3
END
