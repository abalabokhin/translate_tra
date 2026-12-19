// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BEDWIN25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BEDWIN25~

IF ~~ THEN BEGIN 0 // from:
  SAY #68153 /* ~Hmph! You know nothing of power, child. You possess the merest morsel of worth when compared to me.~ [EDWI2505] */
  IF ~~ THEN EXTERN ~BAERIE25~ 12
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68156 /* ~I agree to nothing.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 13
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68158 /* ~Child, your insights into my character are misguided. My "arrogance" comes not from my skill, but from the knowledge that I am simply better than you.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 14
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68166 /* ~Yes, and I always will be. Now, if you require the occasional pat on the head, I shall oblige, but you would do better to seek kinship with someone else.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("ExpBedwin1","LOCALS",0)~ THEN BEGIN 4 // from:
  SAY #68216 /* ~Eh... so, Cernd, as a champion of the natural elements of this world, you must also have knowledge of what is... unnatural?~ [EDWI2502] */
  IF ~~ THEN DO ~SetGlobal("ExpBedwin1","LOCALS",1)~ EXTERN ~BCERND25~ 17
END

IF ~~ THEN BEGIN 5 // from:
  SAY #68221 /* ~Of course, of course. A man of your standing has seen much in his career: confronted many a beast, foiled many a plot... encountered many a tome.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 18
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68226 /* ~My interest is purely sociable, certainly. Just banter betwixt friends. Casual interest.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #68233 /* ~Eh...~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #68234 /* ~Have you kept records?~ */
  IF ~~ THEN EXTERN ~BCERND25~ 19
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68235 /* ~(Monkeys... unworthy little monkeys, all of them.)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #68259 /* ~I care nothing for what you will have, fool, no matter how you gild your words. Be thankful for my scrutiny. Very few rivals outside the Red Wizards are worthy of it.~ [EDWI2506] */
  IF ~~ THEN EXTERN ~BANOME25~ 22
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68290 /* ~Yes, nothing like us at all. And certainly not growing more so every day. Hmmm...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68478 /* ~My mood is no concern of yours, child.~ [EDWI2508] */
  IF ~~ THEN EXTERN ~BIMOEN25~ 24
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68480 /* ~You go too far, girl! I hold none of you above me!~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 25
END

IF ~~ THEN BEGIN 14 // from:
  SAY #68482 /* ~Now that is just nonsense! All of it!~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 26
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68484 /* ~WHA—?! What... is it... NOW?!~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 27
END

IF ~~ THEN BEGIN 16 // from:
  SAY #68486 /* ~Now that was just... you are just being...~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 28
END

IF ~~ THEN BEGIN 17 // from:
  SAY #68488 /* ~*grumble* ...whelp... child... monkey-brained... how would you like your flaming death, you... grrrr...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68830 /* ~I do not like walking with the enemy. I can barely stand keeping my allies so close, and yet here I am consorting with you!~ [EDWI2510] */
  IF ~~ THEN EXTERN ~BSAREV25~ 35
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68832 /* ~Is it? You were no more content as a lowly member of the team than I.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 37
END

IF ~~ THEN BEGIN 20 // from:
  SAY #68872 /* ~Well, I suppose I should be grateful to be included. I look forward to being a part of your next defeat.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 43
END

IF ~InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
Global("ExpBedwin2","LOCALS",0)~ THEN BEGIN 21 // from:
  SAY #68877 /* ~I believe, Viconia, that I have gained a greater respect for your, ah... intensity through the course of our journeys.~ [EDWI2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBedwin2","LOCALS",1)~ EXTERN ~BVICON25~ 9
END

IF ~~ THEN BEGIN 22 // from:
  SAY #68883 /* ~Eh...~ */
  IF ~~ THEN EXTERN ~BVICON25~ 10
END

IF ~~ THEN BEGIN 23 // from:
  SAY #68890 /* ~Would someone get this bile-soaked freak away from me? ~ [EDWI2509] */
  IF ~~ THEN EXTERN ~BKORGA25~ 45
END

IF ~~ THEN BEGIN 24 // from:
  SAY #68893 /* ~I do not fault the need for frontline offense, but I fail to see why you find it necessary to sink a blade to your elbows.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 47
END

IF ~~ THEN BEGIN 25 // from:
  SAY #68902 /* ~You shall see a great improvement in my disposition when I have left this petty business behind.~ [EDWI2507] */
  IF ~~ THEN EXTERN ~BHAERD25~ 47
END

IF ~~ THEN BEGIN 26 // from:
  SAY #68904 /* ~You assume my death to be inevitable, but perhaps I think beyond those terms. Mortality seems escapable by others, so why not me?~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 48
END

IF ~~ THEN BEGIN 27 // from:
  SAY #68911 /* ~Eh... no.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 49
END

IF ~~ THEN BEGIN 28 // from:
  SAY #68920 /* ~For a bard, I doubt you are much fun at parties.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
Global("ExpBedwin3","LOCALS",0)~ THEN BEGIN 29 // from:
  SAY #68958 /* ~Out with it, gnome! I see that you are fabricating another of your fanciful lies as you look at me!~ [EDWI2504] */
  IF ~~ THEN DO ~SetGlobal("ExpBedwin3","LOCALS",1)~ EXTERN ~BJAN25~ 84
END

IF ~~ THEN BEGIN 30 // from:
  SAY #68977 /* ~Ah, and I suppose he had a comical disfigurement, or his mind fell a few coppers short of a silver, or that his tremendous odor kept the stars afloat, or some other thinly disguised failing told ONLY to demean me in the eyes of others!~ */
  IF ~~ THEN EXTERN ~BJAN25~ 85
END

