// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICONIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICONIJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #14488 /* ~I am with friends, and I dislike your tone. Keep your suspicions and hatreds to yourself, s'lurppuk!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14537 /* ~Keep your shallow thoughts to yourself, elg'caress.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14979 /* ~You might find more to object over, human, if you were to find yourself repeatedly beaten, yes?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #15190 /* ~To expect more from Those Above would be to gravely insult Those Below, self vithen.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #15327 /* ~If you do not know what I am, iblith jalil, perhaps you should ask amongst the others who stare so openly at me, yes?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #22309 /* ~Mmmm... I might consider a coupling, lowly male, were you not so filthy and disease-ridden as to be far beneath my notice.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #22369 /* ~Would you consider it worse, rivvil, if I accidentally opened your face with a mace?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #22510 /* ~They are, lowly jaluk. But you will never have them proven for you, let me assure you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14718 /* ~You do not know the half of it, male.~ */
  IF ~~ THEN EXTERN ~SALVANAS~ 1
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14720 /* ~You do not interest me, male. And I doubt that you could withstand the force of drow passion.~ */
  IF ~~ THEN EXTERN ~SALVANAS~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #14722 /* ~Hmm... suddenly I am tempted. But no. Go away, male.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #18907 /* ~I have done nothing to you, slurr'puk. Begone before you make me angry.~ */
  IF ~~ THEN EXTERN ~BELMIN~ 4
END

IF ~~ THEN BEGIN 12 // from:
  SAY #18914 /* ~Oh, now you are simply making me blush, male! But take your petty hatred elsewhere.~ */
  IF ~~ THEN EXTERN ~BELMIN~ 5
END

IF ~~ THEN BEGIN 13 // from:
  SAY #25317 /* ~*hiss* Enough, human!~ */
  IF ~~ THEN EXTERN ~BELMIN~ 6
END

IF ~~ THEN BEGIN 14 // from:
  SAY #25465 /* ~I do not "bark," you gibbering fool. What do you know of me?~ */
  IF ~~ THEN EXTERN ~CELVAN~ 1
END

IF ~~ THEN BEGIN 15 // from:
  SAY #25612 /* ~I shall walk where I like, male. And watch your tone with me when you speak in my presence.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #25674 /* ~Is... is this a compliment? It seems I can no longer tell among your kind.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #25714 /* ~You can close your jaw and quit your blushing, elf. As much as the forbidden might enflame your desire, I have no interest in those who smell of fish entrails.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #25752 /* ~You humans are so quick to place blame, it makes me ill to my stomach.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #25798 /* ~Calm yourself, little one, and restore your senses to some form of order. I am no murderer. A killer, perhaps, when I must... although I doubt you would detect the difference.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from:
  SAY #27686 /* ~I'll walk where I like, rivvil... and you can take your petty racist slurs and throw them in the river for all I care!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #28443 /* ~Do not get yourself overexcited, rivvil. I have almost been charbroiled once by your sort this month.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #29520 /* ~Yes, that was I, rivvil... no thanks to your strange breed of law enforcement that you have in this city.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #29622 /* ~Yes, I know. I've had men crawl across shards of glass to lick the filth off my boot. But you surfacers give me too many other problems.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #30031 /* ~Believe me, rivvil... if the drow were here to rule, you would be well aware of it by now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #33651 /* ~We must help her. Spiders are the most perfect creatures.~ */
  IF ~~ THEN EXTERN ~SPPAIN~ 13
END

IF ~~ THEN BEGIN 26 // from:
  SAY #33653 /* ~It is my affair, mutt. Do not address me.~ */
  IF ~~ THEN EXTERN ~SPPAIN~ 14
END

