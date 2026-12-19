// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BYSTAND2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BYSTAND2~

IF ~!GlobalTimerExpired("Bystander","GLOBAL")
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)~ THEN BEGIN 0 // from:
  SAY #14848 /* ~Greetings to you. Did you have aught to do with the spectacle that I just witnessed, hm? No doubt more warring peasants in that guild business.~ */
  IF ~~ THEN REPLY #14849 /* ~Um... of a sort, I suppose so. That wizard who was taken away... do you know who he is?~ */ GOTO 20
  IF ~~ THEN REPLY #14850 /* ~In a way, perhaps. Can you tell me where I am?~ */ GOTO 3
  IF ~~ THEN REPLY #14851 /* ~I'm a friend of the woman that was taken with the wizard. Do you know who took them and where they went?~ */ GOTO 14
  IF ~~ THEN REPLY #14852 /* ~Did you see what happened?~ */ GOTO 15
  IF ~~ THEN REPLY #44976 /* ~Why do you mention guilds? Is this not excitement enough?~ */ GOTO 18
  IF ~~ THEN REPLY #14853 /* ~None of your business. Excuse me.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.5
  SAY #14854 /* ~Hmph. I suppose one should expect such manners from an outlander.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 20.0
  SAY #14855 /* ~How one gets a license from the Cowled Wizards to use magic I do not know, although I imagine someone in the Government District must.~ */
  IF ~~ THEN REPLY #14859 /* ~The Cowled Wizards? Are they the ones who took Imoen and the wizard? Where did they go?~ */ GOTO 14
  IF ~~ THEN REPLY #14860 /* ~Could you tell me where I am?~ */ GOTO 3
  IF ~~ THEN REPLY #14861 /* ~Did you see everything that happened here?~ */ GOTO 15
  IF ~~ THEN REPLY #44977 /* ~Did you say something about guilds? Why would you mention that?~ */ GOTO 18
  IF ~~ THEN REPLY #14862 /* ~Excuse me, I must be going.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.1 4.1 9.1 11.1 12.1 19.1
  SAY #14856 /* ~Ah, I thought you must be outlanders from your accent and garb. Welcome to Athkatla, the City of Coin.~ */
  IF ~~ THEN REPLY #14864 /* ~Athkatla? The capital of Amn? Ummm... you wouldn't know who the wizard was that was taken away, would you?~ */ GOTO 20
  IF ~~ THEN REPLY #14865 /* ~Athkatla? Hm. Do you know who those men were that took the wizard and my friend? Where might they have gone?~ */ GOTO 14
  IF ~~ THEN REPLY #14866 /* ~I see. Did you happen to witness everything that happened here?~ */ GOTO 15
  IF ~~ THEN REPLY #44978 /* ~Did you mention guilds? Why? Are they as violent as the display here?~ */ GOTO 18
  IF ~~ THEN REPLY #14867 /* ~I must be going. Excuse me.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 14.2 17.0
  SAY #14857 /* ~Undue practice of magic is forbidden here, naturally. Where the wizards would take your friend, however, I do not know.~ */
  IF ~~ THEN REPLY #14868 /* ~Well, I have no doubt in my mind that that wizard is a criminal to begin with. Do you know who he is?~ */ GOTO 20
  IF ~~ THEN REPLY #14869 /* ~And where might "here" be? Can you tell me where I am?~ */ GOTO 3
  IF ~~ THEN REPLY #14870 /* ~Did you happen to see everything that happened?~ */ GOTO 15
  IF ~~ THEN REPLY #44982 /* ~You mentioned guilds? Why would you associate that with the violence here?~ */ GOTO 18
  IF ~~ THEN REPLY #14871 /* ~Excuse me, I must be going.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 15.0
  SAY #14858 /* ~The fire and lightning had us all running, and much of the promenade here has been destroyed. It is good that the wizard was arrested for his recklessness.~ */
  IF ~~ THEN REPLY #14872 /* ~The promenade?~ */ GOTO 16
  IF ~~ THEN REPLY #14873 /* ~The men in black who attacked the wizard, do you know who they were?~ */ GOTO 8
  IF ~~ THEN REPLY #14874 /* ~You wouldn't happen to know who that wizard is, would you?~ */ GOTO 20
  IF ~~ THEN REPLY #14875 /* ~He was arrested, yes, and so was a friend of mine. Do you know who arrested them and where they went?~ */ GOTO 14
  IF ~~ THEN REPLY #44983 /* ~You mentioned guilds? Why would you associate that with the violence here?~ */ GOTO 18
  IF ~~ THEN REPLY #14876 /* ~Well, I must find my way. Excuse me.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.4 3.4 4.4 5.5 7.4 8.4 11.5 19.4
  SAY #14863 /* ~Very well. A good business to you, my <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 16.0
  SAY #14877 /* ~If you are looking for more answers, you will find others of your ilk at a place called the Copper Coronet in the slums. No disrespect intended, naturally.~ */
  IF ~~ THEN REPLY #14879 /* ~I see. That wizard who was taken, do you know who he is?~ */ GOTO 20
  IF ~~ THEN REPLY #14880 /* ~I'm a friend of the girl who was taken away with the wizard. Do you know who took them and where they went?~ */ GOTO 14
  IF ~~ THEN REPLY #14881 /* ~Might you know who those men in black who attacked the wizard were?~ */ GOTO 8
  IF ~~ THEN REPLY #44984 /* ~You mentioned guilds? Why would you associate that with the violence here?~ */ GOTO 18
  IF ~~ THEN REPLY #14882 /* ~Perhaps I'll head there. Good day to you.~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 5.1 7.2
  SAY #14878 /* ~I suspect that those men were Shadow Thieves, in fact, from the local guild. Why they would attack a wizard, however, I have no idea.~ */
  IF ~~ THEN REPLY #14883 /* ~I see. That wizard who was taken, do you know who he is?~ */ GOTO 20
  IF ~~ THEN REPLY #14884 /* ~I'm a friend of the girl who was taken away with the wizard. Do you know who took them and where they went?~ */ GOTO 14
  IF ~~ THEN REPLY #14885 /* ~You mentioned something about a "promenade." What is that?~ */ GOTO 16
  IF ~~ THEN REPLY #44985 /* ~You mentioned guilds? Why would you associate that with the violence here?~ */ GOTO 18
  IF ~~ THEN REPLY #14886 /* ~Well, I'll have to find out. Good day.~ */ GOTO 6
