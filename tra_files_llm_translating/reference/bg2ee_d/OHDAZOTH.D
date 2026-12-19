// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDAZOTH.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDAZOTH~

IF ~  Global("OHD_azothet_encounter","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #75237 /* ~Dorn Il-Khan. I would have words with you.~ [OH75237] */
  IF ~~ THEN DO ~SetGlobal("OHD_azothet_encounter","GLOBAL",1)
~ EXTERN ~DORNJ~ 410
END

IF ~~ THEN BEGIN 1 // from:
  SAY #75239 /* ~Your name and so much more.~ [OH75239] */
  IF ~~ THEN REPLY #75240 /* ~I'm not liking the sound of that.~ */ GOTO 2
  IF ~~ THEN REPLY #75241 /* ~You have us at a disadvantage, m'lady. And you are?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #75242 /* ~Silence, <PRO_RACE>! My business is with the half-orc.~ [OH75242] */
  IF ~~ THEN REPLY #75243 /* ~Shutting up, ma'am.~ */ EXTERN ~DORNJ~ 412
  IF ~~ THEN REPLY #75244 /* ~Who are you who dare to issue orders to me?~ */ GOTO 4
  IF ~~ THEN REPLY #75245 /* ~Mind your tone, witch. Your power is obvious, but I will drop you.~ */ EXTERN ~DORNJ~ 411
END

IF ~~ THEN BEGIN 3 // from:
  SAY #75252 /* ~Cease your bickering! My time with you is limited.~ [OH75252] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.1 3.0
  SAY #75254 /* ~I am Azothet.~ [OH75254] */
  IF ~~ THEN REPLY #75255 /* ~I am <CHARNAME>. Dorn you already know, apparently.~ */ EXTERN ~DORNJ~ 415
  IF ~~ THEN REPLY #75256 /* ~I bet that's not all you're called.~ */ GOTO 5
  IF ~~ THEN REPLY #75257 /* ~What is your business with Dorn, Azothet?~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #75260 /* ~I have many names. ~ [OH75260] */
  IF ~~ THEN REPLY #75261 /* ~All the really powerful and delusionally grandiose magicians do.~ */ EXTERN ~DORNJ~ 415
  IF ~~ THEN REPLY #75262 /* ~I'll bet.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #75263 /* ~But you shall know me as Azothet.~ [OH75263] */
  IF ~~ THEN REPLY #75264 /* ~Not exactly what I was getting at, but proceed.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 4.2 6.0
  SAY #75265 /* ~Ur-Gothoz's ears have been cut off for the moment. The demon cannot hear what we will discuss. I come to you with an offer, Dorn Il-Khan. ~ [OH75265] */
  IF ~~ THEN EXTERN ~DORNJ~ 416
END

IF ~~ THEN BEGIN 8 // from:
  SAY #75272 /* ~I offer power. And so much more.~ [OH75272] */
  IF ~~ THEN EXTERN ~DORNJ~ 418
END

IF ~~ THEN BEGIN 9 // from:
  SAY #75275 /* ~A prize greater than any other: freedom from your patron. No longer would you be beholden to the glabrezu's whims.~ [OH75275] */
  IF ~~ THEN EXTERN ~DORNJ~ 420
END

IF ~~ THEN BEGIN 10 // from:
  SAY #75276 /* ~I know you are bound to Ur-Gothoz, a fickle master with no regard for those who serve him. And I know you yearn to be free of his yoke. You have my sympathies.~ [OH75276] */
  IF ~~ THEN EXTERN ~DORNJ~ 419
END

IF ~~ THEN BEGIN 11 // from:
  SAY #75278 /* ~I cannot free you from him directly. That is beyond even my power. But there is a way.~ [OH75278] */
  IF ~~ THEN EXTERN ~DORNJ~ 420
END

IF ~~ THEN BEGIN 12 // from:
  SAY #75280 /* ~If you would be free of Ur-Gothoz's taint, you must travel to Resurrection Gorge. There, you shall find a great tree. Within its cracked bole lies a circle of summoning, already prepared to bring forth and capture Ur-Gothoz.~ [OH75280] */
  IF ~~ THEN REPLY #75281 /* ~Convenient.~ */ GOTO 14
  IF ~~ THEN REPLY #75282 /* ~That's a long way to go on a strange witch's word.~ */ EXTERN ~DORNJ~ 421
  IF ~~ THEN REPLY #75283 /* ~You claim this circle can capture Ur-Gothoz. Why hasn't it been used already?~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.2 14.0
  SAY #75284 /* ~The Great Druid who drew the circle was slain before he could use it.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #75285 /* ~In truth, the circle was designed not for Ur-Gothoz, though it shall hold him all the same.~ [OH75285] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #75287 /* ~You shall use the circle to summon Ur-Gothoz, then bind his spirit within an abyssal runesword that can be found within the gorge. His power will become yours, and in this manner shall the servant become the master.~ [OH75287] */
  IF ~~ THEN EXTERN ~DORNJ~ 422
END

IF ~~ THEN BEGIN 16 // from:
  SAY #75289 /* ~I can.~ [OH75289] */
  IF ~~ THEN REPLY #75290 /* ~And I can give you wings and show you how to fly. You cannot trust this witch.~ */ EXTERN ~DORNJ~ 423
  IF ~~ THEN REPLY #75291 /* ~A pretty story, to be sure. But it does leave one question unanswered.~ */ EXTERN ~DORNJ~ 424
  IF ~~ THEN REPLY #75292 /* ~This is your chance, Dorn! We shall finally see you free of the accursed Ur-Gothoz, free to pursue your own destiny.~ */ EXTERN ~DORNJ~ 426
END

IF ~~ THEN BEGIN 17 // from:
  SAY #75302 /* ~Though I know Ur-Gothoz well, he is no friend of mine. He has made himself a most vexatious pest to me as well as you. To see him broken by your iron hand would be an exquisite revenge.~ [OH75302] */
  IF ~~ THEN REPLY #75303 /* ~I can buy that.~ */ EXTERN ~DORNJ~ 427
  IF ~~ THEN REPLY #75304 /* ~She paints a pretty picture, Dorn, I can't deny it. But I don't see why you should take all the risk.~ */ GOTO 18
  IF ~~ THEN REPLY #75305 /* ~An enemy's enemy can be a useful friend, Dorn. If you don't take this chance, Ur-Gothoz will surely lead you to ruin.~ */ EXTERN ~DORNJ~ 428
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #75307 /* ~Are you a fool? Have your senses taken leave of you? Do you think there is no risk for me, coming here like this?~ [OH75307] */
  IF ~~ THEN REPLY #75308 /* ~Calm yourself, Azothet. I merely made an observation. I suspect my thoughts on the matter are of little consequence to your prospective catspaw. What say you, Dorn? ~ */ EXTERN ~DORNJ~ 428
END

IF ~~ THEN BEGIN 19 // from:
  SAY #75311 /* ~You need not fear me, Dorn Il-Khan. Your success is mine in this endeavor. But my time with you has ended—Ur-Gothoz draws near. Farewell, my friend.~ [OH75311] */
  IF ~~ THEN EXTERN ~DORNJ~ 430
END

IF ~~ THEN BEGIN 20 // from:
  SAY #77335 /* ~You have done well, Dorn. I knew you would make a worthy servant.~ [OH77335] */
  IF ~  !IfValidForPartyDialogue("viconia")
~ THEN REPLY #77336 /* ~Servant?~ */ DO ~SetGlobal("ohd_azothet_reveal","OH5120",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN REPLY #77336 /* ~Servant?~ */ EXTERN ~VICONIJ~ 413
  IF ~~ THEN REPLY #77337 /* ~I knew it. I KNEW IT.~ */ DO ~SetGlobal("ohd_azothet_reveal","OH5120",1)
~ EXIT
  IF ~~ THEN REPLY #77338 /* ~The witch has betrayed you, Dorn. All your effort has gained you is another master to pull your strings.~ */ DO ~SetGlobal("ohd_azothet_reveal","OH5120",1)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #77342 /* ~You'll kneel to me for the same reason you accepted Ur-Gothoz as your patron. All the power he gave you and more shall be yours if you accept your place at my side. Ur-Gothoz was a greedy, fickle demon. You'll find I'm much more generous. The rewards you reap in my service will be well worth the effort, I assure you.~ [OH77342] */
  IF ~~ THEN REPLY #77343 /* ~Listen to me, Dorn. Freedom is finally within your grasp. Don't let your lust for power bind you yet again.~ */ GOTO 22
  IF ~~ THEN REPLY #77344 /* ~I totally, totally trust and believe the demon who set you up to take her enemy out and become her servant without telling you.~ */ EXTERN ~DORNJ~ 771
  IF ~~ THEN REPLY #77345 /* ~More power and more freedom—an offer worth considering, I think.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0 23.1 27.0
  SAY #77346 /* ~Ignore them, Dorn Il-Khan. Take what I am offering! You won't like the alternative.~ [OH77346] */
  IF ~~ THEN EXTERN ~DORNJ~ 766
END

IF ~~ THEN BEGIN 23 // from: 21.2 27.2
  SAY #77348 /* ~Make your choice, Il-Khan. Serve me or pay the price.~ [OH77348] */
  IF ~~ THEN REPLY #77349 /* ~The carrot failed, so now she resorts to the stick. Are you so weak that you'll allow yourself to be bullied into service?~ */ EXTERN ~DORNJ~ 768
  IF ~~ THEN REPLY #77350 /* ~A patron who resorts to threats is exactly the sort of person I'd want calling the shots for me.~ */ GOTO 22
  IF ~~ THEN REPLY #77351 /* ~Go ahead, Dorn. She could scarcely be worse for you than Ur-Gothoz.~ */ EXTERN ~DORNJ~ 767
END

IF ~~ THEN BEGIN 24 // from:
  SAY #77354 /* ~Die for a freedom you'll never know!~ [OH77354] */
  IF ~~ THEN DO ~SetGlobal("OHD_ritual","OH5120",11)
AddJournalEntry(96131,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #77355 /* ~Kneel before me, Dorn Il-Khan.~ [OH77355] */
  IF ~~ THEN REPLY #77356 /* ~You'd best obey her, Dorn.~ */ GOTO 26
  IF ~~ THEN REPLY #77357 /* ~Go ahead, Dorn. It's not like you aren't used to being down on bent knee.~ */ EXTERN ~DORNJ~ 771
  IF ~~ THEN REPLY #77358 /* ~Don't do it, Dorn. Use Ur-Gothoz's power to show this witch the new way of things.~ */ EXTERN ~DORNJ~ 770
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #77359 /* ~Listen to your friend, Dorn Il-Khan. Don't make this harder than it has to be.~ [OH77359] */
  IF ~~ THEN EXTERN ~DORNJ~ 769
END

IF ~~ THEN BEGIN 27 // from:
  SAY #77368 /* ~All the power Ur-Gothoz gave you and more shall be yours if you accept your place. Your former patron was a greedy, fickle demon. You'll find I'm much more generous and, unlike Ur-Gothoz, I value my servants' lives and well-being. The rewards you reap in my service will be well worth the effort, I assure you.~ [OH77368] */
  IF ~~ THEN REPLY #77369 /* ~Don't let your lust for power bind you yet again. You're better than that—stronger than that.~ */ GOTO 22
  IF ~~ THEN REPLY #77370 /* ~Whatever you do, don't let the fact you're getting this offer from a demon who set you up to take her enemy out and become her servant without telling you affect your decision.~ */ EXTERN ~DORNJ~ 771
  IF ~~ THEN REPLY #77371 /* ~More power and more freedom—an offer worth considering, I think.~ */ GOTO 23
END

IF ~~ THEN BEGIN 28 // from:
  SAY #77375 /* ~You will suffer for your impudence, <PRO_RACE>!~ [OH77375] */
  IF ~~ THEN DO ~SetGlobal("OHD_ritual","OH5120",11)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #77377 /* ~As I knew you would be.~ [OH77377] */
  IF ~~ THEN DO ~AddJournalEntry(96132,INFO)
SetGlobal("OHD_ritual_postazothet","OH5120",1)
~ EXIT
END

IF ~  Global("OHD_ritual","OH5120",7)
~ THEN BEGIN 30 // from:
  SAY #77423 /* ~What—? Il-Khan? Treacherous half-orc, what is the meaning of this?~ [OH77423] */
  IF ~~ THEN DO ~SetGlobal("OHD_ritual","OH5120",8)
~ EXTERN ~DORNJ~ 786
END

IF ~~ THEN BEGIN 31 // from:
  SAY #77425 /* ~Fool! You would make Azothet of the Screaming Veils your tool?~ [OH77425] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #77428 /* ~I'll see you die a thousand deaths for this treachery!~ [OH77428] */
  IF ~~ THEN EXTERN ~DORNJ~ 787
END
