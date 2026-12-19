// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IMOEN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IMOEN2~

IF ~~ THEN BEGIN 0 // from: 1.0
  SAY #49239 /* ~I'm sorry, <CHARNAME>, I was just so worried...~ */
  IF ~~ THEN REPLY #49249 /* ~Never mind that. Are you hurt? What did he do to you?~ */ GOTO 2
  IF ~~ THEN REPLY #49250 /* ~Yes, it was most unpleasant. But we are reunited and all is well again.~ */ GOTO 3
  IF ~~ THEN REPLY #49251 /* ~We survived, but not unscathed. I must know what he did to me... and you.~ */ GOTO 2
  IF ~~ THEN REPLY #49252 /* ~Yes, yes, I was there. Let's just get back to that room and finish him.~ */ GOTO 4
END

IF ~True()~ THEN BEGIN 1 // from:
  SAY #49256 /* ~Are you all right? I was so scared... You came all this way to get me, and we were almost...~ [IMOEN76] */
  IF ~~ THEN GOTO 0
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.2
  SAY #49257 /* ~I... I don't know, really. Same thing he did to you, I guess... since we're... the same?~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #49453 /* ~I'd like to think so, but it really isn't, is it? Everything's changed now... now that we're the... same?~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #49454 /* ~I guess... if we can stand up to him. We're both pretty weak after what he did... to us both. ~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0
  SAY #49455 /* ~<CHARNAME>, he showed me what you are and... what I am. And then he took it away. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #49456 /* ~I don't know who I am now, <CHARNAME>. You may not feel it yet, but the spell for me made me feel hollow.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #49457 /* ~He took something vital... he says it was my divine soul? I find out I'm a child of a god, and now I'm empty and dying. You are, too...~ */
  IF ~~ THEN REPLY #49458 /* ~We'll survive by helping each other, like you helped me in the dream during the spell. ~ */ GOTO 9
  IF ~~ THEN REPLY #49459 /* ~I am strong, and I will not waste away. I survived the fight in the dream, didn't I?~ */ GOTO 9
  IF ~~ THEN REPLY #49460 /* ~Imoen, we'll survive just fine. You'll learn to cope just as I have. It's not so bad.~ */ GOTO 8
  IF ~~ THEN REPLY #49461 /* ~Then give up and die. He has stolen from me too, but I will fight on. I must.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #49462 /* ~The things he showed me were so black and ugly... but a part of me loved it. I never let such things bother me until now. Now life is just death to come...~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 7.0 7.1 11.0 11.1
  SAY #49463 /* ~The dream? <CHARNAME>, I had no dream during my ritual. Just blackness, and my will draining away.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 7.3
  SAY #49464 /* ~I'm sorry, the things he showed me were so black and ugly... but a part of me loved it. I never let that stuff bother me, and now life is just death to come...~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 8.0 10.0
  SAY #49490 /* ~I am bleak, I know, but I was all alone here for so long. I have not dealt with this for as long as you. It's like a bad dream. ~ */
  IF ~~ THEN REPLY #49498 /* ~So are you. I've had a damnable time with you in my dreams, especially in that last ritual.~ */ GOTO 9
  IF ~~ THEN REPLY #49499 /* ~And yet you seemed so sure of yourself when you helped in my dream. ~ */ GOTO 9
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #49500 /* ~Has this affected you differently than me? You have been dealing with the Bhaal essence longer... perhaps you are more focused...~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #49501 /* ~Or perhaps it is more focused upon you.~ */
  IF ~~ THEN REPLY #49502 /* ~I don't know. Regardless, we have to get back what Irenicus took from us. ~ */ GOTO 17
  IF ~~ THEN REPLY #49503 /* ~What do you mean? We are the same now that you are aware. Aren't we?~ */ GOTO 16
  IF ~~ THEN REPLY #49504 /* ~We have no time for philosophical debate. It can wait until after Irenicus pays.~ */ GOTO 15
  IF ~~ THEN REPLY #49522 /* ~There was a malevolent taint to my dreams. Is there a will behind it, I wonder?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.3
  SAY #49523 /* ~I don't know. Dead gods never rest easy. Whatever the case, our mortal lives should be our first concern.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 15 // from: 13.2
  SAY #49524 /* ~I hope so. I don't look forward to what is ahead though. We face one doozy of a threat to our mortal selves, divine soul or not. ~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #49525 /* ~I don't know. You have described something very different than what I experienced. Whatever the case, we are faced with a similar fate for our mortal selves.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 13.0
  SAY #49526 /* ~I agree. Divine soul or not, there is a deadly threat to our mortal lives. I do not look forward to what is coming.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 14.0 15.0 16.0 17.0
  SAY #49527 /* ~I have been getting weaker, <CHARNAME>, and it has only been a few days since they performed the ritual on me.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 20.0
  SAY #49528 /* ~If we don't reverse what was done... if we don't restore our souls... we will probably both die. ~ */
  IF ~~ THEN REPLY #49529 /* ~Then let's get going. Join with me, and we will escape this place immediately.~ */ GOTO 21
  IF ~~ THEN REPLY #49531 /* ~Then we should leave right now. Join and we will go. No more wasted time.~ */ GOTO 21
  IF ~~ THEN REPLY #49532 /* ~I agree, but there is a problem. I am sorry, Imoen, but I have no room for you.~ */ GOTO 22
  IF ~~ THEN REPLY #49535 /* ~*You* will probably die. *I* am going after Irenicus. Goodbye.~ */ GOTO 22
  IF ~~ THEN REPLY #49537 /* ~Because of group balance, I have no room. Can you find your way out alone?~ */ GOTO 22
