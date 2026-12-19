// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WINSKI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WINSKI~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #10851 /* ~Minor Spell Turning
(Abjuration)

Level: 5
Range: 0
Duration: 3 rounds/level
Casting Time: 5
Area of Effect: The caster
Saving Throw: None

This spell is similar to the 7th-level Spell Turning, which causes the spells cast against the wizard to rebound upon the original caster. This affects a total of 4 spell levels—including spells cast from scrolls and innate spell-like abilities—but excludes the following: area effects that are not centered directly upon the wizard, as well as area effects that are stationary, such as Cloudkill and Stinking Cloud. As long as the spell is cast directly at the wizard, it will be reflected back upon the caster. This spell will only affect up to 4th-level spells, but as long as there are levels remaining, a spell will be reflected. For example, if there is only 1 level left and a 3rd-level spell is cast at the wizard, the spell will be reflected while canceling the Spell Turning.

This spell will not protect the caster from Dispel Magic, but will not be dispelled by Dispel Magic either.~ */
  IF ~~ THEN REPLY #10852 /* ~Certainly. Have you everything you need?~ */ GOTO 1
  IF ~~ THEN REPLY #10853 /* ~Actually, Keldorn, I've been thinking... The quest for Imoen is my own, and I have no right to force it upon a good friend against his will... You need to be here with your family.~ */ GOTO 2
  IF ~~ THEN REPLY #10854 /* ~Only the brightest, most upstanding knights of all the Holy Orders are granted the privilege of membership.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.1 3.0
  SAY #10855 /* ~So *this* is the guild house of the infamous Most Noble Order of the Radiant Heart, is it?~ [NALIA58] */
  IF ~~ THEN REPLY #10856 /* ~Paralyzation Ray~ */ GOTO 4
  IF ~~ THEN REPLY #10858 /* ~Humbly, ma'am, yes.~ */ GOTO 5
  IF ~~ THEN REPLY #10859 /* ~And the Order pays for your estate?~ */ GOTO 2
  IF ~~ THEN REPLY #10861 /* ~Minor Spell Deflection~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.2 3.1
  SAY #10857 /* ~Such as yourself, Keldorn?~ */
  IF ~~ THEN REPLY #10862 /* ~Minor Spell Deflection
(Abjuration)

Level: 3
Range: 0
Duration: 3 rounds/level
Casting Time: 3
Area of Effect: The caster
Saving Throw: None

This spell is similar to the 6th-level spell Spell Deflection, which causes the spells cast against the wizard to be absorbed and consumed. This spell affects a total of 4 spell levels, including spells cast from scrolls and innate spell-like abilities, but excludes the following: area effects that are not centered directly upon the wizard, as well as area effects that are stationary, such as Cloudkill and Stinking Cloud. As long as the spell is cast directly at the wizard, it will be absorbed. This spell will only affect up to 7th-level spells, but if it tries to absorb a spell that goes over its limit, the spell will fail and the spell deflection will be canceled. For example, if there is only 1 level left and a 3rd-level spell is cast at the wizard, the spell will be absorbed while canceling the Spell Deflection.~ */ GOTO 3
  IF ~~ THEN REPLY #10863 /* ~And yet these halls and all your sacred vows are reserved only for us humans... Believe what lies you wish, Keldorn, but it shan't make them any truer.~ */ GOTO 1
  IF ~~ THEN REPLY #10868 /* ~Who are you that you've been bound in this flask?~ */ GOTO 4
  IF ~~ THEN REPLY #10871 /* ~Spell Turning~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.3 2.0
  SAY #10860 /* ~...unlike some who take it upon themselves to criticize, we were not born into wealth and luxury.~ */
  IF ~~ THEN REPLY #10865 /* ~When I was younger, I used to sing a little song that would make the brothers laugh... how did it go now, I wonder?~ */ GOTO 1
  IF ~~ THEN REPLY #10866 /* ~A question to you, Keldorn: Do good knights ever find cause to sing bawdy songs and tell ribald tales around a campfire, or is dourness an inarguable tenet of the Order?~ [YOSHIM55] */ GOTO 2
  IF ~~ THEN REPLY #10869 /* ~I'm not sure that I understand what is going on here. Did you come out of this bottle?~ */ GOTO 4
  IF ~~ THEN REPLY #10872 /* ~Spell Turning
(Abjuration)

Level: 7
Range: 0
Duration: 3 rounds/level
Casting Time: 7
Area of Effect: The caster
Saving Throw: None

This powerful Abjuration spell causes the spells cast against the wizard to rebound upon the original caster. This affects a total of 12 spell levels—including spells cast from scrolls and innate spell-like abilities—but excludes the following: area effects that are not centered directly upon the wizard, as well as area effects that are stationary, such as Cloudkill and Stinking Cloud. As long as the spell is cast directly at the wizard, it will be reflected back upon the caster as long as there are levels remaining. For example, if there is only 1 level left and a 3rd-level spell is cast at the wizard, the spell will be reflected while canceling the Spell Turning. This spell will not protect the caster from Dispel Magic, but it will not be dispelled by Dispel Magic either.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.2 3.2
  SAY #10867 /* ~I am bound. What do—who are you? Ah, I see... the master is gone, and you've managed to get yourselves in trouble.~ [OGREM01] */
  IF ~~ THEN JOURNAL #11661 /* ~Getting inside the asylum

Now that I have the wardstone to enter the asylum, Sime has left to send a message to Aran Linvail. She hopes that we can get some help from the Shadow Thieves now that the way into the asylum is clear.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.3 3.3
  SAY #10870 /* ~You would be the proverbial djinni in a bottle?~ */
  IF ~~ THEN JOURNAL #11661 /* ~Getting inside the asylum

Now that I have the wardstone to enter the asylum, Sime has left to send a message to Aran Linvail. She hopes that we can get some help from the Shadow Thieves now that the way into the asylum is clear.~ */ EXIT
END
