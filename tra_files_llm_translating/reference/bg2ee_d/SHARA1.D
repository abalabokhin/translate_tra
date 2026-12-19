// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHARA1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHARA1~

IF ~~ THEN BEGIN 0 // from:
  SAY #21895 /* ~Oh, I doubt very much you will be able to infiltrate them quietly. The Shadow Thieves probably already know of your treachery.~ */
  IF ~~ THEN REPLY #21899 /* ~I am not unknown to them, I am just... elusive. No, I think you will find that you will be unwelcome. Actually, you will more likely be attacked on sight.~ */ GOTO 1
  IF ~~ THEN REPLY #21900 /* ~We tried to stop the beholder, but we have lost the senses he gifted to us for taking our eyes. We are truly blind, stumbling in our efforts to stop this evil!~ */ GOTO 2
  IF ~~ THEN REPLY #21901 /* ~I do not like to waste blood, though I may bid others to do it. I think you will find your assault intensely violent. Likely they already know your treachery.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21902 /* ~I am here for the same purpose, though I must retrieve a rod from below first.~ */
  IF ~~ THEN REPLY #21903 /* ~Just how were you planning on stopping the beholder?~ */ GOTO 5
  IF ~~ THEN REPLY #21904 /* ~That's very nice, but I have business to attend to.~ */ GOTO 8
  IF ~~ THEN REPLY #21905 /* ~But how am I to be of use if I am revealed as an enemy? ~ */ GOTO 3
  IF ~~ THEN REPLY #21925 /* ~You're finished, slaver! Turn yourself in to the authorities.~ */ GOTO 6
  IF ~~ THEN REPLY #21926 /* ~Yes, I was to offer a... relationship... to oppose your current employers, but I do not think it will be available to you after all...~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.0 4.0 4.2 6.0 7.0
  SAY #21906 /* ~What?! I thought this was to be a secret endeavor.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #21907 /* ~There will be other things for you to do in time. These little chores are only the preliminary. I will speak of others later. ~ */
  IF ~~ THEN REPLY #21908 /* ~As you wish, my <PRO_LADYLORD>. There is little we could do to stop you. I pray your task is not to retrieve the rod from below only to give it to the beholder!~ */ GOTO 2
  IF ~~ THEN REPLY #21909 /* ~Secret from the guards, perhaps, but the Shadow Thieves miss very little, especially among their own. This assault will be basic, and not all that secretive.~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #21910 /* ~And if I were here to do just that?~ */
  IF ~~ THEN REPLY #21911 /* ~I may get the rod, but that doesn't mean I'm going to give it to the beholder.~ */ GOTO 2
  IF ~~ THEN REPLY #21912 /* ~I leave you. When you have done as I have asked, you shall find me in the complex below. Simply enter through this door. Until then, farewell and good fortune.~ */ GOTO 10
  IF ~~ THEN REPLY #21913 /* ~Out of my way. As I said, I'll do as I wish.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #21914 /* ~You! How dare you! We were doin' good business in this town before you took out my partner, Lehtinan at the Copper Coronet! Why are you out to ruin me?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.3
  SAY #21915 /* ~You have arrived. That is fortunate. I was about to discipline Valen. Eh, perhaps I will anyway; it shows that I care. Now then, let's have a look at you. Oh dear, not good at all.~ [BODHIX03] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 1.4
  SAY #21916 /* ~When I was the high priest for the Unseeing Eye, I discovered that its purpose for coming here was to gain the powerful artifact below.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 8 // from: 1.1
  SAY #21917 /* ~Quiet, you slaver scum! You brought ruin upon yourself.~ */
  IF ~~ THEN GOTO 9
END

IF ~False()~ THEN BEGIN 9 // from: 2.0 8.0
  SAY #21918 /* ~It is protected against intrusion by powerful magic and beasts that live in the caverns. Many of the beholder's followers have perished trying to retrieve it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.1 4.1 11.1
  SAY #21919 /* ~These dregs could nary be called persons! This is no different than trading in cattle! Speakin' of which, it's about time you were butchered!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 11 // from:
  SAY #21920 /* ~Valen said something about a business opportunity? ~ */
  IF ~~ THEN REPLY #21923 /* ~Reasons don't matter to the dead. ~ */ EXIT
  IF ~~ THEN REPLY #21924 /* ~I know, my <PRO_LADYLORD>, that the beholder has the other half of the rod! If he were to acquire this half, he would be capable of wreaking terrible destruction!~ */ GOTO 10
END

IF ~False()~ THEN BEGIN 12 // from:
  SAY #21921 /* ~What would you have of me in this place? ~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 13 // from:
  SAY #21922 /* ~I care not for your personal critique. Make your offer and make it quick.~ */
  IF ~~ THEN EXIT
END