END

IF ~~ THEN BEGIN 20 // from: 18.0
  SAY #49533 /* ~If Bodhi was serious about giving us time, getting out of here and getting back to Irenicus may be our only chance at living.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 21 // from: 19.0 19.1 23.2
  SAY #49539 /* ~Good. I have missed traveling with you, <CHARNAME>, even when times were bad.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 19.2 19.3 19.4
  SAY #49541 /* ~What? I... I know it has been some time since we traveled together, but am I abandoned so easily? After all of this?~ */
  IF ~!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("KORGAN")~ THEN GOTO 23
  IF ~IsValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~JAHEIRAJ~ 398
  IF ~!IsValidForPartyDialogue("JAHEIRA")
IsValidForPartyDialogue("EDWIN")~ THEN EXTERN ~EDWINJ~ 69
  IF ~!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("EDWIN")
IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 124
  IF ~!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("MINSC")
IsValidForPartyDialogue("KELDORN")~ THEN EXTERN ~KELDORJ~ 147
  IF ~!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("KELDORN")
IsValidForPartyDialogue("MAZZY")~ THEN EXTERN ~MAZZYJ~ 145
  IF ~!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("MAZZY")
IsValidForPartyDialogue("CERND")~ THEN EXTERN ~CERNDJ~ 96
  IF ~!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("KELDORN")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("CERND")
IsValidForPartyDialogue("KORGAN")~ THEN EXTERN ~KORGANJ~ 93
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #49544 /* ~I... I might be able to sneak out alone... possibly... I... I don't know.~ */
  IF ~~ THEN REPLY #49545 /* ~Good enough for me. Go. ~ */ GOTO 24
  IF ~~ THEN REPLY #49546 /* ~I am sorry. Please, be careful. I hope we'll meet up again.~ */ GOTO 24
  IF ~~ THEN REPLY #49547 /* ~Oh, all right, join with me. We'll get out of here together.~ */ GOTO 21
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1
  SAY #49548 /* ~I... I will try to make it back to... Athkatla, wasn't it? There's an inn there... the Copper Coronet? I'll try to make it there.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #49549 /* ~I hope we will meet again, <CHARNAME>. I guess we're sort of... siblings...~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetDialog("Imoen2p")
EscapeAreaMove("ar0406",504,1493,0)
~ EXIT
END
