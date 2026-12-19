// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BNALIA25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BNALIA25~

IF ~~ THEN BEGIN 0 // from:
  SAY #68190 /* ~Just because I don't feel the need to express every thought that crosses my mind, this is supposed to mean something is wrong?~ [NALI2510] */
  IF ~~ THEN EXTERN ~BAERIE25~ 20
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68192 /* ~I've got a lot on my mind, Aerie. I'm not the same girl desperate to save her castle. I'm an archmage now... I could have handled those trolls myself now if I needed to.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 21
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68194 /* ~When you have the power to disintegrate someone with little thought, it means you have to be more careful, Aerie. You should know this just as well as I.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 22
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68196 /* ~I do care. Whining about how things should be better will not improve things. Attaining the power to make real change might, however. But enough... we've things to do.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("ExpBNalia1","LOCALS",0)~ THEN BEGIN 4 // from:
  SAY #68560 /* ~I have a philosophical question for you, Cernd. If you're willing, that is.~ [NALI2502] */
  IF ~~ THEN DO ~SetGlobal("ExpBNalia1","LOCALS",1)~ EXTERN ~BCERND25~ 39
END

IF ~~ THEN BEGIN 5 // from:
  SAY #68563 /* ~Don't worry... this is your territory. I was simply wondering on your own feelings about <CHARNAME>'s place in the balance.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 40
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68566 /* ~And? What are your conclusions? Does <CHARNAME> threaten the balance or not?~ */
  IF ~Alignment(Player1,MASK_EVIL)~ THEN EXTERN ~BCERND25~ 41
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN EXTERN ~BCERND25~ 42
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68571 /* ~I've a few thoughts on the matter, but I choose to keep them to myself for now.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 45
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68573 /* ~I mean no offense, Cernd. Thank you for your insight, however.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68744 /* ~I don't know. Perhaps. If I do, though, things will have to be different.~ [NALI2511] */
  IF ~~ THEN EXTERN ~BIMOEN25~ 77
END

IF ~~ THEN BEGIN 10 // from:
  SAY #68746 /* ~There'd be changes in the laws and taxation... and some real alterations to the system of land ownership. There's a base inequality amongst people that I can begin to address in my land.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 78
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68748 /* ~Making changes in my father's duchy wouldn't be enough. I'd have to get onto the Council of Six as well... although that plan is a bit more complicated.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 79
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68750 /* ~I'm an archmage, Imoen... just like you. The Roenalls won't stop me from doing what I know is right. And I could always join the Cowled Wizards... how many of them are as powerful as I?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 80
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68754 /* ~Nonsense. It's called growing up. I have a responsibility as a noblewoman and a mage both, and eventually, I will have to live up to them.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #68908 /* ~Jan, I'm really not in the mood for any silliness. We're here for a purpose.~ [NALI2513] */
  IF ~~ THEN EXTERN ~BJAN25~ 73
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68913 /* ~*sigh* Why not just call it "The Adventures of <CHARNAME>" or something like that? I'm no writer, Jan. I probably can't help you.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 74
END

IF ~~ THEN BEGIN 16 // from:
  SAY #68915 /* ~Yes, fine. Use that.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 75
END

IF ~~ THEN BEGIN 17 // from:
  SAY #68917 /* ~*giggle* You're incorrigible, Jan.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 76
END

IF ~InParty("HaerDalis")
See("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
Global("ExpBNalia2","LOCALS",0)~ THEN BEGIN 18 // from:
  SAY #68956 /* ~Haer'Dalis, you are a playwright... maybe you can answer something for me.~ [NALI2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBNalia2","LOCALS",1)~ EXTERN ~BHAERD25~ 50
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68957 /* ~Why is it that so many of the great tragedies have royalty as their central characters, but the great comedies focus on the common people?~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 51
END

IF ~~ THEN BEGIN 20 // from:
  SAY #68959 /* ~Maybe it's because most playwrights are common folk, at least in the class structure sense. Maybe they resent the abuses of the rich and powerful and see their art as a way to symbolically destroy the upper class.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 52
END

IF ~~ THEN BEGIN 21 // from:
  SAY #68965 /* ~But shouldn't art be more than an escape? Can it not also be an instrument of social and political change? Isn't that more valuable than mere escapism?~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 53
END

IF ~~ THEN BEGIN 22 // from:
  SAY #68968 /* ~True enough, I suppose. Very well, we shall leave this conversation for now. Just as well... we are lagging behind the others.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
Global("ExpBNalia3","LOCALS",0)~ THEN BEGIN 23 // from:
  SAY #68998 /* ~Keldorn, tell me—you've served in the Order for a very long time. Do you still truly believe that what they do is relevant? That it's worthwhile?~ [NALI2504] */
  IF ~~ THEN DO ~SetGlobal("ExpBNalia3","LOCALS",1)~ EXTERN ~BKELDO25~ 47
END

