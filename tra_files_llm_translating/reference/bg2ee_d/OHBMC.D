// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHBMC.DLG
// source   : data/BlackPits.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHBMC~

IF ~  AreaCheck("OH9000")
~ THEN BEGIN 0 // from: 1.5 2.5 3.5 4.5 5.5
  SAY #74282 /* ~You have come for a reason. Out with it.~ [SILVER14] */
  IF ~  GlobalGT("OHB_TIER","GLOBAL",0)
~ THEN REPLY #74283 /* ~I would not have expected the likes of you.~ [SILVER12] */ GOTO 1
  IF ~  GlobalGT("OHB_TIER","GLOBAL",1)
~ THEN REPLY #74284 /* ~You are welcome in my sight.~ [SILVER11] */ GOTO 2
  IF ~  GlobalGT("OHB_TIER","GLOBAL",2)
~ THEN REPLY #74285 /* ~Flail of Ages +2~ */ GOTO 3
  IF ~  GlobalGT("OHB_TIER","GLOBAL",3)
~ THEN REPLY #74286 /* ~Yoshimo's Katana +1~ */ GOTO 4
  IF ~  GlobalGT("OHB_TIER","GLOBAL",4)
~ THEN REPLY #74287 /* ~Flaming Long Sword +1~ */ GOTO 5
  IF ~~ THEN REPLY #74288 /* ~Fist +1~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #74289 /* ~Fist +2~ */
  IF ~~ THEN REPLY #74290 /* ~Fist +3~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_101","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",100)
~ THEN REPLY #74291 /* ~COPY~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_102","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",101)
~ THEN REPLY #74292 /* ~Note copied.~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_103","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",102)
~ THEN REPLY #74293 /* ~Mage~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_104","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",103)
~ THEN REPLY #74294 /* ~Anyone~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_105","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #74295 /* ~Important Events~ */ GOTO 0
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #74296 /* ~shadowdancer~ */
  IF ~~ THEN REPLY #74297 /* ~Shadowdancer~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_201","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",200)
~ THEN REPLY #74298 /* ~SHADOWDANCER: Shadowdancers can harness the power of magic to increase their stealth abilities. Enigmatic and dangerous, these uniquely skilled Thieves are able to blend seamlessly into the shadows in ways that a normal Thief cannot, striking without warning—sometimes with supernatural speed.

Advantages:
– +10% bonus to Hide In Shadows and Move Silently.
– Hide In Plain Sight: A Shadowdancer may hide in shadows even while being observed.
– May cast Shadowstep once per day. Gains one use at level 5 and an additional use every 5 levels thereafter.

SHADOWSTEP: Step into the Shadow Plane and move for 7 seconds while others are frozen in time. The Shadowdancer cannot attack or cast spells while in the Shadow Plane.

– Slippery Mind: +1 bonus to Saving Throws.

Disadvantages:
– Alignment restricted to any non-lawful.
– -1 to backstab multiplier compared to an unkitted Thief:
  Level 1-4: x1 (no multiplier)
  Level 5-8: x2
  Level 9-12: x3
  Level 13+: x4
– May only distribute 20 skill points per level (30 at level 1) among thieving skills.
– May not use the Set Snare ability.

Prime Requisites For Dual-Classing: Strength, Dexterity, Charisma~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_202","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",201)
~ THEN REPLY #74299 /* ~dwarven defender~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_203","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",202)
~ THEN REPLY #74300 /* ~Dwarven Defender~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_204","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",203)
~ THEN REPLY #74301 /* ~DWARVEN DEFENDER: The Dwarven Defender is a formidable warrior that is reputed to be worth two soldiers of any other race. Trained extensively in the art of dwarven warfare, a handful of these stout fighters can render a defensive line all but unbreakable. 

Advantages:
– May use Defensive Stance once per day. Gains one use at level 1, one use at level 4, and an additional use every 4 levels thereafter.

DEFENSIVE STANCE: For 1 turn, the Dwarven Defender gains +50% resistance to all forms of physical damage, a +2 bonus to Saving Throws, and a 50% movement rate penalty.

