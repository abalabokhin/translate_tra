// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAYLOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAYLOS~

IF ~NumTimesTalkedTo(0)
!Dead("Caehan")
!StateCheck("Caehan",STATE_SLEEPING)
!Dead("Bodfgt03")
!StateCheck("Bodfgt03",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #34959 /* ~Who are you? Damn, I knew we'd be followed!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #34962 /* ~Could be, I suppose. You there! What are you doing here? Speak, and be quick about it.~ */
  IF ~~ THEN REPLY #34963 /* ~I've come to kill a couple of traitors to the Shadow Thieves. Seen any around?~ */ GOTO 2
  IF ~~ THEN REPLY #34964 /* ~Just wandering by, really. It's a public tavern. Something wrong with that?~ */ GOTO 3
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #34965 /* ~You... you here to meet with the contact too? I was worried you were here to kill me.~ */ EXTERN ~CAEHAN~ 3
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #34966 /* ~You... you here to meet the contact? I... ah... thought you might be here to kill me.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 6.1 12.3
  SAY #34969 /* ~Oh, you are funny. Think we'll just lay down and die?! We're getting out, and we're doing it while the getting is good!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 1
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #34973 /* ~Maybe it is, but this room is taken, <GIRLBOY>. Maybe you should run along before we get tired of looking at you.~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #34983 /* ~Keep your damn voices down! Cripes, you'd think the whole guild was going. We've just got to sit and wait then. You keep your mouths shut and stay still!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 4
END

IF ~~ THEN BEGIN 5 // from: 1.3 6.0
  SAY #34984 /* ~And what person might that be, "friend"?~ */
  IF ~~ THEN REPLY #34985 /* ~You know. The contact for the other guild.~ */ GOTO 9
  IF ~~ THEN REPLY #34986 /* ~His name escapes me at the moment. You know the one.~ */ GOTO 10
  IF ~~ THEN REPLY #34987 /* ~Why? Don't you know? You trying to pry information outta me? You a spy?! Huh?!~ */ GOTO 11
END

IF ~~ THEN BEGIN 6 // from:
  SAY #34988 /* ~Are you now? Well, maybe we don't want any friendly bar talk. Maybe I'm starting to think you are getting a bit too close for comfort. Maybe you ain't here just for drinks at all!~ */
  IF ~~ THEN REPLY #34994 /* ~Calm down. All right, maybe I'm here to meet the same person you are.~ */ GOTO 5
  IF ~~ THEN REPLY #34995 /* ~Enough of this! You will tell me who your contact is or face Shadow Thief justice!~ */ GOTO 2
  IF ~~ THEN REPLY #34996 /* ~Look, if it's going to cause trouble, I'll just leave. Is that all right?~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #34990 /* ~Stop using my name, dammit! Maybe they are, maybe they aren't. We'll just have to see. All right, friend, just who is it you think we are going to meet?~ */
  IF ~~ THEN REPLY #34991 /* ~Come on, stop playing games. The contact. The one for the other guild.~ */ GOTO 9
  IF ~~ THEN REPLY #34992 /* ~I have forgotten his name, but I was to meet him here.~ */ GOTO 10
  IF ~~ THEN REPLY #34993 /* ~Why? Don't you know? You trying to pry information outta me? You a spy?! Huh?!~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #34997 /* ~No, I don't think you'll be going anywhere. I think you're a spy, and I think it's time for you to die!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 1
END

IF ~~ THEN BEGIN 9 // from: 5.0 7.0
  SAY #34999 /* ~Yes, the contact for the other guild. What is his NAME? You know, the name that is to be used as the password? The one you should know if you are really here to meet him?~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 5
END

IF ~~ THEN BEGIN 10 // from: 5.1 7.1
  SAY #35001 /* ~You have forgotten the name? The name that was the contact word to ensure no spies got this far? You have forgotten the password? Or maybe you just never knew it at all!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 5
END

IF ~~ THEN BEGIN 11 // from: 5.2 7.2
  SAY #35002 /* ~What? No... no, I know it. I ain't no spy! Shut up or they'll just kill us instead of taking us!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 6
END

IF ~~ THEN BEGIN 12 // from:
  SAY #35004 /* ~All right, everyone just calm down! ~ */
  IF ~~ THEN REPLY #35005 /* ~You don't know the naa-aame, you don't know the naa-aame.~ */ GOTO 13
  IF ~Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #35006 /* ~Maybe I know the name very, very well! Maybe it's MY name! Maybe I'm the contact!~ */ GOTO 15
  IF ~Gender(LastTalkedToBy,MALE)
~ THEN REPLY #35007 /* ~Maybe I know the name very, very well! Maybe it's MY name! Maybe I'm the contact!~ */ EXTERN ~CAEHAN~ 7
  IF ~~ THEN REPLY #35008 /* ~Listen to your pal, friend. You are in big trouble.~ */ GOTO 2
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #35010 /* ~Shut up, shut up, shut up! I've had enough! I don't care who you are, you are going to die!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 1
END

IF ~~ THEN BEGIN 14 // from:
  SAY #35012 /* ~Caehan, you are SUCH an idiot!~ */
  IF ~~ THEN DO ~ActionOverride("Caehan",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.1
  SAY #35013 /* ~Maybe the contact is a man, and you are a woman! Nice try, but you are gonna die!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 1
END

IF ~~ THEN BEGIN 16 // from:
  SAY #35015 /* ~He... he could be. I didn't get a description. Dammit, this is all falling apart!~ */
  IF ~~ THEN REPLY #35016 /* ~Maybe not. Just give me the name and I'll know you are the ones I am here to get.~ */ GOTO 20
  IF ~~ THEN REPLY #35017 /* ~What fools! What are you going to do now that you've angered your new guild?~ */ EXTERN ~CAEHAN~ 8
  IF ~~ THEN REPLY #35018 /* ~Guess you should have stayed with Aran Linvail instead of wandering, eh?~ */ GOTO 19
END

IF ~~ THEN BEGIN 17 // from:
  SAY #35019 /* ~Shut up, Caehan! We're going to... we're gonna...~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #35021 /* ~We're gonna kill this idiot and turn his corpse over to the Shadow Thieves! We'll be heroes! Sorry, Gracen, but time for you to die!~ */
  IF ~~ THEN DO ~ActionOverride("Caehan",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.2
  SAY #35024 /* ~You... you aren't from the new guild! Nobody knows that name except longtime Shadow Thieves! You've been toying with us! Oh! I am gonna kill you SO bad!~ */
  IF ~~ THEN EXTERN ~CAEHAN~ 1
END

IF ~~ THEN BEGIN 20 // from: 16.0
  SAY #35027 /* ~All right, maybe you are the contact. I guess we'll know soon enough. The name is...~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #35028 /* ~The name is Gracen, and we want to join with the new guild. The offer is just too good.~ */
  IF ~~ THEN DO ~SetGlobal("JaylosSpawn","AR0511",2)
CreateCreature("BODFGT03",[652.814],10)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #35034 /* ~You're Gracen? But... Oh, by the Hells, spies are here! Kill them!~ */
  IF ~~ THEN REPLY #35035 /* ~Yes, spies! Kill them before they expose you!~ */ GOTO 23
  IF ~~ THEN REPLY #35036 /* ~I'll dispense with all of you traitors, and then I'll get your masters!~ */ EXTERN ~BODFGT03~ 1
  IF ~~ THEN REPLY #35037 /* ~I suggest that you all give yourselves up and tell me where your masters are!~ */ EXTERN ~BODFGT03~ 1
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #35038 /* ~What? No, you're the spies! Help us kill them, Gracen!~ */
  IF ~~ THEN REPLY #35039 /* ~No, you are the spies! Let's get them, Gracen!~ */ EXTERN ~BODFGT03~ 1
  IF ~~ THEN REPLY #35040 /* ~My, but this has been fun. Now I'll dispose of all of you traitors!~ */ EXTERN ~BODFGT03~ 1
  IF ~~ THEN REPLY #35042 /* ~Fun is fun, but I think you should all give up and tell me where your masters are.~ */ EXTERN ~BODFGT03~ 1
END
