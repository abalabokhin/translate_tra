// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRTHF01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRTHF01~

IF ~Global("zahraajob","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #43557 /* ~Hail, my good <PRO_MANWOMAN>! Stop and speak a moment with me, if you would!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #43558 /* ~My name is Itona, and I represent the Shadow Thieves here in this town. You are familiar with us, yes? I, for one, am quite familiar with you and your activities throughout Amn so far.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #43559 /* ~I approach you now only because we both need the other's help. Might you be interested in hearing me out, or shall I go back whence I came?~ */
  IF ~~ THEN REPLY #43560 /* ~I'll hear you out. What would I need your help for?~ */ GOTO 3
  IF ~~ THEN REPLY #43561 /* ~I have had poor dealings with the Shadow Thieves in the past... speak your piece and speak it quickly.~ */ GOTO 6
  IF ~~ THEN REPLY #43562 /* ~I'll have nothing to do with you! Begone!~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #43563 /* ~You have talked to the Dao genies outside of the gates, yes? And you have agreed to find the rakshasa that they hunt for?~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #43564 /* ~No need to deny it; we already know this to be the case. The genies seem remarkably unconcerned about us mere mortals spying on them. But that is neither here nor there.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 6.0
  SAY #43565 /* ~The point is, we believe we know where the rakshasa is hiding. And you may be the only one who can defeat her, we believe... if you intend to do so, we will tell you where she is.~ */
  IF ~~ THEN REPLY #43566 /* ~How much is it going to cost me?~ */ GOTO 8
  IF ~~ THEN REPLY #43567 /* ~Why would you do this?~ */ GOTO 9
  IF ~~ THEN REPLY #43569 /* ~I don't trust you... forget it.~ */ GOTO 7
  IF ~~ THEN REPLY #43570 /* ~Very well. Tell me.~ */ GOTO 11
END

IF ~~ THEN BEGIN 6 // from: 2.1
  SAY #43571 /* ~As you wish. You have agreed to find the rakshasa for the Dao's khan, correct? We know this to be true, so do not deny it.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 2.2 5.2 8.1 10.1
  SAY #43572 /* ~Then you are more of a fool than I had believed. Hunt on your own then, if that is what you wish to do.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0 10.0
  SAY #43573 /* ~It won't cost you a copper. Consider this free advice, if you will, in return for a service done for both our benefits.~ */
  IF ~~ THEN REPLY #43574 /* ~Why would you do this?~ */ GOTO 9
  IF ~~ THEN REPLY #43575 /* ~Free advice from the Shadow Thieves? No thanks... I'm not that stupid.~ */ GOTO 7
  IF ~~ THEN REPLY #43576 /* ~All right, I'll take it for what it's worth. Tell me.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 5.1 8.0
  SAY #43577 /* ~It's very simple. The genies have all of the wealth in Trademeet currently, and we certainly cannot steal it from them. We want the genies gone so that the wealth is once again... distributed evenly.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #43578 /* ~You understand, yes? Everyone benefits this way... and we see no one else who can fight rakshasas in Trademeet at the moment. So that makes you the beneficiary of our largesse.~ */
  IF ~~ THEN REPLY #43579 /* ~All right... so how much is this going to cost me?~ */ GOTO 8
  IF ~~ THEN REPLY #43580 /* ~Largesse? I don't trust that... forget it.~ */ GOTO 7
  IF ~~ THEN REPLY #43581 /* ~Fair enough. Tell me, then.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 5.3 8.2 10.2
  SAY #43582 /* ~Excellent. There is an old woman by the name of Adratha who lives in the woods near the druid's grove. The woman has been there for some time, selling potions and phials and such to the locals. Harmless.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #43584 /* ~Lately, however, many of the people who have gone to see this woman have disappeared utterly. And we have also spotted two men who are with the woman now who were not there previously.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #43585 /* ~Some of the locals who have returned say that the woman claims these are her grandsons... but we have it on record that Adratha had no relatives and said so often.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #43586 /* ~Rakshasas eat the flesh of humans and are masterful shapeshifters. We believe that they have replaced the potion-seller and are luring locals to their lair to consume.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #43587 /* ~Go to the witch's house then... on the way to the druid's grove, but northeast instead... and you shall find the genies' rakshasas.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #43588 /* ~And there you have it. Do this, and the Shadow Thieves will be pleased enough.~ */
  IF ~~ THEN DO ~SetGlobal("itonatold","GLOBAL",1)
EscapeArea()~ UNSOLVED_JOURNAL #23341 /* ~Dealing with the Trademeet genies

The Shadow Thieves in Trademeet want the genies gone as well... bad for business. Itona said that Ihtafeer has likely replaced an old potion seller named Adratha who lives in a hut to the northeast of the druid grove. If I eliminate the rakshasa, they will consider us even.~ */ EXIT
END