– Gains 5% resistance to crushing, slashing, piercing, and missile damage every 5 levels to a maximum of 20% at level 20.
– Hit Die: d12

Disadvantages:
– Race restricted to dwarf.
– May not exceed High Mastery (four slots) in axes and war hammers.
– May not exceed Specialization (two slots) in any other weapon.~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_205","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #74295 /* ~Important Events~ */ GOTO 0
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #74302 /* ~dragon disciple~ */
  IF ~~ THEN REPLY #74297 /* ~Shadowdancer~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_301","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",300)
~ THEN REPLY #74297 /* ~Shadowdancer~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_302","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",301)
~ THEN REPLY #74298 /* ~SHADOWDANCER: Shadowdancers can harness the power of magic to increase their stealth abilities. Enigmatic and dangerous, these uniquely skilled Thieves are able to blend seamlessly into the shadows in ways that a normal Thief cannot, striking without warning—sometimes with supernatural speed.

Advantages:
– +10% bonus to Hide In Shadows and Move Silently.
– Hide In Plain Sight: A Shadowdancer may hide in shadows even while being observed.
– May cast Shadowstep once per day. Gains one use at level 5 and an additional use every 5 levels thereafter.

SHADOWSTEP: Step into the Shadow Plane and move for 7 seconds while others are frozen in time. The Shadowdancer cannot attack or cast spells while in the Shadow Plane.

– Slippery Mind: +1 bonus to Saving Throws.

Disadvantages:
– Alignment restricted to any non-lawful.
– -1 to backstab multiplier compared to an unkitted Thief:
  Level 1-4: x1 (no multiplier)
  Level 5-8: x2
  Level 9-12: x3
  Level 13+: x4
– May only distribute 20 skill points per level (30 at level 1) among thieving skills.
– May not use the Set Snare ability.

Prime Requisites For Dual-Classing: Strength, Dexterity, Charisma~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_303","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",302)
~ THEN REPLY #74299 /* ~dwarven defender~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_304","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",303)
~ THEN REPLY #74300 /* ~Dwarven Defender~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_305","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #74295 /* ~Important Events~ */ GOTO 0
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #74303 /* ~Dragon Disciple~ */
  IF ~~ THEN REPLY #74297 /* ~Shadowdancer~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_401","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",400)
~ THEN REPLY #74298 /* ~SHADOWDANCER: Shadowdancers can harness the power of magic to increase their stealth abilities. Enigmatic and dangerous, these uniquely skilled Thieves are able to blend seamlessly into the shadows in ways that a normal Thief cannot, striking without warning—sometimes with supernatural speed.

Advantages:
– +10% bonus to Hide In Shadows and Move Silently.
– Hide In Plain Sight: A Shadowdancer may hide in shadows even while being observed.
– May cast Shadowstep once per day. Gains one use at level 5 and an additional use every 5 levels thereafter.

SHADOWSTEP: Step into the Shadow Plane and move for 7 seconds while others are frozen in time. The Shadowdancer cannot attack or cast spells while in the Shadow Plane.

– Slippery Mind: +1 bonus to Saving Throws.

Disadvantages:
– Alignment restricted to any non-lawful.
– -1 to backstab multiplier compared to an unkitted Thief:
  Level 1-4: x1 (no multiplier)
  Level 5-8: x2
  Level 9-12: x3
  Level 13+: x4
– May only distribute 20 skill points per level (30 at level 1) among thieving skills.
– May not use the Set Snare ability.

Prime Requisites For Dual-Classing: Strength, Dexterity, Charisma~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_402","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",401)
~ THEN REPLY #74299 /* ~dwarven defender~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_403","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",402)
~ THEN REPLY #74300 /* ~Dwarven Defender~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_404","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",403)
~ THEN REPLY #74301 /* ~DWARVEN DEFENDER: The Dwarven Defender is a formidable warrior that is reputed to be worth two soldiers of any other race. Trained extensively in the art of dwarven warfare, a handful of these stout fighters can render a defensive line all but unbreakable. 