END

IF ~!GlobalTimerExpired("Bystander","GLOBAL")
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)~ THEN BEGIN 9 // from:
  SAY #14887 /* ~Who are you then? More agitators to increase the destruction already wrought here? From a lowly guild of evil, no doubt. I'll call the guards!~ */
  IF ~~ THEN REPLY #14888 /* ~We are here to do no harm. That wizard who was taken away... do you know who he is?~ */ GOTO 20
  IF ~~ THEN REPLY #14889 /* ~No need, my lady. Can you tell me where I am?~ */ GOTO 3
  IF ~~ THEN REPLY #14890 /* ~I'm a friend of the girl who was taken away with the wizard. Do you know who took them and where they went?~ */ GOTO 14
  IF ~~ THEN REPLY #14891 /* ~It is not. Did you see what happened?~ */ GOTO 15
  IF ~~ THEN REPLY #44986 /* ~You mentioned guilds? Why would you associate that with the violence here?~ */ GOTO 18
  IF ~~ THEN REPLY #14893 /* ~Do as you will. I'll be on my way.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.5
  SAY #14894 /* ~Fie and good riddance, then.~ */
  IF ~~ THEN EXIT
END

IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)~ THEN BEGIN 11 // from:
  SAY #14895 /* ~Yes? Is there something I can help you with, my <LADYLORD>?~ */
  IF ~~ THEN REPLY #14896 /* ~Not to be a bother, but could you tell me if you know who the wizard is who was taken away?~ */ GOTO 20
  IF ~~ THEN REPLY #14897 /* ~Could you perhaps tell me where I am?~ */ GOTO 3
  IF ~~ THEN REPLY #14899 /* ~I'm a friend of the girl who was taken away with the wizard. Do you know who took them and where they went?~ */ GOTO 14
  IF ~~ THEN REPLY #14900 /* ~Did you see much of what happened earlier?~ */ GOTO 15
  IF ~~ THEN REPLY #44987 /* ~You mentioned guilds? Why would you associate that with the violence here?~ */ GOTO 18
  IF ~~ THEN REPLY #14901 /* ~No, thank you. I'll be on my way.~ */ GOTO 6
