// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : WISH25.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WISH25~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #35374 /* ~Standing before you is a djinni of immense power, the air thick with electricity around it. It regards you coolly. "Greetings to you, spellweaver. Are you ready to begin negotiations?"~ */
  IF ~~ THEN REPLY #35387 /* ~I am ready.~ */ GOTO 7
  IF ~~ THEN REPLY #35388 /* ~Negotiations? What do you mean?~ */ GOTO 3
  IF ~  CombatCounterGT(0)
~ THEN REPLY #35389 /* ~I don't have time to negotiate in the middle of combat!~ */ GOTO 2
  IF ~~ THEN REPLY #35390 /* ~No, I have changed my mind. Return to whence you came.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3 2.2 6.2
  SAY #35375 /* ~The djinni grins widely, winking at you. "Perhaps the wisest of courses, spellweaver. Very well... it shall be as you wish."~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 6.0
  SAY #35376 /* ~The being pauses a moment, surprised, before chuckling with amusement. "We are between moments here, spellcaster. Time has no bearing on you and me while we speak; have no worry."~ */
  IF ~~ THEN REPLY #35391 /* ~Then explain to me what you meant by negotiations.~ */ GOTO 3
  IF ~~ THEN REPLY #35392 /* ~Then let us begin.~ */ GOTO 7
  IF ~~ THEN REPLY #35393 /* ~Never mind. Return to where you came from, djinni.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.0
  SAY #35377 /* ~"The spell you have cast is an attempt to temporarily control vast cosmic power. It is unstable and therefore only truly useful in combat events... unless you have years to devote to the formulation of your wish, of course."~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #35378 /* ~"It is that formulation that requires negotiation." The djinni pulls a quill and a paper scroll from the air, grinning. "Since you do not have years to waste, you will attempt to describe to me what you desire from your wish."~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #35379 /* ~"And I," here the djinni looks pleased, "will use my vast intelligence to distort your purpose as I please. Don't feel bad... the forces at work here are such that it is not often that one gets what one truly hopes for."~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #35380 /* ~"But you can certainly try. The wise often do well... and you spellweavers are often quite wise, yes?" It taps its quill thoughtfully on its head. "Do you wish to begin, then?"~ */
  IF ~  CombatCounterGT(0)
~ THEN REPLY #35394 /* ~But we don't have time to do all this in the middle of combat!~ */ GOTO 2
  IF ~~ THEN REPLY #35395 /* ~Yes, let's begin.~ */ GOTO 7
  IF ~~ THEN REPLY #35396 /* ~No, I have changed my mind. Return to whence you came.~ */ GOTO 1
END

IF ~~ THEN BEGIN 7 // from: 0.0 2.1 6.1
  SAY #35381 /* ~The djinni nods. "As you say." Quickly, the two of you begin negotiating a complex contract. The djinni is tricky, carefully attempting to twist your meaning with words, legal phrases, and clauses that you can barely understand...~ */
  IF ~  CheckStatGT(LastTalkedToBy,17,WIS)
~ THEN DO ~SetupWish(4,1)
~ GOTO 8
  IF ~  CheckStatGT(LastTalkedToBy,14,WIS)
CheckStatLT(LastTalkedToBy,18,WIS)
~ THEN DO ~SetupWish(3,1)
~ GOTO 9
  IF ~  CheckStatGT(LastTalkedToBy,9,WIS)
CheckStatLT(LastTalkedToBy,15,WIS)
~ THEN DO ~SetupWish(2,1)
~ GOTO 10
  IF ~  CheckStatLT(LastTalkedToBy,10,WIS)
~ THEN DO ~SetupWish(1,1)
~ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #35382 /* ~Fortunately, you are quick to catch on. Before long, you begin tricking the djinni's phrasings yourself, leaving it quite frustrated. You still doubt you'll get what you want, but chances are the djinni won't be able to trick you.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #35383 /* ~You are wise enough to keep pace with the djinni, preventing the being from taking total advantage of you. Still... the contract is hard to understand, and you wonder at the end result.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #35384 /* ~Throughout the process, the djinni continues to baffle you... and you are not even sure if your desired wish will be similar to your original premise. At best, you stall the worst of the clauses.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 7.3
  SAY #35385 /* ~Your lack of wisdom leaves you at a complete disadvantage. Throughout the writing of the contract, the djinni all but bullies you mentally into a position of watching him all but write the complex document on his own... there are few objections you can make.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 8.0 9.0 10.0 11.0
  SAY #35386 /* ~The contract complete, the djinni dons a pair of spectacles and looks it over with an arched brow. "Very well, spellcaster. I can interpret the items listed here in the following ways. Choose carefully which you would prefer."~ */
  IF ~  Global("WishPower01","GLOBAL",1)