Advantages:
– May use Defensive Stance once per day. Gains one use at level 1, one use at level 4, and an additional use every 4 levels thereafter.

DEFENSIVE STANCE: For 1 turn, the Dwarven Defender gains +50% resistance to all forms of physical damage, a +2 bonus to Saving Throws, and a 50% movement rate penalty.

– Gains 5% resistance to crushing, slashing, piercing, and missile damage every 5 levels to a maximum of 20% at level 20.
– Hit Die: d12

Disadvantages:
– Race restricted to dwarf.
– May not exceed High Mastery (four slots) in axes and war hammers.
– May not exceed Specialization (two slots) in any other weapon.~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_405","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #74295 /* ~Important Events~ */ GOTO 0
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #74304 /* ~DRAGON DISCIPLE: Dragon Disciples are powerful Sorcerers with dragons' blood somewhere in their lineage. Their natural magical talents bring out their draconic heritage, allowing them to cast powerful magical spells and exhibit dragon-like abilities.

Advantages:
– 1st level: +1 bonus to AC.
– 3rd level: May use Breath Weapon once per day.

BREATH WEAPON: The Dragon Disciple breathes a gout of flame up to 30 ft. long, inflicting 3d8 points of fire damage on all creatures caught within the 140-degree cone.

– 4th level: Gains 25% innate Fire Resistance.
– 5th level: +1 bonus to AC and Constitution.
– 6th level: Breath Weapon damage increases to 4d8.
– 8th level: Innate Fire Resistance rises to 50%.
– 9th level: Breath Weapon damage increases to 5d8.
– 10th level: +1 bonus to AC.
– 12th level: Breath Weapon damage increases to 6d8.
– 12th level: Innate Fire Resistance rises to 75%.
– 15th level: Breath Weapon damage increases to 7d8.
– 15th level: +1 bonus to AC and Constitution.
– 16th level: Innate Fire Resistance rises to 100%.
– 18th level: Breath Weapon damage increases to 8d8.
– 20th level: +1 bonus to AC.
– Hit Die: d6

Disadvantages:
– May cast one fewer spell per level per day.~ */
  IF ~~ THEN REPLY #74297 /* ~Shadowdancer~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_501","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",500)
~ THEN REPLY #74298 /* ~SHADOWDANCER: Shadowdancers can harness the power of magic to increase their stealth abilities. Enigmatic and dangerous, these uniquely skilled Thieves are able to blend seamlessly into the shadows in ways that a normal Thief cannot, striking without warning—sometimes with supernatural speed.

Advantages:
– +10% bonus to Hide In Shadows and Move Silently.
– Hide In Plain Sight: A Shadowdancer may hide in shadows even while being observed.
– May cast Shadowstep once per day. Gains one use at level 5 and an additional use every 5 levels thereafter.

SHADOWSTEP: Step into the Shadow Plane and move for 7 seconds while others are frozen in time. The Shadowdancer cannot attack or cast spells while in the Shadow Plane.

– Slippery Mind: +1 bonus to Saving Throws.

Disadvantages:
– Alignment restricted to any non-lawful.
– -1 to backstab multiplier compared to an unkitted Thief:
  Level 1-4: x1 (no multiplier)
  Level 5-8: x2
  Level 9-12: x3
  Level 13+: x4
– May only distribute 20 skill points per level (30 at level 1) among thieving skills.
– May not use the Set Snare ability.

Prime Requisites For Dual-Classing: Strength, Dexterity, Charisma~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_502","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",501)
~ THEN REPLY #74299 /* ~dwarven defender~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_503","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",502)
~ THEN REPLY #74300 /* ~Dwarven Defender~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_504","GLOBAL",1)
~ EXIT
  IF ~  GlobalGT("LAST_BATTLE","GLOBAL",503)
