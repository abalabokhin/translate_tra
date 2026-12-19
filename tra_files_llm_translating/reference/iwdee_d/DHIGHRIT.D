// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHIGHRIT.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHIGHRIT~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1324 /* ~Welcome to our gathering, my friend. Would you care for a bite to eat? We were just beginning our dinnertime prayer...~ */
  IF ~~ THEN REPLY #1325 /* ~Sure! There's nothing I like more than a quick bite of Kuldahar villager.~ */ DO ~SetGlobal("Yuanti_Inferno","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #1326 /* ~You monsters! How dare you commit this heinous act?~ */ DO ~SetGlobal("Yuanti_Inferno","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #1327 /* ~Eat up; I don't care. However, if you could take some time before eating to hand over the Heartstone Gem, I'd appreciate it.~ */ DO ~SetGlobal("Yuanti_Inferno","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #1328 /* ~No thanks. I was just leaving, really.~ */ DO ~SetGlobal("Yuanti_Inferno","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1329 /* ~Blessed Sseth, face of Sch'theraqpasstt, thank you for blessing us with the arrival of bountiful sacks of meat, warm and full of precious wine.~ */
  IF ~~ THEN REPLY #1330 /* ~Heh. I was just... uh... you know... kidding about the... thing and the uh... stuff...~ */ GOTO 5
  IF ~~ THEN REPLY #1331 /* ~Enough of your words, vile monster! I will listen to your mockery no more.~ */ GOTO 5
  IF ~~ THEN REPLY #1332 /* ~I think it's time for me to go.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1333 /* ~We *dare* because we do not *fear*. Our god is strong and powerful, his handmaiden is as swift and terrible as lightning. The power of our clan has been waning for thousands of years. Our moon is waxing now, and it is as red as the blood of your weak and feeble kin, my friend.~ */
  IF ~~ THEN REPLY #1334 /* ~That certainly *sounds* impressive... but do you have the guts to back it up?~ */ GOTO 5
  IF ~~ THEN REPLY #1335 /* ~I've listened to enough of your madness. I won't let you harm another innocent.~ */ GOTO 5
  IF ~~ THEN REPLY #1336 /* ~Please don't devour me. Just let me leave.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1337 /* ~My friend, even if I were in possession of that item, I would not give it to you. It is a tool of our leader, Yxunomei. Revel in the glory of your death! The ritual of your kind's destruction marks the setting of your sun and the rising of Sseth's black star.~ */
  IF ~~ THEN REPLY #1339 /* ~Everyone has to have a dream, I suppose. Too bad you're about to wake up with my fist in your scaly face.~ */ GOTO 5
  IF ~~ THEN REPLY #1338 /* ~You will do no such thing. I will not let you continue with this insanity any longer.~ */ GOTO 5
  IF ~~ THEN REPLY #1341 /* ~Look... I don't care about your plans. Just let me continue on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.2 2.2 3.2
  SAY #1342 /* ~Oh no, my friend! Not until you have felt the warm, tight embrace of our lord Sseth! Come closer... closer...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0 1.1 2.0 2.1 3.0 3.1
  SAY #1343 /* ~Do you require a demonstration of our power, my friends? I will grant you one right now, and it will be as bold and terrifying as any dark dream you have ever slept through. For the terrible majesty of Sseth!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