~ THEN REPLY #35397 /* ~Breach on everyone in the area, including the party.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish26",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower02","GLOBAL",1)
~ THEN REPLY #35398 /* ~Blow all people, including party members, away from the caster.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish27",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower03","GLOBAL",1)
~ THEN REPLY #35399 /* ~Heal everyone, party members and enemies included.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish28",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower04","GLOBAL",1)
~ THEN REPLY #35400 /* ~Temporarily set Strength to 18 for everyone in the area, including enemies.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish29",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower05","GLOBAL",1)
~ THEN REPLY #35401 /* ~Miscast magic on everyone in the area, including party members.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish30",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower06","GLOBAL",1)
~ THEN REPLY #35402 /* ~Magic resistance on everyone in the area, including enemies.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish31",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower07","GLOBAL",1)
~ THEN REPLY #35403 /* ~Abi-Dalzim's horrid wilting on everyone in the area, including the party.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish32",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower08","GLOBAL",1)
~ THEN REPLY #35404 /* ~Everyone in the area, both party members and enemies, become intoxicated.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish33",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower09","GLOBAL",1)
~ THEN REPLY #35405 /* ~Incur bad luck on everyone in the area, including party members.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish34",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower10","GLOBAL",1)
~ THEN REPLY #35406 /* ~Silence on everyone in the area, including party members.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish35",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower11","GLOBAL",1)
~ THEN REPLY #35407 /* ~Haste everyone in the area, including enemies.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish36",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower12","GLOBAL",1)
~ THEN REPLY #35408 /* ~Improved haste on all party members.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish37",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower13","GLOBAL",1)
~ THEN REPLY #35409 /* ~Breach on all enemies in the area.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish38",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower14","GLOBAL",1)
~ THEN REPLY #35410 /* ~Restoration on all party members.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish46",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower15","GLOBAL",1)
~ THEN REPLY #35411 /* ~Raise all party members' characteristics to 25 for 4 rounds.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish08",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower16","GLOBAL",1)
~ THEN REPLY #35412 /* ~Resurrection on all dead party members.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish10",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  False()
Global("WishPower17","GLOBAL",1)
~ THEN REPLY #35413 /* ~All party members gain the temporary ability Greater Deathblow.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish11",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  False()
Global("WishPower18","GLOBAL",1)
~ THEN REPLY #35414 /* ~All party members gain the temporary ability Hardiness.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish12",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower19","GLOBAL",1)
~ THEN REPLY #35415 /* ~Create a random wand in the caster's inventory.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish14",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower20","GLOBAL",1)
~ THEN REPLY #35416 /* ~Create a random potion in the caster's inventory.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish13",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower21","GLOBAL",1)
~ THEN REPLY #35417 /* ~Make it as if the entire party has just rested a full night and rememorized all their spells.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("SpWish16",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower22","GLOBAL",1)
~ THEN REPLY #35418 /* ~Cast a double-length time stop and improved alacrity on the caster.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish17",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower23","GLOBAL",1)
~ THEN REPLY #35419 /* ~Heal all enemies in the area.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish39",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower24","GLOBAL",1)
~ THEN REPLY #35420 /* ~Improved haste on all enemies in the area.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish40",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower25","GLOBAL",1)
~ THEN REPLY #35421 /* ~Summon an extra hostile monster into the area.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish18",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower26","GLOBAL",1)
~ THEN REPLY #35422 /* ~Level drain two levels from each party member.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish19",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower27","GLOBAL",1)
~ THEN REPLY #35423 /* ~Temporarily remove half of the caster's HP.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish20",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower28","GLOBAL",1)
~ THEN REPLY #35424 /* ~Temporarily remove 15% of all party members' HPs.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish21",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower29","GLOBAL",1)
~ THEN REPLY #35425 /* ~Caster loses all memorized spells.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish22",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower30","GLOBAL",1)
~ THEN REPLY #35426 /* ~Party loses 10,000 gp.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish23",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower31","GLOBAL",1)
~ THEN REPLY #35427 /* ~Bring a "meteor swarm" down upon the caster.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish24",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower32","GLOBAL",1)
~ THEN REPLY #35428 /* ~Temporarily reduce the Strength of all party members to 3.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish41",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower33","GLOBAL",1)
~ THEN REPLY #35429 /* ~Temporarily reduce the Wisdom of all party members to 3.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish42",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower34","GLOBAL",1)
~ THEN REPLY #35430 /* ~Temporarily reduce the Constitution of all party members to 3.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish43",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower35","GLOBAL",1)
~ THEN REPLY #35431 /* ~Temporarily reduce the Dexterity of all party members to 3.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish44",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower36","GLOBAL",1)
~ THEN REPLY #35432 /* ~Temporarily reduce the Intelligence of all party members to 3.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish45",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
  IF ~  Global("WishPower37","GLOBAL",1)
~ THEN REPLY #35433 /* ~Slow the entire party.~ */ DO ~ActionOverride(LastTalkedToBy,ForceSpellRES("spwish25",Myself))
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END