~ THEN REPLY #74301 /* ~DWARVEN DEFENDER: The Dwarven Defender is a formidable warrior that is reputed to be worth two soldiers of any other race. Trained extensively in the art of dwarven warfare, a handful of these stout fighters can render a defensive line all but unbreakable. 

Advantages:
– May use Defensive Stance once per day. Gains one use at level 1, one use at level 4, and an additional use every 4 levels thereafter.

DEFENSIVE STANCE: For 1 turn, the Dwarven Defender gains +50% resistance to all forms of physical damage, a +2 bonus to Saving Throws, and a 50% movement rate penalty.

– Gains 5% resistance to crushing, slashing, piercing, and missile damage every 5 levels to a maximum of 20% at level 20.
– Hit Die: d12

Disadvantages:
– Race restricted to dwarf.
– May not exceed High Mastery (four slots) in axes and war hammers.
– May not exceed Specialization (two slots) in any other weapon.~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",1)
SetGlobal("OHB_505","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #74295 /* ~Important Events~ */ GOTO 0
END

IF ~  Global("START_BATTLE","GLOBAL",2)
Global("OHB_101","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #74305 /* ~dark moon monk~ */
  IF ~~ THEN REPLY #74306 /* ~Dark Moon Monk~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF ~  Global("START_BATTLE","GLOBAL",2)
Global("OHB_102","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #74307 /* ~DARK MOON MONK: The Order of the Dark Moon is a secretive monastic order that follows the teachings of the dark goddess Shar. Monks of the Dark Moon use physical prowess, dark magic, and many different forms of deception to mask their activities and strike with deadly precision.

Advantages:
– +10% to Detect Illusion.
– May invest points into the Detect Illusion skill.
– May use the Frozen Fist ability once per day. Gains one use at level 1 and an additional use every 4 levels thereafter.

FROZEN FIST: When this ability is activated, the Dark Moon Monk's fists are wreathed in a frosty shell. For 1 turn, the Dark Moon Monk's unarmed attacks deal an additional 2 points of cold damage on each successful hit.

– 1st level: May cast Blindness once per day.
– 3rd level: May cast Blur once per day.
– 7th level: May cast Vampiric Touch once per day.
– 11th level: May cast Mirror Image once per day.

Disadvantages:
– Alignment restricted to lawful evil.
– May not use the Lay On Hands ability.
– May not use the Stunning Blow ability.~ */
  IF ~~ THEN REPLY #74306 /* ~Dark Moon Monk~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF ~  Global("START_BATTLE","GLOBAL",2)
Global("OHB_103","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #74308 /* ~sun soul monk~ */
  IF ~~ THEN REPLY #74306 /* ~Dark Moon Monk~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF ~  Global("START_BATTLE","GLOBAL",2)
Global("OHB_104","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #74309 /* ~Sun Soul Monk~ */
  IF ~~ THEN REPLY #74306 /* ~Dark Moon Monk~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF ~  Global("START_BATTLE","GLOBAL",2)
Global("OHB_105","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #74310 /* ~SUN SOUL MONK: Sun Soul Monks were once worshippers of Amaunator in the time of the Netheril, but today their worship is divided between Lathander, Selûne, and Sune. Sun Soul Monks adhere strictly to the law, using their martial arts and magical abilities to drive out darkness and corruption wherever they find it.

Advantages:
– 2nd level: May cast Sun Soulray once per day.

SUN SOULRAY: The Sun Soul Monk projects a blast of light from <PRO_HISHER> open palm, dealing 1d8 fire damage for every 2 caster levels (up to a maximum of 5d8 damage) to a single target. Undead creatures take an additional 6 points of damage.

– 5th level: May cast Flaming Fists once per day.

FLAMING FISTS: The Sun Soul Monk channels <PRO_HISHER> inner light into <PRO_HISHER> unarmed attacks, turning <PRO_HISHER> fists into flaming weapons that deal an additional 2d6 fire damage per hit for the next round. The duration increases to 2 rounds at level 9, 3 rounds at level 12, 4 rounds at level 15, and 5 rounds at level 25. This special ability automatically modifies normal attacks; no weapon-switching needs to be done.

– 6th level: Gains an additional use of Sun Soulray.
– 8th level: May cast Greater Sun once per day.

GREATER SUN: The Sun Soul Monk wreathes <PRO_HIMHER>self in flames that act as a Fireshield (Red), granting the Monk 50% Fire Resistance and protecting <PRO_HIMHER> from attacks made within a 5-ft. radius. An opponent that hits the Monk with any weapons or spells within this radius suffers 1d8+2 points of fire damage.

– 10th level: Gains an additional use of Sun Soulray.
– 13th level: May cast Sun Soulbeam once per day.

SUN SOULBEAM: The Sun Soul Monk emits a dazzling burst of light that strikes at all other creatures within a 15-ft. radius. The Sun Soulbeam does not automatically hit all targets, but makes a melee attack using the Monk's current THAC0 (+3 to hit vs. undead). Struck creatures suffer 9d6 points of damage (9d6+3 if undead), unless they save vs. Spell for half. In addition, all creatures except the Monk must save vs. Spell or be blinded for 2 hours.

– 15th level: Gains an additional use of Sun Soulray.

Disadvantages:
– Alignment restricted to lawful good.
– May not use Stunning Blow ability.
– May not use Quivering Palm ability.~ */
  IF ~~ THEN REPLY #74306 /* ~Dark Moon Monk~ */ DO ~SetGlobal("START_BATTLE","GLOBAL",3)
SetCutSceneLite(TRUE)
~ EXIT
END

IF ~  Global("BATTLE_COMPLETE","GLOBAL",2)
Global("OHB_101","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #74311 /* ~Defensive Stance~ */
  IF ~~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_101","GLOBAL",-1)
~ EXIT
  IF ~  GlobalLT("LAST_BATTLE","GLOBAL",101)
~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_101","GLOBAL",-1)
SetGlobal("LAST_BATTLE","GLOBAL",101)
~ EXIT
END

IF ~  Global("BATTLE_COMPLETE","GLOBAL",2)
Global("OHB_102","GLOBAL",2)
~ THEN BEGIN 12 // from:
  SAY #74312 /* ~Breath Weapon~ */
  IF ~~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_102","GLOBAL",-1)
~ EXIT
  IF ~  GlobalLT("LAST_BATTLE","GLOBAL",102)
~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_102","GLOBAL",-1)
SetGlobal("LAST_BATTLE","GLOBAL",102)
~ EXIT
END

IF ~  Global("BATTLE_COMPLETE","GLOBAL",2)
Global("OHB_103","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #74313 /* ~Sun Soulray~ */
  IF ~~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_103","GLOBAL",-1)
~ EXIT
  IF ~  GlobalLT("LAST_BATTLE","GLOBAL",103)
~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_103","GLOBAL",-1)
SetGlobal("LAST_BATTLE","GLOBAL",103)
~ EXIT
END

IF ~  Global("BATTLE_COMPLETE","GLOBAL",2)
Global("OHB_104","GLOBAL",2)
~ THEN BEGIN 14 // from:
  SAY #74314 /* ~Flaming Fists~ */
  IF ~~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_104","GLOBAL",-1)
~ EXIT
  IF ~  GlobalLT("LAST_BATTLE","GLOBAL",104)
~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_104","GLOBAL",-1)
SetGlobal("LAST_BATTLE","GLOBAL",103)
~ EXIT
END

IF ~  Global("BATTLE_COMPLETE","GLOBAL",2)
Global("OHB_105","GLOBAL",2)
~ THEN BEGIN 15 // from:
  SAY #74315 /* ~Greater Sun~ */
  IF ~~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_104","GLOBAL",-1)
~ EXIT
  IF ~  GlobalLT("LAST_BATTLE","GLOBAL",104)
~ THEN DO ~StartCutScene("CUTBPEX")
SetGlobal("OHB_104","GLOBAL",-1)
SetGlobal("LAST_BATTLE","GLOBAL",104)
~ EXIT
END