IF ~~ THEN BEGIN 31 // from:
  SAY #68979 /* ~*sigh* Go away, gnome. Go away.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #68982 /* ~It is nothing. I was just musing on the role of heritage in determining vocation.~ [EDWI2511] */
  IF ~~ THEN EXTERN ~BVALYG25~ 35
END

IF ~~ THEN BEGIN 33 // from:
  SAY #68987 /* ~And you certainly make a fine whatever-you-are, but it is a shame. Even your casual movements suggest some training as a child...~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 36
END

IF ~~ THEN BEGIN 34 // from:
  SAY #68994 /* ~Yes. Yes, of course I am.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #69879 /* ~Well, it would seem the leader of our little group has impregnated the impressionable circus child. (And here I thought she was merely getting chubby without the ringmaster's whip to keep her in shape.)~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 155
  IF ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)~ THEN EXTERN ~BJAN25~ 95
  IF ~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)~ THEN EXTERN ~BANOME25~ 62
  IF ~InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)~ THEN EXTERN ~BKELDO25~ 55
END

IF ~~ THEN BEGIN 36 // from:
  SAY #70154 /* ~Must we constantly be treated to such examples of your exhibitionism?! Bah! (Hurrrm... not that I wouldn't take his place if I could...)~ */
  IF ~~ THEN EXTERN ~BVICON25~ 154
END

IF ~  IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Rasaad")
CombatCounter(0)
See("Rasaad")
!AreaType(DUNGEON)
Global("OHR_edwin25","GLOBAL",0)
~ THEN BEGIN 37 // from:
  SAY #101917 /* ~Monk! Your tattoos. Are enchantments inked into their design?~ */
  IF ~~ THEN DO ~SetGlobal("OHR_edwin25","GLOBAL",1)
~ EXTERN ~BRASAA25~ 12
END

IF ~~ THEN BEGIN 38 // from:
  SAY #101919 /* ~I have been working on a theory, a method of inscribing magic into one's skin. A permanent enhancement. I require a test subject. It will not hurt. (Much, anyway.)~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 13
END

IF ~~ THEN BEGIN 39 // from:
  SAY #101921 /* ~If I had, I wouldn't need a test subject, would I? Hold still...~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 14
END

IF ~~ THEN BEGIN 40 // from:
  SAY #101923 /* ~Blast!~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #101924 /* ~(Well, perhaps it's for the best. He might not have like the quickened aging. Or the variegated skin color...)~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Dorn")
IfValidForPartyDialogue("Edwin")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
OR(2)
Global("OHD_urgothoz_patron","GLOBAL",1)
Global("OHD_azothet_patron","GLOBAL",1)
Global("OHD_edwin25_1","GLOBAL",0)
~ THEN BEGIN 42 // from:
  SAY #102021 /* ~You there! Blackguard. I have a word of advice.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_edwin25_1","GLOBAL",1)
~ EXTERN ~BDORN25~ 25
END

IF ~~ THEN BEGIN 43 // from:
  SAY #102023 /* ~Disgraced? You ungrateful imbecile, I am trying to provide you with valuable aid!~ */
  IF ~~ THEN EXTERN ~BDORN25~ 26
END

IF ~~ THEN BEGIN 44 // from:
  SAY #102025 /* ~We Red Wizards have more experience with the denizens of the Hells than most. You have seen what can happen when a demon gets bored. Consider carefully to what you pledge allegiance—and what you surrender in exchange.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 27
END

IF ~~ THEN BEGIN 45 // from:
  SAY #102027 /* ~I hope when Ur-Gothoz finally wearies of your antics I am around to watch you burn.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 28
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.1
  SAY #102028 /* ~I hope when your antics finally start to bore Azothet I am around to watch you burn.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 28
END

IF ~  IfValidForPartyDialogue("Dorn")
IfValidForPartyDialogue("Edwin")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
Global("OHD_urgothoz_patron","GLOBAL",0)
Global("OHD_azothet_patron","GLOBAL",0)
Global("OHD_edwin25_2","GLOBAL",0)
~ THEN BEGIN 47 // from:
  SAY #102030 /* ~You made the correct decision ridding yourself of Ur-Gothoz's influence, Il-Khan. You do not want to be the object of a demon—or devil's—ire.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_edwin25_2","GLOBAL",1)
~ EXTERN ~BDORN25~ 29
END

IF ~~ THEN BEGIN 48 // from:
  SAY #102032 /* ~My opinion is worth more than all of these miscreants put together. None of them have labored in the chains of true slavery. Freedom is paramount.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 30
END

IF ~~ THEN BEGIN 49 // from:
  SAY #102034 /* ~For Edwin Odesseiron, freedom is worth ANY cost.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #102160 /* ~But—~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 15
END

IF ~~ THEN BEGIN 51 // from:
  SAY #102162 /* ~By the gods, vampire, you—~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 16
END

IF ~~ THEN BEGIN 52 // from:
  SAY #102164 /* ~Five minutes! That is all I ask! Five minutes!~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 17
END

IF ~~ THEN BEGIN 53 // from:
  SAY #102166 /* ~(Cursed undead banshee, can she not see what advancements I could make with that cloak?! Bah!)~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #102167 /* ~(Maybe I could just take a sample... a corner, perhaps? Hmmm...)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #101828 /* ~Your bluster might be amusing were it not so pathetic.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 61
END

IF ~~ THEN BEGIN 56 // from:
  SAY #101830 /* ~You say I should not try your patience? Do not try MINE, freak. I could end your miserable existence in the blink of an eye.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 62
END

IF ~~ THEN BEGIN 57 // from:
  SAY #101833 /* ~You're still here because <CHARNAME> wishes it. Pray that does not change.~ */
  IF ~~ THEN EXIT
END