IF ~~ THEN BEGIN 24 // from:
  SAY #69001 /* ~It... just seems so pointless to me. I don't mean to offend, but it seems no matter how much evil gets vanquished, there is still so much horror in the world. It doesn't get better.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 48
END

IF ~~ THEN BEGIN 25 // from:
  SAY #69004 /* ~And some of the worst acts are committed by those people who aren't even considered evil. Nobles and clergy, for instance... gross injustices against people who don't even know any better.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 49
END

IF ~~ THEN BEGIN 26 // from:
  SAY #69007 /* ~I... I suppose. It just seems hopeless sometimes. Like nothing will ever change.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 50
END

IF ~~ THEN BEGIN 27 // from:
  SAY #69009 /* ~Th-thank you, Keldorn. I think I needed to hear that.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Valygar")
See("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
Global("ExpBNalia4","LOCALS",0)~ THEN BEGIN 28 // from:
  SAY #69043 /* ~I feel your steely gaze upon my neck, Valygar. Does my presence still anger you so much?~ [NALI2505] */
  IF ~~ THEN DO ~SetGlobal("ExpBNalia4","LOCALS",1)~ EXTERN ~BVALYG25~ 53
END

IF ~~ THEN BEGIN 29 // from:
  SAY #69049 /* ~I thought you had learned to set your unfounded prejudices against mages aside, Valygar. I am sorry to see I was wrong.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 54
END

IF ~~ THEN BEGIN 30 // from:
  SAY #69052 /* ~I know who and what I am, Valygar. Magic cannot change that. And I refuse to spend my entire life "constantly on guard" against this corruption you feel is so inevitable.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 55
END

IF ~~ THEN BEGIN 31 // from:
  SAY #69055 /* ~And if you see signs of this corruption in me? What then, Valygar?~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 56
END

IF ~InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("ExpBNalia5","LOCALS",0)~ THEN BEGIN 32 // from:
  SAY #69128 /* ~Ow! What was that for, Mazzy? Why did you bump me?~ [NALI2506] */
  IF ~~ THEN DO ~SetGlobal("ExpBNalia5","LOCALS",1)~ EXTERN ~BMAZZY25~ 61
END

IF ~~ THEN BEGIN 33 // from:
  SAY #69129 /* ~Why do you bring this up now, Jaheira? You have that tone in your voice again.~ [NALI2512] */
  IF ~~ THEN EXTERN ~BJAHEI25~ 10
END

IF ~~ THEN BEGIN 34 // from:
  SAY #69133 /* ~I was *not* daydreaming, Mazzy. I was considering several spell incantations... spells which might serve to save you someday, I might add.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 62
END

IF ~~ THEN BEGIN 35 // from:
  SAY #69132 /* ~Yes, you do. It's that "time for an unnecessary lecture" tone that means you are about to caution me on the use of the power I have earned.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 11
END

IF ~~ THEN BEGIN 36 // from:
  SAY #69135 /* ~Well, I believe that I would tell you I have found my true calling, that you should probably butt out, and that I would really prefer you to refrain from calling me "little Nalia."~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 12
END

IF ~~ THEN BEGIN 37 // from:
  SAY #69137 /* ~There is *plenty* of difference. I am no longer the dreamy, pathetic girl that could barely put together a cantrip. I'm an archmage!~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 63
END

IF ~~ THEN BEGIN 38 // from:
  SAY #69139 /* ~It takes a lot of work! I have to be careful with spells of this magnitude!~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 64
END

IF ~~ THEN BEGIN 39 // from:
  SAY #69141 /* ~I... I *wish*...~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 65
END

IF ~~ THEN BEGIN 40 // from:
  SAY #69144 /* ~Yes, that would be the gist of it.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 13
END

IF ~~ THEN BEGIN 41 // from:
  SAY #69146 /* ~I suppose you're right. You're a good friend, Mazzy.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 42 // from:
  SAY #69148 /* ~You... what? Thank you, Jaheira.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
Global("ExpBNalia6","LOCALS",0)~ THEN BEGIN 43 // from:
  SAY #69151 /* ~Aerie? Do you remember anything about your home?~ [NALI2507] */
  IF ~~ THEN DO ~SetGlobal("ExpBNalia6","LOCALS",1)~ EXTERN ~BAERIE25~ 78
END

IF ~~ THEN BEGIN 44 // from:
  SAY #69154 /* ~Do you ever intend to go back there?~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 80
END

IF ~~ THEN BEGIN 45 // from:
  SAY #69156 /* ~There's no reason you couldn't, Aerie. You're a powerful mage and cleric both. Finding it would be no trouble now, and you deserve their respect, wings or no wings.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 81
END

IF ~~ THEN BEGIN 46 // from:
  SAY #69158 /* ~You could make them accept you. It isn't right. You've been through so much...~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 82
END

IF ~~ THEN BEGIN 47 // from:
  SAY #69160 /* ~I wouldn't feel the same way... but then, it's not my home. As long as you're happy, Aerie.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Global("ExpBNalia7","LOCALS",0)~ THEN BEGIN 48 // from:
  SAY #69169 /* ~Keep your eyes off me, Sarevok. I don't know what you are, but I don't want you near me.~ [NALI2508] */
  IF ~~ THEN DO ~SetGlobal("ExpBNalia7","LOCALS",1)~ EXTERN ~BSAREV25~ 68
END

IF ~~ THEN BEGIN 49 // from:
  SAY #69171 /* ~I know that you're not truly alive, and not undead. You're flesh, but not truly alive no matter what <CHARNAME> did to you. So keep away.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 69
END

IF ~~ THEN BEGIN 50 // from:
  SAY #69176 /* ~What do you mean?~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 70
END

IF ~~ THEN BEGIN 51 // from:
  SAY #69180 /* ~That's not true! I... I'm a good person!~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 71
END

IF ~~ THEN BEGIN 52 // from:
  SAY #69182 /* ~It... it isn't like that. Results aren't everything.~ */
  IF ~Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~BSAREV25~ 73
  IF ~!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~BSAREV25~ 72
END

IF ~~ THEN BEGIN 53 // from:
  SAY #69185 /* ~You can't fool me. I know what it's called, and I know where your path ends! So stop trying to play mind games with me!~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 74
END

IF ~InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
Global("ExpBNalia8","LOCALS",0)~ THEN BEGIN 54 // from:
  SAY #69227 /* ~Minsc, I wanted to take a moment to say something to you.~ [NALI2509] */
  IF ~~ THEN DO ~SetGlobal("ExpBNalia8","LOCALS",1)~ EXTERN ~BMINSC25~ 34
END

IF ~~ THEN BEGIN 55 // from:
  SAY #69229 /* ~Eh, yes. Well, I just wanted to say that your unwavering fight for goodness has been a great influence on me.~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 35
END

IF ~~ THEN BEGIN 56 // from:
  SAY #69231 /* ~What?~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 36
END

IF ~~ THEN BEGIN 57 // from:
  SAY #69233 /* ~Well, no, I just wanted you to know that I'm thankful for your example... perhaps excluding the hamster part of it.~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 37
END

IF ~~ THEN BEGIN 58 // from:
  SAY #69858 /* ~This is so exciting! Here, let me help. I have a little experience with childbirth... though not much.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 155
  IF ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)~ THEN EXTERN ~BJAN25~ 95
  IF ~InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)~ THEN EXTERN ~BKELDO25~ 55
  IF ~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)~ THEN EXTERN ~BANOME25~ 62
  IF ~InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)~ THEN EXTERN ~BVICON25~ 71
  IF ~InParty("Edwin")
