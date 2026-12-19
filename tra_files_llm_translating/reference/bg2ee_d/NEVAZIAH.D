// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NEVAZIAH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NEVAZIAH~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #33212 /* ~Haaaaaa... it... it cannot be! Have... the cowled ones... come for me...? Have I been... found out... after so long?~ */
  IF ~~ THEN REPLY #33213 /* ~Cowled ones? What are you talking about?~ */ GOTO 1
  IF ~~ THEN REPLY #33270 /* ~I am no Cowled Wizard, if that is what you are concerned about.~ */ GOTO 3
  IF ~~ THEN REPLY #33215 /* ~That is correct! You have been found out!~ */ GOTO 4
  IF ~~ THEN REPLY #33216 /* ~Hmm... excuse me, maybe I should be going now.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0 23.0
  SAY #33219 /* ~I... I escaped to this place... fled with my pupils... before the Cowled Ones could take me... prisoner. We... we took what books we could.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #33220 /* ~It was... it was so long ago. How... long now? I... I cannot remember. Are you... hunting for the Cowled Ones? Have you... come to... destroy me?~ */
  IF ~CheckStatGT(Player1,13,42)~ THEN REPLY #33222 /* ~I am not hunting for the Cowled Wizards, and I mean you no harm, lich.~ */ GOTO 6
  IF ~CheckStatLT(Player1,14,42)~ THEN REPLY #33223 /* ~No, I am no hunter for the Cowled Wizards!~ */ GOTO 8
  IF ~~ THEN REPLY #33224 /* ~You're a lich! Why should I not destroy you?!~ */ GOTO 6
  IF ~~ THEN REPLY #33226 /* ~I'll destroy you if I don't get what I want, lich.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.1 23.1
  SAY #33228 /* ~You... you are not of the Cowled Ones? That is... that is good. They... found me out... my pupils and I... practicing the arts... without their permission. We... we fled... so long ago...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 0.2 23.2 23.3
  SAY #33231 /* ~Noooo! NOOOO! Not... not after so long! I... I will fight you!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3
  SAY #33234 /* ~Do... do not disturb me, then... and... and tell my... pupils... that I must... must speak to them now. They... I... have not spoken to them... it seems like it has been... so looonnnng...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0 2.2 2.3
  SAY #33237 /* ~Lich? Lich? Is... is this what I am? No... no... was I dying? I was... dying so long ago... I used the... magic to save myself. Just as... as I have used it... to save my pupils...~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #33241 /* ~How... how long have my pupils... and I... been below? Do the... wizards still... hunt me? Is the... name of... Nevaziah still spoken in the world above?~ */
  IF ~~ THEN REPLY #33242 /* ~I have never heard of you.~ */ GOTO 9
  IF ~~ THEN REPLY #33243 /* ~No, I don't think they remember you any longer.~ */ GOTO 9
  IF ~~ THEN REPLY #33244 /* ~Yes, I am sure they still hunt you.~ */ GOTO 13
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #33245 /* ~I... I do not believe you! You... you lie! You... you hunt me... and I must defend myself! After... after all this time... nooooo!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0 7.1
  SAY #33249 /* ~I... I have been forgotten? The name of... Nevaziah... Keeper of Wisdom... has been lost to the sands of time? It... it is as if I have been... in a dream...~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 13.0
  SAY #33250 /* ~My... my duty... is long gone. I... I am dead, am I not? And... and all my pupils... as well. Oh... how long has it been? Hiding... hiding... in fear... for centuries!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #33251 /* ~Thank you... for opening my eyes. The Keepers never came... to collect the wisdom... my pupils and I... have saved. They... they are long dead.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #33254 /* ~And... so, too... must the wisdom be destroyed. Tell me, then... why have you come? What... what is it that... you have come to this place for?~ */
  IF ~True()~ THEN GOTO 20
  IF ~InParty("Korgan")
Range("Korgan",30)
!StateCheck("Korgan",STATE_SLEEPING)
!PartyHasItem("book89")~ THEN EXTERN ~KORGANJ~ 33
  IF ~InParty("Edwin")
Range("Edwin",30)
!StateCheck("Edwin",STATE_SLEEPING)~ THEN EXTERN ~EDWINJ~ 33
END

IF ~~ THEN BEGIN 13 // from: 7.2
  SAY #33255 /* ~The memories... of the Cowled Ones... has always been long. But... but how long? I have... hidden in darkness... for years upon countless years, I think. And... and no one has come...~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 14 // from:
  SAY #33257 /* ~The... Nether Scroll? I... I have this... most sacred scroll... here with me. It is... most dangerous wisdom. Others must be... protected from it... lest they be destroyed.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #33258 /* ~I... I have used its power... sparingly... but... perhaps not sparingly enough. What... what makes you think... wizard... that you are strong enough for it? It... it must be destroyed... with the other knowledge...~ */
  IF ~~ THEN EXTERN ~EDWINJ~ 34
END

IF ~~ THEN BEGIN 16 // from:
  SAY #33260 /* ~It is... it is you who... are the fool... wizard! I... I am the Keeper of Wisdom... and I say... you shall not have it!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #33262 /* ~The Book of... Kaza? Yes... yes, I remember... this wisdom. One of... my pupils... has it nearby.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #33263 /* ~Is... is he dead? I... remember an accident... with fire. I... remember wrapping him in many... bandages... and I used power to... to restore him. I... I believe so...~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #33264 /* ~Go... go to my pupil... in the chamber nearby. He... he has your Book of Kaza. Take... take the wisdom from this place... and the rest... the rest shall be destroyed...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 12.0
  SAY #33265 /* ~If it is... treasure... that you seek... then do so quickly. My pupils... and I... will leave this world... a final time... very shortly. Treat what... wisdom... remains behind... with great care.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #33266 /* ~My... my thanks... to you. My... long... long... wait is... over...~ */
  IF ~~ THEN DO ~SetGlobalTimer("DestroyCtrypt","GLOBAL",300)~ EXIT
END

IF ~True()~ THEN BEGIN 22 // from:
  SAY #33267 /* ~Haaaa... are you... are you one of my pupils? Come to... speak to me... after so long? No... no... I see that you... are not.~ */
  IF ~OR(3)
!InParty("Edwin")
!Range("Edwin",30)
StateCheck("Edwin",STATE_SLEEPING)~ THEN EXIT
  IF ~InParty("Edwin")
Range("Edwin",30)
!StateCheck("Edwin",STATE_SLEEPING)~ THEN EXTERN ~EDWINJ~ 33
END

IF ~~ THEN BEGIN 23 // from:
  SAY #33268 /* ~Are you... the Cowled Ones, then? Have you... finally found me... after so many long, long... years... centuries... of hunting? Have you... come to destroy me?~ */
  IF ~~ THEN REPLY #33269 /* ~The Cowled Ones? What are you talking about?~ */ GOTO 1
  IF ~~ THEN REPLY #33271 /* ~I am no Cowled Wizard, if that is what you are concerned about.~ */ GOTO 3
  IF ~~ THEN REPLY #33272 /* ~That is correct! You have been found out!~ */ GOTO 4
  IF ~~ THEN REPLY #33273 /* ~Um... perhaps I'll just be going again.~ */ GOTO 4
END