IF ~~ THEN BEGIN 27 // from:
  SAY #38919 /* ~I agree. Only with self-determination will such rabble amount to anything, rivvil or no. It makes my stomach reel to see anything relying on the limited pity of others.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #38931 /* ~The very sentimentality of this place affronts me, <CHARNAME>. That any deity could not recognize the need for this pathetic rabble to care for themselves fills me with bile.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #39168 /* ~To witness bloodshed brings a rush to those who do not indulge themselves. They fatten their egos upon the sweat of their captives. A practice my own people enjoy far too much.~ */
  IF ~  !IfValidForPartyDialogue("Korgan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 39
END

IF ~~ THEN BEGIN 30 // from:
  SAY #39381 /* ~I see the desires of the flesh have their way even with you, <CHARNAME>. This is good to see. I was beginning to think your libido as barren as that of a northern monk's.~ */
  IF ~  !IfValidForPartyDialogue("Anomen")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 167
END

IF ~~ THEN BEGIN 31 // from:
  SAY #39400 /* ~Keep your disease-ridden women well away from <CHARNAME>, seller of flesh, before I flay the skin from your bones. This is your only warning, rivvil.~ */
  IF ~~ THEN DO ~SetGlobal("MadamUpset","GLOBAL",1)
~ EXTERN ~MADAM~ 17
END

IF ~~ THEN BEGIN 32 // from:
  SAY #39432 /* ~Hmmm... actually, dear woman, your husband is fondling another of your kind in the back rooms. A much younger member of your kind, rather...~ */
  IF ~~ THEN EXTERN ~TIANA~ 5
END

IF ~~ THEN BEGIN 33 // from:
  SAY #41462 /* ~Shar will not dispel the despair of these actors. There is no curse here, no magic. But I would be pleased to go through the motions for you if it eases the cries of these frail rivvin.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #47086 /* ~Home? I have no wish to return home, woman. If the priestesses of Lolth wish to come for me, they shall return me to the Underdark as a corpse and nothing more.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #47209 /* ~That is more of a question than you know, child. Suffice it to say that a tiny rivvil like yourself would not wish to meet more of my kind.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 36 // from:
  SAY #47313 /* ~I see the desires of the flesh have their way even with you, <CHARNAME>. This is good to see. I was beginning to think your libido as barren as that of a northern monk's.~ */
  IF ~  !IfValidForPartyDialogue("Anomen")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 173
END

IF ~~ THEN BEGIN 37 // from:
  SAY #47382 /* ~I would be careful with that sharp tone, rivvil, lest you lose the tongue that shapes it. Fortunately, I've no particular need of your slophouse and its stench of sweat.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #48518 /* ~<CHARNAME>, can this possibly be worth the endless trekking through slime and filth? I say we torture this Quallo for answers and then we leave this stench-ridden place for good!~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 43
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 40
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 96
END

IF ~~ THEN BEGIN 39 // from:
  SAY #48521 /* ~Do not think to jest with me, male, lest you lose your tongue.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 40 // from:
  SAY #48574 /* ~I have been at the tip of self-righteous justice before. If these human knights believe you have murdered their number, they will hunt you with more determination than they would even a drow.~ */
  IF ~  !IfValidForPartyDialogue("Yoshimo")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 44
END

IF ~~ THEN BEGIN 41 // from:
  SAY #48587 /* ~The foolish barbarian speaks like a dolt, but he has the right of it. We must pay a visit to this man who manipulates us like dolls, <CHARNAME>, and repay his insults in kind.~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Jan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 57
  IF ~  !IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 98
END

IF ~~ THEN BEGIN 42 // from:
  SAY #48641 /* ~You are as naive as you are foolish, girl. The beggar speaks excuses to indulge himself in wine, most likely, and little more. Even you should be able to figure such a thing out.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from:
  SAY #48644 /* ~Weakling male, relish your work. It is an honored position you have.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 44 // from:
  SAY #48650 /* ~This passing of our wealth to the poor is an affront to self-determinism, <CHARNAME>. These wretched fools would be far better off fending for themselves.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 45 // from:
  SAY #48681 /* ~Wretched rivvil! You should be on your knees, thanking us for saving your miserable hide! A hundred lashes at the end of your own whip might put some sense into your head, fool!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 46 // from:
  SAY #48719 /* ~Shar and your unsleeping god are often at odds, priest, but I seek no conflict here. I will be out of your worried sight before you begin a fit, so do not agitate yourself.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from:
  SAY #48747 /* ~Not interested in her, or not interested in women? I do so wonder, ranger, if even my charms could illicit a response on behalf of females everywhere...~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 50
END

IF ~~ THEN BEGIN 48 // from:
  SAY #48765 /* ~*sigh* So what else is new?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 49 // from:
  SAY #48779 /* ~Calm yourself, rivvil. I intend no harm to any of you unless you strike the first blow. Then things will get bloodier than you will like, I assure you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #48886 /* ~Tell me again why we are doing this thing, <CHARNAME>? We are going to wander down into the filthy sewers to find a man who has this thing? I say let the drunkard die.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Jan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 125
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 72
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 370
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 197
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 110
END

IF ~~ THEN BEGIN 51 // from:
  SAY #48953 /* ~Save your trickery of words, beggar. The weak are not deserving of charity. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #48957 /* ~Are we to reward the weak? Such a thing would not be tolerated under my leadership.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  AreaCheck("AR0502")
Global("EnteredTanner","AR0502",0)
~ THEN BEGIN 53 // from:
  SAY #48978 /* ~Carefully, <CHARNAME>... we enter the lair of a most foul beast. It is his nature, no doubt, to protect this place with traps... we should not be overhasty!~ */
  IF ~  Global("ToldInspector","GLOBAL",0)
~ THEN DO ~SetGlobal("EnteredTanner","AR0502",1)
~ EXIT
  IF ~  Global("ToldInspector","GLOBAL",1)
~ THEN DO ~SetGlobal("EnteredTanner","AR0502",1)
~ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.1
  SAY #48983 /* ~That foolish inspector who ran off... what was the rivvil's name? No matter. We shall find his useless carcass somewhere about, I would think.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #49207 /* ~Yes, the child had best learn the harshness of life early if it is to survive.~ */
  IF ~  !IfValidForPartyDialogue("JAHEIRA")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEIRAJ~ 382
END

IF ~~ THEN BEGIN 56 // from:
  SAY #49385 /* ~One might wonder what such a gathering would consider a traitor. The rivvil will likely be either a devil or a saint. Either way, let us track the cur down quickly, if this is what we must do.~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 83
END

IF ~~ THEN BEGIN 57 // from:
  SAY #49572 /* ~Do you truly wish to leave the task unfinished and unrewarded, <CHARNAME>? I had thought you in possession of a stronger stomach than this.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 58 // from:
  SAY #49617 /* ~Do you mean to tell me you do not know a drow when you see one? Hah! Think of me, then, as a nymph that has taken a tumble down a dirty chimney and you shall be happier by far.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 59 // from:
  SAY #49819 /* ~A waste of our time, it seems. The woman did not know of your thieving nature, <CHARNAME>, that was obvious... though she seemed to know much else.~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 90
END

IF ~~ THEN BEGIN 60 // from:
  SAY #49824 /* ~Is this a challenge, I wonder? Take the darker path, <CHARNAME>... show this creature you will not shrink from a deed that needs to be done.~ */
  IF ~  !IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~BODHI~ 131
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 100
END

IF ~~ THEN BEGIN 61 // from:
  SAY #49916 /* ~Hah! It has a delicious irony that is almost worth more than the gold, collecting this ransom. I find it encouraging to see such a backbone in you, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 62 // from:
  SAY #49934 /* ~You look distastefully weak, ss'inssrigg, like you have seen your own ghost. Are you well?~ */
  IF ~~ THEN REPLY #49935 /* ~Viconia! Stand back from me! I do not know if I can protect you from this!~ */ DO ~SetGlobal("EndangerLovedOne","GLOBAL",3)
~ GOTO 63
  IF ~~ THEN REPLY #49936 /* ~Be on your guard, Viconia. I am not sure of myself.~ */ DO ~SetGlobal("EndangerLovedOne","GLOBAL",3)
~ GOTO 63
  IF ~~ THEN REPLY #49937 /* ~Mind your business, drow, if you value your life! ~ */ DO ~SetGlobal("EndangerLovedOne","GLOBAL",3)
~ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0 62.1 62.2
  SAY #49938 /* ~Your lips move as a jester's, with no sound for me to hear. Do you mock me, <CHARNAME>? <CHARNAME>, do you hear me...? No!~ */
  IF ~~ THEN DO ~ActionOverride(Player1,ReallyForceSpell(Myself,SLAYER_CHANGE))
~ EXIT
END

IF ~~ THEN BEGIN 64 // from:
  SAY #49980 /* ~You... you would have struck me down where I stand... such power...~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #49981 /* ~<CHARNAME>, we will work to capitalize on this, but if you endanger me again, I shall have to bury you here. Let us hope it does not come to that.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 66 // from:
  SAY #49992 /* ~Calm yourself, rivvil. Or slice your own throat upon your knife, I truly do not care. The amount of hysteria your kind experiences by my mere presence is laughable.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from:
  SAY #50014 /* ~You look weak. Do not tell me you are withering already. I thought you stronger than that.~ */
  IF ~~ THEN REPLY #50015 /* ~It's nothing you have to worry about. I just lost my footing for a moment, that's all.~ */ GOTO 68
  IF ~~ THEN REPLY #50016 /* ~Thanks for the oh-so-heartfelt concern, Viconia. Remind me to dance on your grave. ~ */ GOTO 70
  IF ~~ THEN REPLY #50017 /* ~Strange... I just kind of felt like I wasn't in complete control for a moment there. ~ */ GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.0 67.2
  SAY #50020 /* ~I see. Strange that Imoen seemed to have weathered the ritual better than you. ~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #50021 /* ~Well, I should like some warning if the condition continues. We need strong leadership through the trials ahead, and if you are not up to it...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 70 // from: 67.1
  SAY #50022 /* ~I merely worry for the good of the group. I find it odd that Imoen weathered that ritual better than you. As I said, I thought you stronger than that.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 71 // from:
  SAY #50036 /* ~Must we run errands for this temple of fools, <CHARNAME>? If the rivvin of this city wish to worship an abomination and put out their eyes, what difference could it make to us?~ */
  IF ~  !IfValidForPartyDialogue("Jaheira")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 424
END

IF ~~ THEN BEGIN 72 // from:
  SAY #50075 /* ~Ah... an eye tyrant. We have great cities of beholders in the Underdark... they are intelligent creatures who make formidable foes. The drow do not contest them unless necessary.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #50076 /* ~I have heard that some few make their way to the surface to dominate the lesser races, as this one must have. What power it could possess without its eyes, however, I do not know.~ */
  IF ~~ THEN EXTERN ~GAAL~ 9
END

IF ~~ THEN BEGIN 74 // from:
  SAY #50096 /* ~Your weakness is betrayed by the quiver in your voice, rivvil! Your precious eye tyrant is so much dust, and you shall join him before the hour is through!~ */
  IF ~~ THEN DO ~Attack("Gaal")
~ EXIT
END

IF ~~ THEN BEGIN 75 // from:
  SAY #50126 /* ~A pathetic existence for a god indeed. Not forgotten enough to finally die. Perhaps one day such a fate will await dark Lolth... one can only hope.~ */
  IF ~~ THEN EXTERN ~RIFTG03~ 8
END

IF ~~ THEN BEGIN 76 // from:
  SAY #50172 /* ~I paid my dues when rivvin attempted to burn me at the stake, elg'caress. Ask me again to pay for the "privilege" of visiting your city, and you will forfeit your tongue.~ */
  IF ~~ THEN EXTERN ~CIVIL02~ 9
END

IF ~~ THEN BEGIN 77 // from:
  SAY #50234 /* ~I can answer that, guardsman. The rivvil approached us to ask directions and nothing else.~ */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 77.0
  SAY #50235 /* ~But I have a question. There was a helpless woman mobbed and nearly burnt at the stake near here not long ago. Where were you then? Tirelessly hunting beggars, I suppose?~ */
  IF ~~ THEN DO ~SetGlobal("viconiacharity","AR1000",1)
~ EXTERN ~GGUARD01~ 6
END

IF ~~ THEN BEGIN 79 // from:
  SAY #50247 /* ~Do not concern yourself. If I dislike the law in this city, it is because I know how some can be disregarded by it completely. The pathetic rivvil can rot in the Abyss for all I care.~ */
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 89
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 138
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERDAJ~ 91
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("HaerDalis")
~ THEN REPLY #50263 /* ~Err... if you say so.~ */ EXIT
END

IF ~~ THEN BEGIN 80 // from:
  SAY #50281 /* ~Lil waela lueth waela ragar brorna lueth wund nind, kyorlin elghinn! Sarn! Usstan uil Viconia!~ */
  IF ~~ THEN EXTERN ~UDDUER01~ 21
END

IF ~~ THEN BEGIN 81 // from:
  SAY #50290 /* ~You dare?!~ */
  IF ~~ THEN EXTERN ~UDDUER01~ 22
END

IF ~~ THEN BEGIN 82 // from:
  SAY #50378 /* ~Perhaps your innards should be ground into the ashes, rivvil... and we shall see how much you worry about your "property values," then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 83 // from:
  SAY #50421 /* ~Indeed. To survive is all that matters in the end. What good are such ideals if they do not serve you or make you stronger?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 84 // from:
  SAY #50442 /* ~Beware, noble one. It is my understanding that our ranger friend has no love for females. Ghouls, perhaps, but not females. I was rather considering coloring his leathers pink.~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 68
END

IF ~~ THEN BEGIN 85 // from:
  SAY #50443 /* ~Do it! Show me, Valygar, that you are indeed a man! Show me that you have what it takes to hold a female's attention!~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
SetLeavePartyDialogueFile()
SetGlobal("KickedOut","LOCALS",1)
~ EXTERN ~VALYGARJ~ 69
END

IF ~~ THEN BEGIN 86 // from:
  SAY #50630 /* ~Do not direct your wrath at me, fool! I am not your enemy here!~ */
  IF ~~ THEN EXTERN ~UDTRAP05~ 3
END

IF ~~ THEN BEGIN 87 // from:
  SAY #50641 /* ~Vith'ir! Such power I have not seen! <CHARNAME>, what manner of creature...~ */
  IF ~~ THEN GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #50642 /* ~A Bhaal aspect... a remnant of his avatar. That must be it. <CHARNAME>, you became a creature of pure murder.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 89 // from:
  SAY #50664 /* ~Now that we have released these lunatics, we had best hurry to direct them. Their madness may engulf us otherwise.~ */
  IF ~~ THEN DO ~SetGlobal("playerTalk","AR1515",2)
SetGlobal("AsylumPlot","GLOBAL",54)
StartCutSceneMode()
StartCutScene("Cut41m")
~ EXIT
END

IF ~~ THEN BEGIN 90 // from:
  SAY #50684 /* ~I shall take that as a compliment, human.~ */
  IF ~~ THEN EXTERN ~UDTRAP05~ 8
END

IF ~~ THEN BEGIN 91 // from:
  SAY #50805 /* ~I find it more surprising that you svirfneblin gnomes risk my anger by constantly pointing me out.~ */
  IF ~~ THEN EXTERN ~UDSVIR03~ 3
END

IF ~~ THEN BEGIN 92 // from:
  SAY #50948 /* ~I advise caution in this place. We are fortunate not to be taken hostage as foreigners and sold as slaves. If they mean for us to prove our place, we must serve the matrons utterly.~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #50949 /* ~Any misstep, no matter how slight, will draw the attention of the Spider Queen's watchers. And no doubt they are already curious about us... we do not need their scrutiny, yes?~ */
  IF ~~ THEN GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 93.0
  SAY #50950 /* ~Remember: absolute obedience to those of greater rank, especially the Handmaidens of Lolth and the matron mothers. To those of equal or lesser rank: no mercy.~ */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 95 // from: 94.0
  SAY #50951 /* ~Otherwise, take advantage of whatever favor is thrown your way. For ones such as us, it is the only way to achieve what you are not born to. No mercy. It is our way.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 96 // from:
  SAY #50992 /* ~Indignity after indignity. Get on with your safe alternative, Goldander.~ */
  IF ~~ THEN EXTERN ~UDSVIR03~ 18
END

IF WEIGHT #1 ~  Global("ViconiaCheckMad1","GLOBAL",1)
See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
OR(2)
Global("ViconiaRomanceActive","GLOBAL",1)
Global("ViconiaRomanceActive","GLOBAL",2)
Global("PhaereInnuendo","GLOBAL",1)
!Range("Phaere",6)
Global("ViconiaMad1","LOCALS",0)
~ THEN BEGIN 97 // from:
  SAY #51231 /* ~Are you mad? Just what are you planning with such overtures? You are nothing to such as she... a moment's distraction that costs her nothing and may cost you much!~ */
  IF ~~ THEN REPLY #51232 /* ~Are you jealous, Viconia?~ */ DO ~SetGlobal("ViconiaMad1","LOCALS",1)
~ GOTO 98
  IF ~~ THEN REPLY #51233 /* ~You seem to have quite a low opinion of my effect on women.~ */ DO ~SetGlobal("ViconiaMad1","LOCALS",1)
~ GOTO 99
  IF ~~ THEN REPLY #51234 /* ~It's just a ploy, Viconia... don't get yourself in a huff.~ */ DO ~SetGlobal("ViconiaMad1","LOCALS",1)
~ GOTO 100
  IF ~~ THEN REPLY #51238 /* ~Keep your opinions to yourself, Viconia. I'll do what I want.~ */ DO ~SetGlobal("ViconiaMad1","LOCALS",1)
~ GOTO 101
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #51244 /* ~Do not make me laugh. In this place, you toy with not only your own life by inviting such intimate scrutiny. Endanger us all, by all means, if you cannot resist the witch's flesh.~ */
  IF ~~ THEN REPLY #51245 /* ~Calm down... it's a ploy and nothing more.~ */ GOTO 100
  IF ~~ THEN REPLY #51246 /* ~I may do that. I'll do as I like, Viconia. Now drop it.~ */ GOTO 101
END

IF ~~ THEN BEGIN 99 // from: 97.1
  SAY #51247 /* ~Do not make me laugh, <CHARNAME>. You seem to forget that drow women see you as nothing more than a pathetic male. If this is some manner of ploy, I would suggest you reconsider.~ */
  IF ~~ THEN REPLY #51248 /* ~And if it is a ploy? What's wrong with that?~ */ GOTO 100
  IF ~~ THEN REPLY #51249 /* ~I'll do as I like, Viconia. Now drop it.~ */ GOTO 101
END

IF ~~ THEN BEGIN 100 // from: 97.2 98.0 99.0
  SAY #51250 /* ~Drow learn this game from an early age and play it far better than you could imagine. Avoid such contact with Phaere, I warn you... nothing but ill will come from it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 101 // from: 97.3 98.1 99.1
  SAY #51252 /* ~I see. Suddenly, I am nothing more than the nagging harpy. Very well, <CHARNAME>... you'll hear from me no more. Do as your pleasure dictates.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 102 // from:
  SAY #51460 /* ~You need not threaten me. Just see to the transformation.~ */
  IF ~~ THEN EXTERN ~UDSILVER~ 31
END

IF ~~ THEN BEGIN 103 // from:
  SAY #51997 /* ~Stand strong, <CHARNAME>. The drow cower before no one, least of all their own.~ */
  IF ~  Gender(Player1,MALE)
~ THEN GOTO 104
  IF ~  Gender(Player1,FEMALE)
~ THEN GOTO 105
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #51998 /* ~I will speak to this worm of a male. You there! We are from the city of Ched Nasad, and you will let us pass. We require rest and the services of your temples!~ */
  IF ~~ THEN EXTERN ~UDDOOR01~ 7
END

IF ~~ THEN BEGIN 105 // from: 103.1
  SAY #51999 /* ~Yours is the power here, <CHARNAME>. Females are the dominant leaders. Act accordingly.~ */
  IF ~~ THEN EXTERN ~UDDOOR01~ 0
END

IF WEIGHT #2 ~  Global("ViconiaCheckMad2","GLOBAL",1)
See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
OR(2)
Global("ViconiaRomanceActive","GLOBAL",1)
Global("ViconiaRomanceActive","GLOBAL",2)
Global("PhaereInnuendo","GLOBAL",2)
!Range("Phaere",6)
Global("ViconiaMad2","LOCALS",0)
~ THEN BEGIN 106 // from:
  SAY #52233 /* ~It seems that you cannot resist the spell that female drow cast, <CHARNAME>. I find it quite amusing, actually. Did she force you into the act, or did you go willingly?~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaMad2","LOCALS",1)
~ GOTO 107
END

IF ~~ THEN BEGIN 107 // from: 106.0
  SAY #52235 /* ~No matter. Hopefully, we have the opportunity to kill the wench. Were I not in hiding, I would challenge her openly and remove her head... but we cannot have everything.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  Global("ViconiaCheckMad2","GLOBAL",1)
See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
OR(2)
Global("ViconiaRomanceActive","GLOBAL",1)
Global("ViconiaRomanceActive","GLOBAL",2)
Global("PhaereInnuendo","GLOBAL",3)
!Range("Phaere",6)
Global("ViconiaMad3","LOCALS",0)
~ THEN BEGIN 108 // from:
  SAY #52238 /* ~That was quite odd, <CHARNAME>. I was sure that Phaere intended to seduce you. How did you squirm from her grasp?~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaMad3","LOCALS",1)
~ GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 108.0
  SAY #52239 /* ~Perhaps it was thoughts of me that kept you celibate, hmmm? Ha ha... well, this spares me the effort of flaying either of you alive, at least. Hard work, that is.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 110 // from:
  SAY #52324 /* ~Kyorl! Udos phu' naut dossta ogglen!~ */
  IF ~~ THEN EXTERN ~UDDOOR02~ 1
END

IF ~~ THEN BEGIN 111 // from:
  SAY #52328 /* ~This has not gone well, <CHARNAME>. They will speak no reason!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 112 // from:
  SAY #52332 /* ~We will travel as we see fit. We have important business above, and you will not keep us.~ */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #52336 /* ~I will speak for myself, Viconia. These males will be made to listen.~ */ EXTERN ~UDDOOR02~ 4
  IF ~~ THEN REPLY #52337 /* ~You tell them, Viconia. ~ */ EXTERN ~UDDOOR02~ 4
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #52338 /* ~I will speak for myself, Viconia. They will be made to listen, even if I am male.~ */ EXTERN ~UDDOOR02~ 5
END

IF ~~ THEN BEGIN 113 // from:
  SAY #52354 /* ~Your choice is one of two: Attempt a payment of some sort, or simply fight them. I doubt our words will influence them at all.~ */
  IF ~~ THEN REPLY #52372 /* ~This is tedious. Let's just kill them!~ */ EXTERN ~UDDOOR02~ 9
  IF ~~ THEN REPLY #52373 /* ~Then we will offer a significant increase over what wage they might earn.~ */ EXTERN ~UDDOOR02~ 6
  IF ~~ THEN REPLY #52374 /* ~Let's try something different. We must pass! An elven attack is planned against our forces!~ */ EXTERN ~UDDOOR02~ 7
END

IF ~~ THEN BEGIN 114 // from:
  SAY #52377 /* ~It is a donation for the honor of your House! Do not think of it otherwise. We would not dream of causing you grief. It is a tribute towards future alliances.~ */
  IF ~~ THEN EXTERN ~UDDOOR02~ 13
END

IF ~~ THEN BEGIN 115 // from:
  SAY #52378 /* ~The matron mothers have more important things to do than worry about the dregs she left guarding the door! Stand aside, male—we must be allowed to pass!~ */
  IF ~~ THEN EXTERN ~UDDOOR02~ 10
END

IF ~~ THEN BEGIN 116 // from:
  SAY #55194 /* ~The mage was a fool to believe himself so powerful. Now he is dead, as fools usually become. But... what of you, <CHARNAME>? Have you recovered what you lost?~ */
  IF ~~ THEN EXTERN ~PLAYER1~ 17
END

IF ~~ THEN BEGIN 117 // from:
  SAY #55215 /* ~This is most unusual. Death overwhelmed me in combat, and the darkness came over my senses. I felt a pulling, and followed it, and... and here we are. What place is this, I wonder?~ [VICONIB7] */
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Edwin")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 90
  IF ~  !IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 450
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 100
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 166
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 258
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERDAJ~ 100
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 189
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 268
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 95
END

IF ~~ THEN BEGIN 118 // from:
  SAY #55427 /* ~I was wondering when you would give voice to the looks you have been giving me all eve. Poor Elhan, hating me so.~ */
  IF ~~ THEN EXTERN ~C6ELHAN2~ 58
END

IF ~~ THEN BEGIN 119 // from:
  SAY #55430 /* ~<CHARNAME>! I'll have your tongue for that! Is your loyalty so fickle? I swear you'll have a fight if you try and remove me from this group in this hostile place!~ */
  IF ~~ THEN EXTERN ~C6ELHAN2~ 59
END

IF ~~ THEN BEGIN 120 // from:
  SAY #55432 /* ~Bah, such a statement is unnecessary. I am loyal. But if it will help your doubts, I do so swear my loyalty to this cause.~ */
  IF ~~ THEN EXTERN ~C6ELHAN2~ 60
END

IF ~~ THEN BEGIN 121 // from:
  SAY #55434 /* ~Your distrust is such that you require magical bonds to ensure I commit no treachery? I wonder if the drow are the only elves with darkened hearts.~ */
  IF ~~ THEN EXTERN ~C6ELHAN2~ 61
END

IF ~~ THEN BEGIN 122 // from:
  SAY #55436 /* ~Very well. Have your spells cast and secure my will to the task. I imagine spitting on you for the indignity will be restricted as well? A pity.~ */
  IF ~~ THEN EXTERN ~C6ELHAN2~ 62
END

IF ~~ THEN BEGIN 123 // from:
  SAY #55664 /* ~Is this male helpless now? What worth is he to the greater society if he is kept like this? Dispose of him.~ */
  IF ~~ THEN EXTERN ~PPIRENI1~ 18
END

IF ~~ THEN BEGIN 124 // from:
  SAY #55676 /* ~I, for one, found it quite pleasing to see you pale and leaning over the side like a forlorn sailor. I would have pushed you overboard if I didn't think <CHARNAME> would object.~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 118
END

IF ~~ THEN BEGIN 125 // from:
  SAY #55695 /* ~There can be only one who is responsible for this, thief. The one we fought earlier and prevented from destroying your precious guild.~ */
  IF ~~ THEN EXTERN ~PPSIME~ 7
END

IF ~~ THEN BEGIN 126 // from:
  SAY #55715 /* ~Surrounded himself with weakness and he finally succumbed to it. Trust in a male to make such a mistake.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 127 // from:
  SAY #55728 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 128 // from:
  SAY #55736 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 129 // from:
  SAY #55747 /* ~I am loath to listen too closely to the words of the human, but his advice may be wise. Let us at least see if these mad wizards can be released... and harnessed.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 130 // from:
  SAY #55771 /* ~I have no eagerness to return to my home realm, <CHARNAME>. I am unwelcome there. I say let us take the ship the pirate offers rather than brave its depths so lightly.~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~PPSAEM2~ 20
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 135
  IF ~  !IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 18
END

IF ~~ THEN BEGIN 131 // from:
  SAY #55790 /* ~I know a serpent's tongue when I hear it. Even as you offered us passage away from this island, you knew your ship's fate. Why? What do you need from us, male?~ */
  IF ~~ THEN EXTERN ~PPSAEM3~ 3
END

IF ~~ THEN BEGIN 132 // from:
  SAY #55806 /* ~Enough, you little buffoon. There is no need to club us over the head with your point; we get it well enough.~ */
  IF ~~ THEN EXTERN ~JANJ~ 160
END

IF ~~ THEN BEGIN 133 // from:
  SAY #55811 /* ~Ha! A pity we do not have one here!~ */
  IF ~~ THEN EXTERN ~EDWINJ~ 111
END

IF ~~ THEN BEGIN 134 // from:
  SAY #55816 /* ~I know of these creatures from the Underdark. Sahuagin. Shark-men. My home city did not have much contact with them, however, so I do not know their language.~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 2
END

IF ~~ THEN BEGIN 135 // from:
  SAY #55853 /* ~An interesting tactic, although I doubt this king will reward you for your so-called loyalty. It is amusing to watch the sahuagin fight amongst themselves, however.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut41za")
~ EXIT
END

IF WEIGHT #4 ~  !Dead("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
Global("ViconiaInUnderdark","AR2100",1)
Global("ViconiaWhined","LOCALS",0)
~ THEN BEGIN 136 // from:
  SAY #55886 /* ~So... I am in my homeland once again. Already I feel how unwelcome it has become. My eyes are no longer used to its darkness and my senses to the hint of the threat around every corner.~ [VICONIB5] */
  IF ~~ THEN DO ~SetGlobal("ViconiaWhined","LOCALS",1)
~ GOTO 137
END

IF ~~ THEN BEGIN 137 // from: 136.0
  SAY #55887 /* ~We must tread with caution, <CHARNAME>. There are, no doubt, drow in this place. Along with beholders, illithids, kuo-toa, and perhaps even worse.~ */
  IF ~~ THEN GOTO 138
END

IF ~~ THEN BEGIN 138 // from: 137.0
  SAY #55888 /* ~The denizens here will expect no mercy and will offer none. If we are to survive long enough to find your Irenicus, we must be stronger than any of them.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 139 // from:
  SAY #55890 /* ~Bold, <CHARNAME>. Phaere was a fool to think you would not curry favor with the matron mother. This will bring us much closer to our goal, I think, with her trust.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
~ THEN DO ~SetGlobal("udPhaTimerOn","GLOBAL",0)
StartCutSceneMode()
StartCutScene("Cut44r")
~ EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 200
END

IF ~~ THEN BEGIN 140 // from:
  SAY #55896 /* ~Open war on the surface elves? A bold move, bolstered by a greater demon's summoning. Why would Irenicus involve himself, however? He holds the drow no great love, I am sure.~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 138
END

IF ~~ THEN BEGIN 141 // from:
  SAY #55920 /* ~Do you see, <CHARNAME>? See the fear in his eyes? You now enjoy the respect the drow have earned. ~ */
  IF ~~ THEN EXTERN ~UDDUER01~ 15
END

IF ~~ THEN BEGIN 142 // from:
  SAY #55928 /* ~Do not question the words of a drow, worm! It is not your place to do so! Despite how... sickeningly merciful they may be.~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 151
END

IF ~~ THEN BEGIN 143 // from:
  SAY #55930 /* ~You meant nothing, *malla drow*. Assume the proper posture for one of your position, or we are in danger of losing respect for our guise.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 144 // from:
  SAY #55931 /* ~You are weak, and you shall pay the ultimate penalty amongst the drow... an ignoble death. <CHARNAME> has beaten you all.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 145 // from:
  SAY #55950 /* ~As a drow on the surface, he should expect such treatment. If I tracked down every rivvil who has wronged me, I would end up doing little else.~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 2
END

IF ~~ THEN BEGIN 146 // from:
  SAY #55969 /* ~It shall feel good to test my strength against this one... I have heard of his prowess. Come, let us achieve glory this day!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 147 // from:
  SAY #55978 /* ~I would have done the same as <CHARNAME> if you are so weak as to be easily overcome. Your pontificating means nothing, fool.~ */
  IF ~~ THEN EXTERN ~C6WULF1~ 0
END

IF ~~ THEN BEGIN 148 // from:
  SAY #55979 /* ~Hmph. I have struggled as well. Do I not deserve better? Yet obviously, my usefulness is my only means to survive here. Why do you deserve so much more?~ */
  IF ~~ THEN EXTERN ~C6WULF1~ 0
END

IF ~~ THEN BEGIN 149 // from:
  SAY #55980 /* ~Hmph. Our affection is private, <CHARNAME>. Why you should have to justify yourself is beyond my comprehension.~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 14
END

IF ~~ THEN BEGIN 150 // from:
  SAY #56000 /* ~What do we need *him* for? Having one drow in your party is not enough, you need to go trolling about for extras? Even though that one is a little on the luscious side...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 151 // from:
  SAY #56022 /* ~There will be no such trouble. I will be a guide.~ */
  IF ~~ THEN EXTERN ~UDDUER03~ 13
END

IF ~~ THEN BEGIN 152 // from:
  SAY #56048 /* ~You needn't worry. The Underdark will change you long before you have any effect on it. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 153 // from:
  SAY #56052 /* ~Poor little girl. It shall be interesting to see how you crumble in the Underdark.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 154 // from:
  SAY #56056 /* ~You are welcome to your opinion. I would place it on your tombstone, but your grave will likely be unmarked.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 155 // from:
  SAY #56063 /* ~Save your veiled suspicions for someone that won't kill you over them. You will speak with respect!~ */
  IF ~~ THEN EXTERN ~UDDUER03~ 15
END

IF ~~ THEN BEGIN 156 // from:
  SAY #56082 /* ~So he seeks to actually join the Seldarine... to become an elven god in fact. The man is insanely ambitious, striving towards the impossible.~ */
  IF ~~ THEN EXTERN ~SUAVATAR~ 6
END

IF ~~ THEN BEGIN 157 // from:
  SAY #56095 /* ~You shall enjoy yourself quite a bit less when the illusion wears off. Shall we get moving?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 158 // from:
  SAY #56098 /* ~As it should be. Let us move on before we are forced to kill this fool for questioning us further.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 159 // from:
  SAY #56106 /* ~The darkness has already taken you, foolish one, yet you refuse to close your eyes! Let us help you onwards to your final rest! L'il alurl! For Shar!~ [VICONIB6] */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Imoen2")
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut85c")
~ EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 126
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 168
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 180
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 90
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 482
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 179
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 31
END

IF ~~ THEN BEGIN 160 // from:
  SAY #56114 /* ~How quaint. Get on with it.~ */
  IF ~~ THEN EXTERN ~UDSVIR03~ 8
END

IF ~~ THEN BEGIN 161 // from:
  SAY #56125 /* ~Of course. Selfish in your generosity. Admirable.~ */
  IF ~~ THEN EXTERN ~UDSVIR03~ 24
END

IF ~~ THEN BEGIN 162 // from:
  SAY #56147 /* ~The capture alone is enough to place the desire for their deaths in my soul. You need more than that?~ */
  IF ~~ THEN EXTERN ~UDSIMYAZ~ 6
END

IF ~~ THEN BEGIN 163 // from:
  SAY #56157 /* ~And this is where we learn that you do not intend to take us with you, isn't it? I trust no one well enough to think they would.~ */
  IF ~~ THEN EXTERN ~UDSIMYAZ~ 27
END

IF ~~ THEN BEGIN 164 // from:
  SAY #56172 /* ~An improvement, I think. One that you should relish as a brief glimpse of your betters.~ */
  IF ~~ THEN EXTERN ~UDSILVER~ 59
END

IF ~~ THEN BEGIN 165 // from:
  SAY #56459 /* ~I do not see the conflict. The rich one eludes justice. Kill him and be done with it, for he has it coming. Fail your blood, and be a coward.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 52
END

IF ~~ THEN BEGIN 166 // from:
  SAY #56467 /* ~Bloody vengeance it is, then. For once, I see sense in this place. No drow would stand on semantics and let the death of kin pass quietly.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 167 // from:
  SAY #56489 /* ~Morals belong to the foolish and the dead. Let them take their hapless prisoners. If we follow, it is in the promise of more treasure and greater glory, nothing else.~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~BOUNHA~ 6
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 176
  IF ~  !IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 284
END

IF ~~ THEN BEGIN 168 // from:
  SAY #56507 /* ~What is this? One of the illithids? Perhaps a spy. Its psionic powers would help the child... although how the mad gnome knew of its presence I cannot imagine.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 169 // from:
  SAY #56542 /* ~I think a month of tortures amongst the spiders of Lolth would remove her sense of superiority. The elg'caress should know when she meets her betters, blood or no blood.~ */
  IF ~  !IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Yoshimo")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 169
  IF ~  !IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 96
END

IF ~~ THEN BEGIN 170 // from:
  SAY #56553 /* ~I have no fear of losing <CHARNAME> to the likes of you.~ */
  IF ~~ THEN EXTERN ~BODHIAMB~ 15
END

IF ~~ THEN BEGIN 171 // from:
  SAY #56908 /* ~This is a waste of our time! This fool only wishes to rob us of our time as well as our already given gold.~ */
  IF ~~ THEN EXTERN ~ARAN~ 54
END

IF ~~ THEN BEGIN 172 // from:
  SAY #56945 /* ~I know of this drow. An infamous mercenary, leader of the Bregan D'aerthe... a powerful rogue known throughout the Underdark.~ */
  IF ~~ THEN EXTERN ~BREG01~ 8
END

IF ~~ THEN BEGIN 173 // from:
  SAY #57065 /* ~Hmmm... you must be Jarlaxle, then. How rare to meet one so infamous.~ */
  IF ~~ THEN EXTERN ~JARLAXLE~ 1
END

IF ~~ THEN BEGIN 174 // from:
  SAY #57193 /* ~Typical of you, rogue, to manipulate and deceive as a matter of course. <CHARNAME> has defeated more horrid foes than you... we shall have our revenge.~ */
  IF ~~ THEN EXTERN ~JARLAXLE~ 39
END

IF ~~ THEN BEGIN 175 // from:
  SAY #57370 /* ~If you hope for some reward from the Handmaidens, <CHARNAME>, you are sorely mistaken. Matron Ardulace will get all credit... she is your sponsor here, after all.~ */
  IF ~~ THEN EXTERN ~DASLAVE1~ 5
END

IF ~~ THEN BEGIN 176 // from:
  SAY #58177 /* ~Child, you are pathetic. These petty snatch-purses are the weakest of evils, the provenance of children and beggars, more to be pitied, even though they deserve it not. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 177 // from:
  SAY #58178 /* ~I have encountered few who have given me quarter since I fled my home. You have saved my life on more than one occasion... we have fought and bled together, and I will give my last breath for you, if necessary. But come... glory awaits us.~ */
  IF ~  True()
~ THEN EXTERN ~PLAYER1~ 53
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 52
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 51
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 49
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 48
  IF ~  IfValidForPartyDialogue("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 47
END

IF ~~ THEN BEGIN 178 // from:
  SAY #58268 /* ~There is no point in saying what you are going to say, <CHARNAME>. It changes nothing.~ */
  IF ~~ THEN GOTO 179
END

IF ~~ THEN BEGIN 179 // from: 178.0
  SAY #58269 /* ~You are the only one I have encountered since I fled my homeland who has both taken my measure and given me quarter. You have saved my life more than once. We have fought together and bled together... and more.~ */
  IF ~~ THEN GOTO 180
END

IF ~~ THEN BEGIN 180 // from: 179.0
  SAY #58270 /* ~Whether loyalty is a trait you would ascribe to me does not matter. I would offer my last breath in your defense. You are... unique amongst men, and I salute you.~ */
  IF ~~ THEN GOTO 181
END

IF ~~ THEN BEGIN 181 // from: 180.0
  SAY #58271 /* ~Now let us finish this business you have at hand. The future will deal with... us... as it may.~ */
  IF ~~ THEN EXTERN ~PLAYER1~ 53
END

IF ~~ THEN BEGIN 182 // from:
  SAY #58720 /* ~I know well the proper punishment for those called traitor to their kind. You will have as much mercy as I have been shown, Yoshimo. Oloth plynn dos, walking corpse.~ */
  IF ~  !IfValidForPartyDialogue("AERIE")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("CERND")
!IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~YOSHJ~ 114
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~AERIEJ~ 192
  IF ~  IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~ANOMENJ~ 306
  IF ~  IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~NALIAJ~ 317
  IF ~  IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~KELDORJ~ 250
  IF ~  IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~KORGANJ~ 190
  IF ~  IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~EDWINJ~ 161
  IF ~  IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~MAZZYJ~ 201
  IF ~  IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~JANJ~ 182
  IF ~  IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~VALYGARJ~ 119
  IF ~  IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~HAERDAJ~ 150
  IF ~  IfValidForPartyDialogue("CERND")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~CERNDJ~ 137
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("CERND")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~MINSCJ~ 211
END

IF ~~ THEN BEGIN 183 // from:
  SAY #70503 /* ~There is... something in this place, abbil. A most disturbing presence. Walk carefully and trust nothing.~ */
  IF ~~ THEN EXTERN ~GORDEMO~ 2
END

IF ~~ THEN BEGIN 184 // from:
  SAY #70552 /* ~Do not wet yourself, iblith. I have no inclination of hurting you. If you... I said stand still! Be still, I say! Calm yourself or I shall give you a reason to cringe! I have questions!~ */
  IF ~~ THEN EXTERN ~GORMAD1~ 10
END

IF ~~ THEN BEGIN 185 // from:
  SAY #70540 /* ~So we were to be sacrificed because you were too lazy and weak to do your own task? I say kill him now, <CHARNAME>. Kill them all and let them consider it a lesson learned for crossing you.~ */
  IF ~~ THEN EXTERN ~GORODR1~ 54
END

IF ~~ THEN BEGIN 186 // from:
  SAY #70411 /* ~A demon prince is not to be taken lightly, <CHARNAME>... perhaps it would be best to seal this creature in its prison without facing its wrath.~ */
  IF ~~ THEN EXTERN ~GORAPP1~ 11
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 141
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 533
END

IF ~~ THEN BEGIN 187 // from:
  SAY #70436 /* ~No doubt this spirit's misguided sense of duty will make our task more difficult.~ */
  IF ~~ THEN EXTERN ~FSSPIR2~ 2
END

IF ~~ THEN BEGIN 188 // from:
  SAY #70438 /* ~Did I not tell you, <CHARNAME>? Duty gets in our way once more!~ */
  IF ~~ THEN DO ~TriggerActivation("Tran3024",TRUE)
TriggerActivation("Tran3025",TRUE)
TriggerActivation("Tran3026",TRUE)
TriggerActivation("Exit3024",FALSE)
TriggerActivation("Exit3025",FALSE)
TriggerActivation("Exit3026",FALSE)
~ EXIT
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 47
END

IF ~~ THEN BEGIN 189 // from:
  SAY #85899 /* ~Did you hear her snickering as well?~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 78
END

IF ~~ THEN BEGIN 190 // from:
  SAY #85901 /* ~Tell me, did she sound like a mooing cow? That's how I've always imagined her voice.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 79
END

IF ~~ THEN BEGIN 191 // from:
  SAY #85909 /* ~You give the monk too much credit, <CHARNAME>. Whatever he says or does, his heart will always belong with his Moonmaiden.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 83
END

IF ~~ THEN BEGIN 192 // from:
  SAY #85911 /* ~A nauseatingly banal platitude for one as deep as our monk friend.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 84
END

IF ~~ THEN BEGIN 193 // from:
  SAY #85917 /* ~Come now, <CHARNAME>. It's not as though Selûne's a picky sort.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 86
END

IF ~~ THEN BEGIN 194 // from:
  SAY #85922 /* ~Ach! You make me sad, wael.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 88
END

IF ~~ THEN BEGIN 195 // from:
  SAY #85923 /* ~If you can't, I've a few ideas where you can stick yourself.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 87
END

IF ~~ THEN BEGIN 196 // from:
  SAY #85952 /* ~Hah!~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 97
END

IF ~~ THEN BEGIN 197 // from:
  SAY #85959 /* ~What, no good night for me?~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 100
END

IF ~~ THEN BEGIN 198 // from:
  SAY #85961 /* ~You actually believe I care. You never fail to amuse, Rasaad.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 199 // from:
  SAY #85963 /* ~Any excuse to gaze into the depths of your own navel, eh, Rasaad?~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 102
END

IF ~~ THEN BEGIN 200 // from:
  SAY #77702 /* ~That must be an appealing notion for those accustomed to Selûne's whimperings.~ */
  IF ~~ THEN EXTERN ~RASAAD~ 27
END

IF ~~ THEN BEGIN 201 // from:
  SAY #77643 /* ~The Moonmaiden. Feh. Selûne is a sickly sister to Shar of the Dark Moon.~ */
  IF ~~ THEN EXTERN ~OHRSSM01~ 35
END

IF ~~ THEN BEGIN 202 // from:
  SAY #87234 /* ~A real beating from a fictitious deity. That would be a good trick.~ */
  IF ~~ THEN EXTERN ~OHRHERAT~ 2
END

IF ~~ THEN BEGIN 203 // from:
  SAY #87238 /* ~Your failure is inarguable, though I doubt you truly understand its nature.~ */
  IF ~~ THEN EXTERN ~OHRHERAT~ 5
END

IF ~~ THEN BEGIN 204 // from:
  SAY #87235 /* ~I am glad to hear you have finally abandoned this Twofold nonsense.~ */
  IF ~~ THEN EXTERN ~OHRHERAT~ 11
END

IF ~~ THEN BEGIN 205 // from:
  SAY #87236 /* ~Those who would be honest must choose between them.~ */
  IF ~~ THEN EXTERN ~OHRHERAT~ 15
END

IF ~~ THEN BEGIN 206 // from:
  SAY #96258 /* ~If you want someone to pity, pity yourself!~ */
  IF ~~ THEN DO ~ActionOverride("OHRHERAT",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 207 // from:
  SAY #79485 /* ~Your grief has driven you mad, monk! Darathon bears not even a passing resemblance to Alorgoth!~ */
  IF ~~ THEN EXTERN ~OHRCOLLU~ 3
END

IF ~~ THEN BEGIN 208 // from:
  SAY #86213 /* ~The fools who believe Shar and Selûne are different aspects of the same goddess? Send this idiot on her way, <CHARNAME>. You want nothing to do with such silliness.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 341
END

IF ~~ THEN BEGIN 209 // from:
  SAY #86214 /* ~I can't believe we're here. Do you know what you get when you mix light and shadow, <CHARNAME>? NOTHING. Because shadow is as antithetical to light as Shar worship is to Selûne.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 210 // from:
  SAY #86218 /* ~Enlightened? Impossible. Entertained, perhaps. That is a distinct possibility.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 211 // from:
  SAY #86219 /* ~Hah! That is something I'd like to see.~ */
  IF ~~ THEN EXTERN ~OHRHMONK~ 4
END

IF ~~ THEN BEGIN 212 // from:
  SAY #86510 /* ~The sooner we're finished with this nonsense, the sooner we'll be away from here.~ */
  IF ~~ THEN EXTERN ~OHRHMKEL~ 6
END

IF ~~ THEN BEGIN 213 // from:
  SAY #86511 /* ~Oh, I highly doubt you've any idea what's going through my mind...~ */
  IF ~~ THEN EXTERN ~OHRHMKEL~ 8
END

IF ~~ THEN BEGIN 214 // from:
  SAY #86512 /* ~As a farce. It will be revealed as a farce. Mark me, <CHARNAME>, when this is done, you'll regret wasting our time with this foolishness.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 215 // from:
  SAY #86513 /* ~<CHARNAME>, tell me you aren't seriously considering joining these deranged loons.~ */
  IF ~~ THEN EXTERN ~OHRHMKEL~ 15
END

IF ~~ THEN BEGIN 216 // from:
  SAY #86514 /* ~He's right, you know. Listen well and you'll learn exactly how stupid people can be.~ */
  IF ~~ THEN DO ~ActionOverride("OHRHMKEL",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 217 // from:
  SAY #86515 /* ~They realized the truth?~ */
  IF ~~ THEN EXTERN ~OHRHMKEL~ 21
END

IF ~~ THEN BEGIN 218 // from:
  SAY #86516 /* ~You echo the paranoid fantasies of the heretics, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~OHRHMKEL~ 22
END

IF ~~ THEN BEGIN 219 // from:
  SAY #86517 /* ~By making things up, most like.~ */
  IF ~~ THEN EXTERN ~OHRHMKEL~ 25
END

IF ~~ THEN BEGIN 220 // from:
  SAY #86519 /* ~I've a problem with it.~ */
  IF ~~ THEN EXTERN ~OHRHMFEN~ 5
END

IF ~~ THEN BEGIN 221 // from:
  SAY #86520 /* ~My prayers have been answered. By Shar. A real goddess who is capable of doing such things.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 222 // from:
  SAY #86521 /* ~Finally, you do the sensible thing!~ */
  IF ~~ THEN EXTERN ~OHRHMFEN~ 11
END

IF ~~ THEN BEGIN 223 // from:
  SAY #86522 /* ~Were you dropped on your head as a small child?~ */
  IF ~~ THEN EXTERN ~OHRHMFEN~ 16
END

IF ~~ THEN BEGIN 224 // from:
  SAY #86523 /* ~Evidence of peoples' gullibility, perhaps. Certainly nothing more concrete than that.~ */
  IF ~~ THEN EXTERN ~OHRHMFEN~ 24
END

IF ~~ THEN BEGIN 225 // from:
  SAY #86524 /* ~Proof? Now that I must see.~ */
  IF ~~ THEN EXTERN ~OHRHMFEN~ 24
END

IF ~~ THEN BEGIN 226 // from:
  SAY #86525 /* ~A predictable—and understandable—response to exposure as a heretic in the Dark Moon's ranks.~ */
  IF ~~ THEN EXTERN ~OHRHMFEN~ 30
END

IF ~~ THEN BEGIN 227 // from:
  SAY #86526 /* ~Shar's teeth, <CHARNAME>! You actually intend to go through with this, don't you?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 228 // from:
  SAY #86533 /* ~Just halfway against it, if you believe these heretics' claims.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 355
END

IF ~~ THEN BEGIN 229 // from:
  SAY #86534 /* ~Better I should be struck deaf than to listen to his nonsense. Or better still, that he be struck mute.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 2
END

IF ~~ THEN BEGIN 230 // from:
  SAY #86535 /* ~A remarkable display of good taste on their part.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 359
END

IF ~~ THEN BEGIN 231 // from:
  SAY #86536 /* ~It's unfortunate the advocates of the faith he's adopted cannot say the same.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 360
END

IF ~~ THEN BEGIN 232 // from:
  SAY #86537 /* ~Yes. "Perhaps."~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 361
END

IF ~~ THEN BEGIN 233 // from:
  SAY #86538 /* ~Please, monk, I beg you—spare us the whimpering adoration of your limp and tiresome goddess.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 2
END

IF ~~ THEN BEGIN 234 // from:
  SAY #86539 /* ~"Misguided"? This monk has nerve, I'll give him that.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 364
END

IF ~~ THEN BEGIN 235 // from:
  SAY #86540 /* ~Yes, lay us low in the name of your imagined deity.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
ActionOverride("OHRHHELM",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 236 // from:
  SAY #86541 /* ~You'll find solace in death when the followers of Shar discover your betrayal.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN EXTERN ~RASAADJ~ 368
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN EXTERN ~OHRHHELM~ 9
END

IF ~~ THEN BEGIN 237 // from:
  SAY #86542 /* ~Your sorry tales fool no one, heretic!~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 9
END

IF ~~ THEN BEGIN 238 // from:
  SAY #86543 /* ~Of course not. If he were, he'd be held accountable for his lies.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 29
END

IF ~~ THEN BEGIN 239 // from:
  SAY #86544 /* ~Tell me you're joking, <CHARNAME>. You cannot take this nonsense seriously.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 19
END

IF ~~ THEN BEGIN 240 // from:
  SAY #86545 /* ~The critical difference between the two, of course, being that Shar is not the product of some deluded librarian.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 26
END

IF ~~ THEN BEGIN 241 // from:
  SAY #86546 /* ~Come then, see how hollow a threat we are.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 26
END

IF ~~ THEN BEGIN 242 // from:
  SAY #86547 /* ~A coward or a madman. Let us not be too hasty to judge this Darathon.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 32
END

IF ~~ THEN BEGIN 243 // from:
  SAY #86548 /* ~He may as well put the blade 'twixt his own shoulder blades and save the Dark Moon the trouble. Madman or conman, at the very least this Darathon's no fool.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 32
END

IF ~~ THEN BEGIN 244 // from:
  SAY #86549 /* ~You'll what—?~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 35
END

IF ~~ THEN BEGIN 245 // from:
  SAY #86550 /* ~Damn it, <CHARNAME>. We were SO CLOSE to having done with this nonsense...~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 49
END

IF ~~ THEN BEGIN 246 // from:
  SAY #86551 /* ~Any other times and we'd have words over that, <CHARNAME>...~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 53
END

IF ~~ THEN BEGIN 247 // from:
  SAY #86552 /* ~I'd sooner cut my eyes out than open them to this dwarf's truth.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 54
END

IF ~~ THEN BEGIN 248 // from:
  SAY #86553 /* ~Truly? You should have mentioned this sooner...~ */
  IF ~~ THEN REPLY #96106 /* ~Peace, Viconia. We're all friends here.~ */ EXTERN ~OHRHHELM~ 61
END

IF ~~ THEN BEGIN 249 // from:
  SAY #86554 /* ~The answers are wrong, mind—but that never bothered you when you followed the Sun Soul.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 379
END

IF ~~ THEN BEGIN 250 // from:
  SAY #86555 /* ~He has you there, monk. You're a matched pair of fools.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 63
END

IF ~~ THEN BEGIN 251 // from:
  SAY #86556 /* ~I've no intention of losing anything but an evening to this Twofold drivel.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 24
END

IF ~~ THEN BEGIN 252 // from:
  SAY #86558 /* ~You heard the monk. Let us waste no more time here.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 383
END

IF ~~ THEN BEGIN 253 // from:
  SAY #86560 /* ~Have no fear on that account. This lamb hasn't strayed too far from the flock.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 389
END

IF ~~ THEN BEGIN 254 // from:
  SAY #86561 /* ~Very well, <CHARNAME>. I'll play this game a while longer. But my patience is not without limit.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 82
END

IF ~~ THEN BEGIN 255 // from:
  SAY #86563 /* ~In this instance, gullibility is not considered a weakness.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 86
END

IF ~~ THEN BEGIN 256 // from:
  SAY #96202 /* ~The only joke here is—~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 395
END

IF ~~ THEN BEGIN 257 // from:
  SAY #96204 /* ~I'll silence you—~ */
  IF ~~ THEN REPLY #96205 /* ~Let it go, Viconia.~ */ GOTO 258
END

IF ~~ THEN BEGIN 258 // from: 257.0
  SAY #96206 /* ~But—~ */
  IF ~~ THEN REPLY #96207 /* ~*whispered* We'll discuss it later.~ */ GOTO 259
  IF ~~ THEN REPLY #96208 /* ~*whispered* Not in front of the monks. PLEASE.~ */ GOTO 259
  IF ~~ THEN REPLY #96209 /* ~I said let it go.~ */ GOTO 259
END

IF ~~ THEN BEGIN 259 // from: 258.0 258.1 258.2
  SAY #96210 /* ~This isn't over.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 87
END

IF ~~ THEN BEGIN 260 // from:
  SAY #86564 /* ~Something the Sun Soul shares in common with any sensible person who's endured this cult's indoctrination.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 91
END

IF ~~ THEN BEGIN 261 // from:
  SAY #86565 /* ~Please tell me we're finished humoring these infidels now.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",3)
RevealAreaOnMap("OH4100")
AddXPObject(Player1,3000)
AddXPObject(Player2,3000)
AddXPObject(Player3,3000)
AddXPObject(Player4,3000)
AddXPObject(Player5,3000)
AddXPObject(Player6,3000)
~ EXIT
END

IF ~~ THEN BEGIN 262 // from:
  SAY #86566 /* ~In fairness, it is no less likely than the existence of your Twofold travesty.~ */
  IF ~~ THEN EXTERN ~OHRHHELM~ 102
END

IF ~~ THEN BEGIN 263 // from:
  SAY #86572 /* ~We are on the right course, but we walk in entirely the wrong direction.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 264 // from:
  SAY #80840 /* ~Would that either of you had my sense, or any sense at all. If you did, we'd never have set eyes on this dismal hole.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 265 // from:
  SAY #80858 /* ~That is something you should be thanking <PRO_HIMHER> for.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 731
END

IF ~~ THEN BEGIN 266 // from:
  SAY #80867 /* ~Yes. Because the Sun Soul order is famous for its sense of humor.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 743
END

IF ~~ THEN BEGIN 267 // from:
  SAY #86677 /* ~Give them the monk, <CHARNAME>. He ceased to be amusing long ago.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 402
END

IF ~~ THEN BEGIN 268 // from:
  SAY #86678 /* ~Rasaad? Impossible. He hasn't the stomach, daring, or flair to commit such an act.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 406
END

IF ~~ THEN BEGIN 269 // from:
  SAY #86679 /* ~Convenient.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 407
END

IF ~~ THEN BEGIN 270 // from:
  SAY #86680 /* ~Look at their eyes, <CHARNAME>. I know that darkness of old. There will be no reasoning with them.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 412
END

IF ~~ THEN BEGIN 271 // from:
  SAY #86681 /* ~A sadder claim for the Sun Soul, I cannot imagine.~ */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 21
END

IF ~~ THEN BEGIN 272 // from:
  SAY #86682 /* ~Madness.~ */
  IF ~~ THEN EXTERN ~OHRGHELL~ 7
END

IF ~~ THEN BEGIN 273 // from:
  SAY #86683 /* ~A familiar feeling for any follower of the Sun Soul philosophy, surely?~ */
  IF ~~ THEN EXTERN ~OHRTREYA~ 10
END

IF ~~ THEN BEGIN 274 // from:
  SAY #86684 /* ~Indeed. That time was thirty seconds ago.~ */
  IF ~~ THEN EXTERN ~OHRSAHAN~ 17
END

IF ~~ THEN BEGIN 275 // from:
  SAY #86685 /* ~I scarcely think THAT's possible.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 276 // from:
  SAY #86687 /* ~Or stay. We're not all so squeamish about your feelings.~ */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 60
END

IF ~~ THEN BEGIN 277 // from:
  SAY #86688 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 278 // from:
  SAY #86689 /* ~It is but a shadow of the gratitude I'll have should your ceaseless whining ever end.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 279 // from:
  SAY #96213 /* ~Enough! I'll hear no more of this heresy!~ */
  IF ~~ THEN REPLY #96214 /* ~I fear you'll hear much more if you're to continue forward with me.~ */ GOTO 286
  IF ~~ THEN REPLY #96215 /* ~One <PRO_MANWOMAN>'s heresy is another's truth, Viconia.~ */ GOTO 280
  IF ~~ THEN REPLY #96216 /* ~You cannot close yourself off from the world, much as you might wish to.~ */ GOTO 287
END

IF ~~ THEN BEGIN 280 // from: 279.1
  SAY #96217 /* ~There is no truth in the Twofold. Renounce it now or you renounce me.~ */
  IF ~~ THEN REPLY #96218 /* ~Very well. I renounce the Twofold. Are you satisfied?~ */ EXTERN ~RASAADJ~ 456
  IF ~~ THEN REPLY #96219 /* ~You would make me choose?~ */ GOTO 284
  IF ~~ THEN REPLY #96220 /* ~I do not respond well to ultimatums, Viconia.~ */ GOTO 285
END

IF ~~ THEN BEGIN 281 // from:
  SAY #96230 /* ~The Selûnite can keep an open mind. Let it be filled with foolish ideas and lies. I'll not be turned from my goddess.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 459
END

IF ~~ THEN BEGIN 282 // from:
  SAY #96232 /* ~I do.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 457
END

IF ~~ THEN BEGIN 283 // from:
  SAY #96233 /* ~To lies that should never be considered.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 464
END

IF ~~ THEN BEGIN 284 // from: 280.1
  SAY #96234 /* ~There is no choice to make.~ */
  IF ~~ THEN REPLY #96235 /* ~If there were, I would choose you, of course. I renounce the Twofold Trust and all its lies. Are you satisfied now?~ */ EXTERN ~RASAADJ~ 456
  IF ~~ THEN REPLY #96236 /* ~Your presence in the group is causing more tension than it's worth. I'm afraid this is where we part ways, Viconia.~ */ GOTO 285
  IF ~~ THEN REPLY #96237 /* ~You are right. I am sorry, Rasaad, but if you intend to pursue the Twofold path—for vengeance or any other reason—then you will do so alone.~ */ EXTERN ~RASAADJ~ 460
END

IF ~~ THEN BEGIN 285 // from: 280.2 284.1 287.3 288.0
  SAY #96240 /* ~You would dismiss me for calling lies what they are?~ */
  IF ~~ THEN REPLY #96241 /* ~I dismiss you because I would see Rasaad's journey through to a safe end. Your presence makes that difficult, if not impossible.~ */ GOTO 286
  IF ~~ THEN REPLY #96242 /* ~The world is not so black and white as you would have it, Viconia. If you cannot see things in their full complexity, you have no place with me.~ */ GOTO 286
  IF ~~ THEN REPLY #96243 /* ~You should not have forced my hand, drow. Now you suffer the consequences of that decision.~ */ GOTO 286
END

IF ~~ THEN BEGIN 286 // from: 279.0 285.0 285.1 285.2
  SAY #96244 /* ~Fine! Take Selûne's handmaiden and be off with you. I've better things to do than waste my time with fools and heretics.~ */
  IF ~~ THEN DO ~LeaveParty()
ChangeAIScript("",DEFAULT)
SetLeavePartyDialogueFile()
SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0800",496,1090,SE)
~ EXIT
END

IF ~~ THEN BEGIN 287 // from: 279.2
  SAY #96245 /* ~I do not seek to close myself off to the world—just these damnable Twofold lies.~ */
  IF ~~ THEN REPLY #96246 /* ~How can you be sure they are lies?~ */ GOTO 289
  IF ~~ THEN REPLY #96247 /* ~Fair enough. But you can't expect others to ignore them on your account.~ */ EXTERN ~RASAADJ~ 462
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN REPLY #96248 /* ~Begone, then. I've no use for one who will not even consider new viewpoints.~ */ EXTERN ~NALIAJ~ 323
  IF ~  !IfValidForPartyDialogue("NALIA")
~ THEN REPLY #96248 /* ~Begone, then. I've no use for one who will not even consider new viewpoints.~ */ GOTO 285
END

IF ~~ THEN BEGIN 288 // from:
  SAY #96250 /* ~Oh, please shut up.~ */
  IF ~~ THEN GOTO 285
END

IF ~~ THEN BEGIN 289 // from: 287.0
  SAY #96251 /* ~I know the truth of Shar. I've felt it in my life and my works. And I tell you this: There is no truth in this heresy!~ */
  IF ~~ THEN REPLY #96252 /* ~Not for you, perhaps.~ */ GOTO 290
  IF ~~ THEN REPLY #96253 /* ~Things aren't as black and white as you want them to be, Viconia.~ */ GOTO 291
  IF ~~ THEN REPLY #96254 /* ~One who doesn't seek the truth will never find it.~ */ GOTO 291
END

IF ~~ THEN BEGIN 290 // from: 289.0
  SAY #96255 /* ~Not for anyone. Even the Moonmaiden's boy here must see the lies for what they are.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 462
END

IF ~~ THEN BEGIN 291 // from: 289.1 289.2
  SAY #96257 /* ~A coward's words, spoken by one unwilling or afraid to accept reality.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 462
END

IF ~~ THEN BEGIN 292 // from:
  SAY #86692 /* ~Hah! Nothing tempts the monk—nothing but the possibility of vengeance.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 473
END

IF ~~ THEN BEGIN 293 // from:
  SAY #86693 /* ~Ideally, I'd not have to listen to this milksop's endless whining over his brother's death.~ */
  IF ~~ THEN EXTERN ~OHRGHELL~ 10
END

IF ~~ THEN BEGIN 294 // from:
  SAY #86694 /* ~Yet it's something you never seem to tire of...~ */
  IF ~~ THEN EXTERN ~OHRGHELL~ 13
END

IF ~~ THEN BEGIN 295 // from:
  SAY #86898 /* ~This entire place is a jest...~ */
  IF ~~ THEN EXTERN ~OHRHGUA1~ 15
END

IF ~~ THEN BEGIN 296 // from:
  SAY #86899 /* ~Watch yours, human.~ */
  IF ~~ THEN EXTERN ~OHRHGUA1~ 15
END

IF ~~ THEN BEGIN 297 // from:
  SAY #86900 /* ~Thank you for the demonstration. Idiot.~ */
  IF ~~ THEN DO ~ActionOverride("OHRHGUA1",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 298 // from:
  SAY #86927 /* ~Don't strain yourself.~ */
  IF ~~ THEN EXTERN ~OHRHGUA1~ 42
END

IF ~~ THEN BEGIN 299 // from:
  SAY #87222 /* ~She's more likely to grimace.~ */
  IF ~~ THEN EXTERN ~RASAADP~ 3
END

IF ~~ THEN BEGIN 300 // from:
  SAY #87240 /* ~They will serve you better than a working brain, though.~ */
  IF ~~ THEN EXTERN ~OHRHGUA2~ 18
END

IF ~~ THEN BEGIN 301 // from:
  SAY #87241 /* ~Hm. It seems the heretics are not entirely wrong about EVERYthing...~ */
  IF ~~ THEN EXTERN ~OHRHGUA2~ 18
END

IF ~~ THEN BEGIN 302 // from:
  SAY #87242 /* ~Please, <CHARNAME>, I beg you—tell me we have reached the end of this ridiculous Twofold nonsense.~ */
  IF ~  InParty("rasaad")
~ THEN DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN DO ~AddJournalEntry(85042,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 303 // from:
  SAY #87243 /* ~A false invention of a lunatic or con man, and starved for followers on top of it. Who could possibly resist the charms of this Twofold cult?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 304 // from:
  SAY #87244 /* ~Their trespasses against the cult must have been severe indeed.~ */
  IF ~~ THEN EXTERN ~OHRBSSM1~ 0
END

IF ~~ THEN BEGIN 305 // from:
  SAY #87245 /* ~To put it mildly.~ */
  IF ~~ THEN EXTERN ~OHRBSSM1~ 3
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAADJ~ 509
END

IF ~~ THEN BEGIN 306 // from:
  SAY #87246 /* ~Do not be so quick to judge, <CHARNAME>. It's not as though we deal with rational people here.~ */
  IF ~~ THEN EXTERN ~OHRBSSM1~ 3
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAADJ~ 509
END

IF ~~ THEN BEGIN 307 // from:
  SAY #87247 /* ~Enjoy your pointless torment!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 308 // from:
  SAY #87248 /* ~It is amazing how being tied to the ground and exposed to the elements for an extended period of time opens the mind.~ */
  IF ~~ THEN EXTERN ~OHRBSSM2~ 6
END

IF ~~ THEN BEGIN 309 // from:
  SAY #87249 /* ~Your own idiocy did that long ago.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 310 // from:
  SAY #87250 /* ~But she is perfectly satisfied with the naive, the stupid, and the mad.~ */
  IF ~~ THEN EXTERN ~OHRSLARA~ 0
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAADJ~ 510
END

IF ~~ THEN BEGIN 311 // from:
  SAY #87251 /* ~It saddens me that a bear is the most intelligent person you're likely to find 'round here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 312 // from:
  SAY #87252 /* ~Shar's teeth. We have traveled to the middle of nowhere on the word of a madman.~ */
  IF ~~ THEN EXTERN ~OHRCOLLU~ 1
END

IF ~~ THEN BEGIN 313 // from:
  SAY #87253 /* ~Now? Now is the time you choose to recognize the foolishness of this effort?~ */
  IF ~~ THEN EXTERN ~OHRCOLLU~ 7
END

IF ~~ THEN BEGIN 314 // from:
  SAY #87254 /* ~And they will present themselves somewhere other than here. Which, not coincidentally, is where we should also be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 315 // from:
  SAY #87255 /* ~This is madness, <CHARNAME>. We should not be here.~ */
  IF ~~ THEN EXTERN ~OHRCOLLU~ 10
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 247
END

IF ~~ THEN BEGIN 316 // from:
  SAY #87256 /* ~Are you finished with this absurd charade now, <CHARNAME>? Because I certainly am.~ */
  IF ~~ THEN REPLY #96262 /* ~Have patience, Viconia. All is not as it seems.~ */ GOTO 317
  IF ~~ THEN REPLY #96263 /* ~It is a charade, but it's not so absurd.~ */ GOTO 321
  IF ~~ THEN REPLY #96264 /* ~Don't be silly, Viconia. Do you not see what I'm doing here?~ */ GOTO 318
END

IF ~~ THEN BEGIN 317 // from: 316.0
  SAY #96265 /* ~You ask me to have patience?~ */
  IF ~~ THEN GOTO 319
END

IF ~~ THEN BEGIN 318 // from: 316.2
  SAY #96266 /* ~You're embracing heresy on your pet monk's behalf—and you're calling me silly, which is possibly an even greater mistake.~ */
  IF ~~ THEN GOTO 319
END

IF ~~ THEN BEGIN 319 // from: 317.0 318.0
  SAY #87257 /* ~No. I have come this far with you, <CHARNAME>, but I'll go no further. This place will feel Shar's wrath, you mark my words. I'll not suffer the same fate as these Twofold fools.~ */
  IF ~~ THEN REPLY #96267 /* ~You're right. Let's get out of here.~ */ DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXIT
  IF ~~ THEN REPLY #96268 /* ~Fools have their uses.~ */ GOTO 320
  IF ~~ THEN REPLY #96269 /* ~Their fate remains to be seen.~ */ GOTO 321
END

IF ~~ THEN BEGIN 320 // from: 319.1 321.1
  SAY #96270 /* ~What are you— Ah.~ */
  IF ~~ THEN GOTO 322
END

IF ~~ THEN BEGIN 321 // from: 316.1 319.2
  SAY #96271 /* ~You clearly see something I don't—or perhaps you simply see what you want to.~ */
  IF ~~ THEN REPLY #96272 /* ~These people have made a terrible mistake. But they are not beyond redemption.~ */ GOTO 328
  IF ~~ THEN REPLY #96273 /* ~Your devotion to the Dark Goddess blinds you to the potential this Twofold Order holds. These monks' faith is weak. They are willing to follow a strong leader. That leader doesn't have to be Darathon.~ */ GOTO 320
  IF ~~ THEN REPLY #96274 /* ~I see an opportunity for power. I'd think you'd be able to appreciate that.~ */ GOTO 322
END

IF ~~ THEN BEGIN 322 // from: 320.0 321.2
  SAY #96275 /* ~I'm beginning to see now. You will use the Selûnite to gain a foothold in the Twofold Order...~ */
  IF ~~ THEN REPLY #96276 /* ~And together, Rasaad and I will redeem the heretics.~ */ GOTO 328
  IF ~~ THEN REPLY #96277 /* ~All the better to destroy it.~ */ GOTO 324
  IF ~~ THEN REPLY #96278 /* ~And once I've got it, I will take it over.~ */ GOTO 323
END

IF ~~ THEN BEGIN 323 // from: 322.2
  SAY #96279 /* ~A new order, serving the will of the Bhaalspawn...~ */
  IF ~~ THEN GOTO 324
END

IF ~~ THEN BEGIN 324 // from: 322.1 323.0
  SAY #96280 /* ~Why didn't you tell me this from the beginning?~ */
  IF ~~ THEN REPLY #96281 /* ~I don't owe you an explanation for my actions.~ */ GOTO 330
  IF ~~ THEN REPLY #96282 /* ~You understand the value of secrets.~ */ GOTO 325
  IF ~~ THEN REPLY #96283 /* ~I'd expect a fool like Rasaad not to understand what I was doing, but I thought it'd be obvious to you.~ */ GOTO 326
END

IF ~~ THEN BEGIN 325 // from: 324.1
  SAY #96284 /* ~I do at that. Very well. I'll continue with you—for now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 326 // from: 324.2
  SAY #96285 /* ~You're too clever by half, <CHARNAME>. I halfway think you just made a justification for this nonsense up on the spot, just to satisfy me.~ */
  IF ~~ THEN REPLY #96286 /* ~And are you satisfied?~ */ GOTO 327
END

IF ~~ THEN BEGIN 327 // from: 326.0
  SAY #96287 /* ~For now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 328 // from: 321.0 322.0
  SAY #96288 /* ~Redemption. They are heretics to Shar and Selûne alike. They will pay for their sins—but I most certainly will not. I will leave this place now. Come with me now, before it's too late.~ */
  IF ~~ THEN REPLY #96289 /* ~I cannot.~ */ GOTO 329
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #96290 /* ~You are as wise as you are beautiful. Let's get the hell out of here.~ */ EXTERN ~RASAADJ~ 528
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #96290 /* ~You are as wise as you are beautiful. Let's get the hell out of here.~ */ EXIT
  IF ~~ THEN REPLY #96291 /* ~I will see this through to the end. I owe Rasaad that much.~ */ GOTO 329
END

IF ~~ THEN BEGIN 329 // from: 328.0 328.3
  SAY #96292 /* ~Then you are a fool. I'll not share your fate. Farewell.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 330 // from: 324.0
  SAY #96293 /* ~Perhaps not. But not explaining your actions very nearly cost you a valuable ally.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 331 // from:
  SAY #87258 /* ~I hope this spells the end of this absurd charade, <CHARNAME>. I know I, for one, am finished with it.~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXIT
END

IF ~~ THEN BEGIN 332 // from:
  SAY #87259 /* ~Wait—you believe the monk? We shall have words about this, <CHARNAME>. Count on it.~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN EXTERN ~OHRMOCOM~ 21
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN EXTERN ~OHRMOCOM~ 22
END

IF ~~ THEN BEGIN 333 // from:
  SAY #87261 /* ~Damn you, <CHARNAME>. I trusted you, and look what you've led me to!~ */
  IF ~~ THEN EXTERN ~OHRMOCOM~ 62
END

IF ~~ THEN BEGIN 334 // from:
  SAY #87262 /* ~What madness is this now? The monk was right, Alorgoth and Darathon are one and the same?~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 642
END

IF ~~ THEN BEGIN 335 // from:
  SAY #87263 /* ~Master Alorgoth! Please, hear my words!~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 11
END

IF ~~ THEN BEGIN 336 // from:
  SAY #87265 /* ~I am Viconia DeVir, a true and loyal servant of Shar.~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 12
END

IF ~~ THEN BEGIN 337 // from:
  SAY #87267 /* ~To Shar and Shar alone, I swear it! I came here only to see the heretics rooted out of their hiding place.~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 13
END

IF ~~ THEN BEGIN 338 // from:
  SAY #87269 /* ~I... I...~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 14
END

IF ~~ THEN BEGIN 339 // from:
  SAY #87270 /* ~Forgive me, <CHARNAME>~ */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
ActionOverride("OHRALOR",EscapeArea())
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 340 // from:
  SAY #87272 /* ~One is more than I am willing to fight on this wretched cult's account. Come, <CHARNAME>—we must flee while there is still time!~ */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 1
END

IF ~~ THEN BEGIN 341 // from:
  SAY #87273 /* ~This fool would not know the back of his hand if it slapped him. His judgment is worthless. Let us be away from here, now!~ */
  IF ~~ THEN EXTERN ~OHRMOCOM~ 48
END

IF ~~ THEN BEGIN 342 // from:
  SAY #87274 /* ~A refreshingly sensible course of action. Let us waste no time in its implementation.~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~RASAADJ~ 575
END

IF ~~ THEN BEGIN 343 // from:
  SAY #87275 /* ~If you expect me to attack the followers of Shar, then I guess you do not know me as I well as I thought.~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~RASAADJ~ 587
END

IF ~~ THEN BEGIN 344 // from:
  SAY #87276 /* ~That is an opportunity that might never come. We must leave now if we've any hope of escaping the Dark Moon.~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~RASAADJ~ 574
END

IF ~~ THEN BEGIN 345 // from:
  SAY #87277 /* ~I'll not cringe in some corner, hoping my own people pass me by. I am leaving now. If this place hasn't dulled your wit to complete insensibility, you will join me.~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~RASAADJ~ 576
END

IF ~~ THEN BEGIN 346 // from:
  SAY #87279 /* ~One is more than I am willing to fight on this wretched cult's account. Come, <CHARNAME>—we must flee while there is still time!~ */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 4
END

IF ~~ THEN BEGIN 347 // from:
  SAY #87280 /* ~This fool would not know the back of his hand if it slapped him. His judgment is worthless. Let us be away from here, now!~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~OHRMOCOM~ 55
END

IF ~~ THEN BEGIN 348 // from:
  SAY #87281 /* ~You are mad, <CHARNAME>! I will not sacrifice myself on the altar of this false goddess, and damn you if you think different!~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~OHRMOCOM~ 59
END

IF ~~ THEN BEGIN 349 // from:
  SAY #87282 /* ~I'll not cringe in some corner, hoping my own people pass me by. I am leaving now. If this place hasn't dulled your wit to complete insensibility, you will join me.~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~OHRMOCOM~ 58
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~OHRMOCOM~ 57
END

IF ~~ THEN BEGIN 350 // from:
  SAY #87283 /* ~You certainly won't stand with me if you remain here.~ */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~OHRMOCOM~ 58
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN DO ~SetGlobalTimer("OHR_TIMER_VICONIA_LEAVES","GLOBAL",60)
~ EXTERN ~OHRMOCOM~ 57
END

IF ~~ THEN BEGIN 351 // from:
  SAY #87284 /* ~Shar's teeth... are about to bite down upon us.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 644
END

IF ~~ THEN BEGIN 352 // from:
  SAY #87261 /* ~Damn you, <CHARNAME>. I trusted you, and look what you've led me to!~ */
  IF ~~ THEN EXTERN ~OHRCOLLU~ 33
END

IF ~~ THEN BEGIN 353 // from:
  SAY #87285 /* ~What madness is this now? The monk was right, Alorgoth and Darathon are one and the same?~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 652
END

IF ~~ THEN BEGIN 354 // from:
  SAY #87285 /* ~What madness is this now? The monk was right, Alorgoth and Darathon are one and the same?~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 17
END

IF ~~ THEN BEGIN 355 // from:
  SAY #87286 /* ~Master Alorgoth! Please, hear my words!~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 19
END

IF ~~ THEN BEGIN 356 // from:
  SAY #87294 /* ~I am Viconia DeVir, a true and loyal servant of Shar.~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 20
END

IF ~~ THEN BEGIN 357 // from:
  SAY #87289 /* ~To Shar and Shar alone, I swear it! I came here only to see the heretics rooted out of their hiding place.~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 21
END

IF ~~ THEN BEGIN 358 // from:
  SAY #87291 /* ~I... I...~ */
  IF ~~ THEN EXTERN ~OHRALOR~ 22
END

IF ~~ THEN BEGIN 359 // from:
  SAY #87292 /* ~Forgive me, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
ActionOverride("OHRALOR",EscapeArea())
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 360 // from:
  SAY #87295 /* ~Please, <CHARNAME>—save the questions till we're well away from here.~ */
  IF ~~ THEN EXTERN ~OHRCOLLU~ 49
END

IF ~~ THEN BEGIN 361 // from:
  SAY #87296 /* ~Damn you for making me choose 'twixt you and my fellow Sharrans, <CHARNAME>!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
ActionOverride("OHRALOR",EscapeArea())
LeaveParty()
Enemy()
~ EXIT
  IF ~  OR(3)
CheckStatGT(Player1,13,CHR)
Global("ViconiaRomanceActive","GLOBAL",1)
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~OHRCOLLU~ 51
END

IF ~~ THEN BEGIN 362 // from:
  SAY #87390 /* ~And in Shar's eyes, I am surely damned.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 655
END

IF ~~ THEN BEGIN 363 // from:
  SAY #87391 /* ~After all he's done, you need to ask? ~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 660
END

IF ~~ THEN BEGIN 364 // from:
  SAY #87393 /* ~How you can spout such platitudes without sickening yourself is beyond me, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 659
END

IF ~~ THEN BEGIN 365 // from:
  SAY #87396 /* ~The man who turned to a false goddess offers a purpose. That is rich.~ */
  IF ~~ THEN EXTERN ~OHRMOCOM~ 69
END

IF ~~ THEN BEGIN 366 // from:
  SAY #87399 /* ~He's not fit to lead a flock of sheep—not that these sheep seem particular about their shepherd.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 674
END

IF ~~ THEN BEGIN 367 // from:
  SAY #87401 /* ~This prancing fool is not worthy to stand with a beaten dog, much less us. For your sake, <CHARNAME>, I shall tolerate his presence... for now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 368 // from:
  SAY #87402 /* ~You cannot be serious, <CHARNAME>. His heart has done nothing BUT lead him wrong.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 669
END

IF ~~ THEN BEGIN 369 // from:
  SAY #87404 /* ~Who better? Alorgoth invented this ridiculous cult, after all. Why shouldn't his hand-chosen pawn lead it?~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 681
END

IF ~~ THEN BEGIN 370 // from:
  SAY #87434 /* ~If it rids us of the monk, you can count me as for it.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 700
END

IF ~~ THEN BEGIN 371 // from:
  SAY #87435 /* ~Still they sing their fool goddess's praises. Unbelievable. And I mean that in every possible way. ~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 701
END

IF ~~ THEN BEGIN 372 // from:
  SAY #87436 /* ~After all he's done, you need to ask? ~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 706
END

IF ~~ THEN BEGIN 373 // from:
  SAY #87437 /* ~How you can spout such trite clichés without sickening yourself is beyond me, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 705
END

IF ~~ THEN BEGIN 374 // from:
  SAY #87438 /* ~Not that you could fall much further.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 705
END

IF ~~ THEN BEGIN 375 // from:
  SAY #87439 /* ~Rasaad? He couldn't lead a flock of sheep—not that this flock is picky when it comes to their shepherd.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 709
END

IF ~~ THEN BEGIN 376 // from:
  SAY #87440 /* ~Seriously? His heart has brought him nothing but grief and despair thus far.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 713
END

IF ~~ THEN BEGIN 377 // from:
  SAY #87441 /* ~This prancing fool is not worthy to stand with a beaten dog, much less with us. For your sake <CHARNAME>, I shall tolerate his presence... for now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 427 425 420 419 414 410 even though they appear after this state */
~  Global("cd_viccy_oh4000","LOCALS",2)
~ THEN BEGIN 378 // from:
  SAY #96134 /* ~A word in private, <CHARNAME>?~ */
  IF ~~ THEN REPLY #96135 /* ~Of course, Viconia.~ */ DO ~SetGlobal("cd_viccy_oh4000","LOCALS",3)
~ GOTO 381
  IF ~~ THEN REPLY #96136 /* ~Is this really the time?~ */ DO ~SetGlobal("cd_viccy_oh4000","LOCALS",3)
~ GOTO 379
  IF ~~ THEN REPLY #96137 /* ~Not now.~ */ DO ~SetGlobal("cd_viccy_oh4000","LOCALS",3)
~ GOTO 379
END

IF ~~ THEN BEGIN 379 // from: 378.1 378.2
  SAY #96138 /* ~We can talk now, or never again.~ */
  IF ~~ THEN REPLY #96139 /* ~I guess we'll talk now, then.~ */ GOTO 381
  IF ~~ THEN REPLY #96140 /* ~Very well. What do you want?~ */ GOTO 381
  IF ~~ THEN REPLY #96141 /* ~I might live without your nagging? A tempting prospect...~ */ GOTO 380
END

IF ~~ THEN BEGIN 380 // from: 379.2
  SAY #96142 /* ~This is no laughing matter!~ */
  IF ~~ THEN GOTO 381
END

IF ~~ THEN BEGIN 381 // from: 378.0 379.0 379.1 380.0
  SAY #96143 /* ~You must realize this Twofold Heresy is nonsense. You do realize that, don't you?~ */
  IF ~~ THEN REPLY #96144 /* ~Of course it's nonsense. All religion is.~ */ GOTO 399
  IF ~~ THEN REPLY #96145 /* ~You're too quick to discount alternative points of view.~ */ GOTO 382
  IF ~~ THEN REPLY #96146 /* ~Of course.~ */ GOTO 396
END

IF ~~ THEN BEGIN 382 // from: 381.1
  SAY #96147 /* ~And you're too quick to consider them. Any fool can claim to speak for the gods.~ */
  IF ~~ THEN REPLY #96148 /* ~If they don't actually speak for the gods, I trust the gods would deal with them in short order.~ */ GOTO 383
  IF ~~ THEN REPLY #96149 /* ~Too true. What makes you think Alorgoth speaks the truth while Collus Darathon does not? Is there any difference between them, really?~ */ GOTO 384
  IF ~~ THEN REPLY #96150 /* ~And some of them actually do so.~ */ GOTO 401
END

IF ~~ THEN BEGIN 383 // from: 382.0
  SAY #96151 /* ~Perhaps, if and when they notice. And when they do, they might treat the servants as they do the master.~ */
  IF ~~ THEN REPLY #96153 /* ~Bring them on. I have no fear of the gods.~ */ GOTO 402
END

IF ~~ THEN BEGIN 384 // from: 382.1
  SAY #96154 /* ~Alorgoth is the Doom Bringer—a champion of Shar. By promoting his heresy, Collus Darathon also brings doom, though he may not realize it.~ */
  IF ~~ THEN GOTO 385
END

IF ~~ THEN BEGIN 385 // from: 384.0 399.2 401.0 402.0
  SAY #96155 /* ~Rasaad is a broken man—you must see that. And you must abandon his idiot quest before it's too late.~ */
  IF ~~ THEN REPLY #96156 /* ~Rasaad is a friend. I'll not abandon him.~ */ GOTO 393
  IF ~~ THEN REPLY #96157 /* ~I'm not ON his idiot quest.~ */ GOTO 387
  IF ~~ THEN REPLY #96158 /* ~Oh, Viconia. You think you're so very clever, and yet you're so, so blind.~ */ GOTO 386
END

IF ~~ THEN BEGIN 386 // from: 385.2
  SAY #96159 /* ~I'm not the one walking toward destruction with their arms open to embrace it.~ */
  IF ~~ THEN REPLY #96160 /* ~I seek only enlightenment.~ */ GOTO 403
  IF ~~ THEN REPLY #96161 /* ~I embrace the power this cult has to offer. Not its lunatic teachings.~ */ GOTO 388
  IF ~~ THEN REPLY #96162 /* ~Are you so naive? Do you truly think me so foolish?~ */ GOTO 387
END

IF ~~ THEN BEGIN 387 // from: 385.1 386.2 396.2
  SAY #96163 /* ~What?~ */
  IF ~~ THEN REPLY #96164 /* ~I'm playing a game, Viconia. I want to see how far Rasaad will go in his quest for vengeance.~ */ GOTO 389
  IF ~~ THEN REPLY #96165 /* ~I don't believe the heresy. That doesn't mean I can't exploit it.~ */ GOTO 388
END

IF ~~ THEN BEGIN 388 // from: 386.1 387.1 397.1 398.0
  SAY #96166 /* ~You seek to manipulate the cult...~ */
  IF ~~ THEN REPLY #96167 /* ~Now you're getting it.~ */ GOTO 389
  IF ~~ THEN REPLY #96168 /* ~By the time this is over, they'll fetch my slippers.~ */ GOTO 389
  IF ~~ THEN REPLY #96169 /* ~Of course. What else could I be doing?~ */ GOTO 389
END

IF ~~ THEN BEGIN 389 // from: 387.0 388.0 388.1 388.2 397.0
  SAY #96170 /* ~Oh... This I like.~ */
  IF ~~ THEN REPLY #96171 /* ~I thought you might.~ */ GOTO 391
  IF ~~ THEN REPLY #96172 /* ~So you'll do this thing with me?~ */ GOTO 390
  IF ~~ THEN REPLY #96173 /* ~Good. I trust we'll not have to speak of this again?~ */ GOTO 390
END

IF ~~ THEN BEGIN 390 // from: 389.1 389.2
  SAY #96174 /* ~If what you say is true, I am with you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 391 // from: 389.0
  SAY #96175 /* ~All right, <CHARNAME>. I am with you, for now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 392 // from: 393.0 403.0 404.0
  SAY #96176 /* ~Me or the monk, <CHARNAME>. Make your choice.~ */
  IF ~~ THEN REPLY #96177 /* ~If I must choose, I choose you, of course.~ */ GOTO 395
  IF ~~ THEN REPLY #96178 /* ~Farewell, Viconia.~ */ GOTO 394
END

IF ~~ THEN BEGIN 393 // from: 385.0
  SAY #96179 /* ~Then you would abandon me.~ */
  IF ~~ THEN REPLY #96180 /* ~Not willingly.~ */ GOTO 392
END

IF ~~ THEN BEGIN 394 // from: 392.1
  SAY #96181 /* ~Madness—! When you come to your senses—if you survive long enough to come to your senses—you know where to find me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 395 // from: 392.0
  SAY #96182 /* ~You've made the right move.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 396 // from: 381.2 399.1 400.0
  SAY #96183 /* ~Then why do you invite our destruction by humoring the monk's foolishness?~ */
  IF ~~ THEN REPLY #96184 /* ~Is that what you think I'm doing?~ */ GOTO 397
  IF ~~ THEN REPLY #96185 /* ~Every <PRO_GIRLBOY> needs a hobby.~ */ GOTO 404
  IF ~~ THEN REPLY #96186 /* ~Are you so naive? Do you truly think me so foolish?~ */ GOTO 387
END

IF ~~ THEN BEGIN 397 // from: 396.0
  SAY #96187 /* ~It certainly appears that way.~ */
  IF ~~ THEN REPLY #96188 /* ~I'm playing a game, Viconia. I want to see how far Rasaad will go in his quest for vengeance.~ */ GOTO 389
  IF ~~ THEN REPLY #96189 /* ~I don't believe the heresy. That doesn't mean I can't exploit it.~ */ GOTO 388
  IF ~~ THEN REPLY #96190 /* ~Appearances can be deceiving. It's my favorite thing about them.~ */ GOTO 398
END

IF ~~ THEN BEGIN 398 // from: 397.2
  SAY #96191 /* ~But why would you— Oh. I think I understand.~ */
  IF ~~ THEN GOTO 388
END

IF ~~ THEN BEGIN 399 // from: 381.0
  SAY #96192 /* ~Watch yourself, <CHARNAME>.~ */
  IF ~~ THEN REPLY #96193 /* ~Forgive me, Viconia. I forgot who I was talking to.~ */ GOTO 400
  IF ~~ THEN REPLY #96194 /* ~Oh, loosen up. I was just trying to point out that I don't believe the heresy.~ */ GOTO 396
  IF ~~ THEN REPLY #96195 /* ~Don't take that tone with me, drow.~ */ GOTO 385
END

IF ~~ THEN BEGIN 400 // from: 399.0
  SAY #96196 /* ~So you believe the heresy is foolishness.~ */
  IF ~~ THEN GOTO 396
END

IF ~~ THEN BEGIN 401 // from: 382.2
  SAY #96197 /* ~Some. But not this Darathon.~ */
  IF ~~ THEN GOTO 385
END

IF ~~ THEN BEGIN 402 // from: 383.0
  SAY #96198 /* ~Shar's teeth! You're as mad as the monk!~ */
  IF ~~ THEN GOTO 385
END

IF ~~ THEN BEGIN 403 // from: 386.0
  SAY #96199 /* ~And you think you'll find it in this heresy? You're as mad as Rasaad!~ */
  IF ~~ THEN GOTO 392
END

IF ~~ THEN BEGIN 404 // from: 396.1
  SAY #96200 /* ~You and Rasaad deserve each other, <CHARNAME>. You're both utterly mad.~ */
  IF ~~ THEN GOTO 392
END

IF ~~ THEN BEGIN 405 // from:
  SAY #86557 /* ~A false goddess and the wrath of TWO orders of warrior monks. What more could you want?~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 309
END

IF ~~ THEN BEGIN 406 // from:
  SAY #96104 /* ~And now I'll send you to them, fool!~ */
  IF ~~ THEN DO ~SetGlobal("OHRCUT01","AR2000",2)
ActionOverride("OHRSSM01",Enemy())
ActionOverride("OHRTREYA",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 407 // from:
  SAY #80826 /* ~That is the best idea I've heard all <DAYNIGHTALL>.~ */
  IF ~~ THEN EXTERN ~OHRBULL1~ 5
END

IF ~~ THEN BEGIN 408 // from:
  SAY #74684 /* ~I care nothing for weddings anymore. Four were more than enough.~ */
  IF ~~ THEN REPLY #74685 /* ~That's what they all say.~ */ EXTERN ~OHDDOOR1~ 1
  IF ~~ THEN REPLY #74686 /* ~Come now, Viconia. Even you must entertain the possibility of love.~ */ GOTO 409
END

IF ~~ THEN BEGIN 409 // from: 408.1
  SAY #74687 /* ~I know the reality of men's lust, <CHARNAME>. I'll believe in love when I see it.~ */
  IF ~~ THEN EXTERN ~OHDDOOR1~ 1
END

IF WEIGHT #5 ~  Global("OHD_GORGE_NTRJEX","OH5100",1)
~ THEN BEGIN 410 // from:
  SAY #75733 /* ~Remind me again why I'm here, <CHARNAME>?~ */
  IF ~  !IfValidForPartyDialogue("dorn")
!IfValidForPartyDialogue("neera")
!IfValidForPartyDialogue("hexxat")
~ THEN REPLY #75734 /* ~I'm having trouble remembering myself, Viconia.~ */ DO ~SetGlobal("OHD_GORGE_NTRJEX","OH5100",2)
~ EXIT
  IF ~  !IfValidForPartyDialogue("dorn")
!IfValidForPartyDialogue("neera")
IfValidForPartyDialogue("hexxat")
~ THEN REPLY #75734 /* ~I'm having trouble remembering myself, Viconia.~ */ EXTERN ~HEXXATJ~ 2
  IF ~  !IfValidForPartyDialogue("dorn")
IfValidForPartyDialogue("neera")
~ THEN REPLY #75734 /* ~I'm having trouble remembering myself, Viconia.~ */ EXTERN ~NEERAJ~ 15
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #75734 /* ~I'm having trouble remembering myself, Viconia.~ */ EXTERN ~DORNJ~ 502
END

IF ~~ THEN BEGIN 411 // from:
  SAY #77139 /* ~The demon speaks true. Its kind are powerless to break an oath, once made.~ */
  IF ~~ THEN REPLY #77140 /* ~So you'll swear an oath to give us the sword, the summoning stones, the wealth, and also let us proceed unhindered through the gorge?~ */ EXTERN ~OHDXACH~ 32
END

IF ~~ THEN BEGIN 412 // from:
  SAY #77142 /* ~The tanar'ri speaks true. Its kind are powerless to break an oath, once made.~ */
  IF ~~ THEN REPLY #77143 /* ~So you'll swear an oath to give us the sword, the stones, and great wealth?~ */ EXTERN ~OHDXACH~ 31
END

IF ~~ THEN BEGIN 413 // from:
  SAY #77339 /* ~Curse you, Dorn! You've brought a marilith down on our heads.~ */
  IF ~~ THEN REPLY #77340 /* ~Calm yourself, Viconia. ~ */ DO ~SetGlobal("ohd_azothet_reveal","OH5120",1)
~ EXIT
END

IF WEIGHT #6 ~  Global("OHD_ritual_interjects","GLOBAL",1)
~ THEN BEGIN 414 // from:
  SAY #77501 /* ~Reminds me of home...~ */
  IF ~~ THEN DO ~SetGlobal("OHD_ritual_interjects","GLOBAL",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("imoen2")
~ THEN EXTERN ~IMOEN2J~ 56
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 771
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGANJ~ 236
  IF ~  IfValidForPartyDialogue("keldorn")
~ THEN EXTERN ~KELDORJ~ 266
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYGARJ~ 129
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERAJ~ 17
END

IF ~~ THEN BEGIN 415 // from:
  SAY #74804 /* ~Dorn's right. If people find out what we've been party to, we're done for. It's not like they'll give a drow the benefit of any doubt.~ */
  IF ~~ THEN EXTERN ~OHDBRIDE~ 0
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~EDWINJ~ 198
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGANJ~ 239
END

IF ~~ THEN BEGIN 416 // from:
  SAY #74804 /* ~Dorn's right. If people find out what we've been party to, we're done for. It's not like they'll give a drow the benefit of any doubt.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 538
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~EDWINJ~ 199
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGANJ~ 240
END

IF ~~ THEN BEGIN 417 // from:
  SAY #74847 /* ~Well, that was some enjoyable sport. More fun than a barrel of monkeys.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 318
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~EDWINJ~ 200
END

IF ~~ THEN BEGIN 418 // from:
  SAY #96587 /* ~You're not <CHARNAME>'s type, half-orc. He prefers a more tender embrace.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 123
END

IF WEIGHT #7 ~  Global("OHD_sexreactions","GLOBAL",1)
~ THEN BEGIN 419 // from:
  SAY #96639 /* ~Ula t'yin, wael. You disgust me. ~ */
  IF ~~ THEN DO ~SetGlobal("OHD_sexreactions","GLOBAL",2)
SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~RASAADJ~ 772
  IF ~  IfValidForPartyDialogue("hexxat")
OR(2)
Global("HexxatRomanceActive","GLOBAL",1)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~HEXXATJ~ 3
  IF ~  IfValidForPartyDialogue("neera")
OR(2)
Global("NeeraRomanceActive","GLOBAL",1)
Global("NeeraRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~NEERAJ~ 19
  IF ~  IfValidForPartyDialogue("jaheira")
OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~JAHEIRAJ~ 541
  IF ~  IfValidForPartyDialogue("aerie")
OR(2)
Global("AerieRomanceActive","GLOBAL",1)
Global("AerieRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~AERIEJ~ 227
  IF ~  IfValidForPartyDialogue("anomen")
OR(2)
Global("AnomenRomanceActive","GLOBAL",1)
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~ANOMENJ~ 325
END

IF WEIGHT #8 ~  Global("OHD_viconiaconflict","GLOBAL",2)
~ THEN BEGIN 420 // from:
  SAY #100128 /* ~The half-orc has taken an interest in you.~ */
  IF ~~ THEN REPLY #100133 /* ~He has?~ */ DO ~SetGlobal("OHD_viconiaconflict","GLOBAL",3)
~ GOTO 421
  IF ~~ THEN REPLY #100134 /* ~Yes. I noticed. It's kind of hard to miss, really.~ */ DO ~SetGlobal("OHD_viconiaconflict","GLOBAL",3)
~ GOTO 421
  IF ~~ THEN REPLY #100135 /* ~As I have in him.~ */ DO ~SetGlobal("OHD_viconiaconflict","GLOBAL",3)
~ GOTO 424
END

IF ~~ THEN BEGIN 421 // from: 420.0 420.1
  SAY #100129 /* ~Do you return his—let's call them affections?~ */
  IF ~~ THEN REPLY #100136 /* ~Don't be ridiculous.~ */ DO ~SetGlobal("DornRomanceActive","GLOBAL",3)
~ GOTO 422
  IF ~~ THEN REPLY #100137 /* ~If you want to call them affections, then I don't know the answer.~ */ DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ GOTO 423
  IF ~~ THEN REPLY #100138 /* ~There's something about him I find hard to resist...~ */ DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ GOTO 424
END

IF ~~ THEN BEGIN 422 // from: 421.0
  SAY #100130 /* ~You are not completely senseless, then. Good.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 423 // from: 421.1
  SAY #100131 /* ~That you would even consider the kitrye-cretok proves your idiocy. We are through, abbil.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 424 // from: 420.2 421.2
  SAY #100132 /* ~I should have known. That you would consider the kitrye-cretok proves your idiocy. We are through, abbil.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 ~  Global("OHH_mazestart","OH7000",1)
~ THEN BEGIN 425 // from:
  SAY #80979 /* ~You bring me to such interesting places, <CHARNAME>.~ */
  IF ~  !IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~OHHFAK~ 28
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGANJ~ 243
END

IF ~~ THEN BEGIN 426 // from:
  SAY #84504 /* ~Most things do.~ */
  IF ~~ THEN EXTERN ~OHHSTONE~ 1
END

IF WEIGHT #10 ~  Global("OHH_raffiyah","OH7200",1)
~ THEN BEGIN 427 // from:
  SAY #84249 /* ~Damn you, <CHARNAME>! I spend years avoiding Lolth and her servants, and you deliver me to this?~ */
  IF ~~ THEN EXTERN ~OHHRAFFI~ 0
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JANJ~ 197
END

IF ~~ THEN BEGIN 428 // from:
  SAY #93411 /* ~You surprise me, wild mage—we so seldom agree! I too would have sought revenge, the moment I learned of his betrayal.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 59
END

IF ~~ THEN BEGIN 429 // from:
  SAY #90283 /* ~Indulge your sentimentality if you must, <CHARNAME>, but don't expect me to respect your decision.~ */
  IF ~~ THEN DO ~AddJournalEntry(94465,QUEST)
~ EXIT
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~ANOMENJ~ 351
END