See("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)~ THEN EXTERN ~BEDWIN25~ 35
END

IF ~~ THEN BEGIN 59 // from:
  SAY #101973 /* ~I've always been good with a needle—one of the few skills Aunt Delcia managed to successfully impart, much to her chagrin.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 38
END

IF ~~ THEN BEGIN 60 // from:
  SAY #101975 /* ~Do not sound so surprised. Sewing relaxes me. It keeps the hands busy while letting the mind work. It's really not all that hard, once you get the basics down. The rest is just practice.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 39
END

IF ~~ THEN BEGIN 61 // from:
  SAY #101977 /* ~Here and there, Rasaad. Here and there.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 62 // from:
  SAY #102227 /* ~What do you want?~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 44
END

IF ~~ THEN BEGIN 63 // from:
  SAY #102229 /* ~I can do without your advice, thank you.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 45
END

IF ~~ THEN BEGIN 64 // from:
  SAY #88621 /* ~Oh, good. I pride myself on my tolerance, but I'd not have been able to take much more.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~BJAN25~ 98
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY25~ 77
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDORN25~ 70
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~BVALYG25~ 66
  IF ~  IfValidForPartyDialogue("SAREVOK")
~ THEN EXTERN ~BSAREV25~ 170
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~BHAERD25~ 72
  IF ~  IfValidForPartyDialogue("CERND")
~ THEN EXTERN ~BCERND25~ 60
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN EXTERN ~BKELDO25~ 60
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~BANOME25~ 152
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~BAERIE25~ 174
END

IF ~~ THEN BEGIN 65 // from:
  SAY #88822 /* ~You mean about what happened in the Hidden Refuge? ~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 25
END

IF ~~ THEN BEGIN 66 // from:
  SAY #88824 /* ~I know. You can blame me too: I was presumptuous to bring it up. ~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 26
END

IF ~~ THEN BEGIN 67 // from:
  SAY #88826 /* ~So your ideals were shaken after all.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 27
END

IF ~~ THEN BEGIN 68 // from:
  SAY #88828 /* ~If it's any comfort, I feel the same way. Maybe we could share. We could become old women together and live on ideal soup.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 28
END

IF ~~ THEN BEGIN 69 // from:
  SAY #88830 /* ~Every day.~ */
  IF ~~ THEN EXIT
END