END

IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)~ THEN BEGIN 12 // from:
  SAY #14902 /* ~Yes, what is it? I'll thank you not to bother me.~ */
  IF ~~ THEN REPLY #14903 /* ~Could you tell me if you know who the wizard is who was taken away?~ */ GOTO 20
  IF ~~ THEN REPLY #14904 /* ~Could you perhaps tell me where I am?~ */ GOTO 3
  IF ~~ THEN REPLY #14906 /* ~I'm a friend of the girl who was taken away with the wizard. Do you know who took them and where they went?~ */ GOTO 14
  IF ~~ THEN REPLY #14907 /* ~Did you see much of what happened earlier?~ */ GOTO 15
  IF ~~ THEN REPLY #44988 /* ~You mentioned guilds? Why would you associate that with the violence here?~ */ GOTO 18
  IF ~~ THEN REPLY #14908 /* ~I'll do as I wish. Good day.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.5
  SAY #14909 /* ~Hmph!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 0.2 2.0 3.1 5.3 7.1 8.1 9.2 11.2 12.2 19.2
  SAY #24991 /* ~The girl was a friend of yours? Well, she was a spellcaster, and so both she and the other were taken away by the Cowled Wizards.~ */
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 312
  IF ~!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 68
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")~ THEN GOTO 4
END

IF ~~ THEN BEGIN 15 // from: 0.3 2.2 3.2 4.2 9.3 11.3 12.3 19.3
  SAY #24994 /* ~Not much, my <PRO_LADYLORD>. Everyone here in the promenade was quite frightened when the wizard began fighting those men, the ones in black.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 16 // from: 5.0 8.2
  SAY #24995 /* ~Yes. You are in Waukeen's Promenade, in Athkatla. You ARE new here, as I suspected.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 17 // from:
  SAY #38775 /* ~No, tall one. The Cowled Wizards. They are permitted by the council to use their foul arts... they watch for any signs of sorcery here in the city.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 18 // from: 0.4 2.3 3.3 4.3 5.4 7.3 8.3 9.4 11.4 12.4
  SAY #44990 /* ~I am not as distanced from the workings of the city as some nobles might be. I have heard the mutterings of our stable boy and his kin.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #44991 /* ~Thieves rule the nights and war against those that would take it from them. It would not be unusual for it to spill unto the day.~ */
  IF ~~ THEN REPLY #44992 /* ~Could you tell me if you know the wizard who was taken away from here?~ */ GOTO 20
  IF ~~ THEN REPLY #44993 /* ~Could you perhaps tell me where I am?~ */ GOTO 3
  IF ~~ THEN REPLY #44994 /* ~I'm a friend of the girl who was taken from here. Do you know who took her?~ */ GOTO 14
  IF ~~ THEN REPLY #44995 /* ~Did you see much of what happened earlier?~ */ GOTO 15
  IF ~~ THEN REPLY #44996 /* ~Thank you. I'll be on my way.~ */ GOTO 6
END

IF ~~ THEN BEGIN 20 // from: 0.0 3.0 4.0 5.2 7.0 8.0 9.0 11.0 12.0 19.0
  SAY #61117 /* ~I'm afraid not. Anyone who practices magic without a license does it in seclusion. The Cowled Wizards arrest those who don't, such as your mysterious wizard.~ */
  IF ~~ THEN GOTO 2
END
