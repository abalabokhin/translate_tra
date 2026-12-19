// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNKIRIK.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNKIRIK~

IF ~  Global("ohn_kirik_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #87925 /* ~Um... hi?~ */
  IF ~~ THEN REPLY #87926 /* ~Why, hello there.~ */ DO ~SetGlobal("ohn_kirik_plot","global",1)
~ GOTO 1
  IF ~~ THEN REPLY #87927 /* ~Good <DAYNIGHTALL>. Who are you?~ */ DO ~SetGlobal("ohn_kirik_plot","global",1)
~ GOTO 2
  IF ~~ THEN REPLY #87928 /* ~Forget it, child. Goodbye.~ */ DO ~SetGlobal("ohn_kirik_plot","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #87929 /* ~Um... hi... ~ */
  IF ~~ THEN REPLY #87930 /* ~What is your name, boy?~ */ GOTO 2
  IF ~~ THEN REPLY #87931 /* ~I am here on important business. Can I ask you a question?~ */ GOTO 3
  IF ~~ THEN REPLY #87932 /* ~Goodbye, child.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #87933 /* ~Kir... Kirik.~ */
  IF ~~ THEN REPLY #87934 /* ~Kirkirik, eh? That's quite a long name you have.~ */ GOTO 4
  IF ~~ THEN REPLY #87935 /* ~I am here on important business. Can I ask you a question?~ */ GOTO 3
  IF ~~ THEN REPLY #87936 /* ~I see. Goodbye, Kirik.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1 4.1 6.0 7.0
  SAY #87937 /* ~Nuh-uh. No! Bye!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #87938 /* ~Not Kirkirik! KIRIK.~ */
  IF ~~ THEN REPLY #87939 /* ~Well, my name is <CHARNAME>. What do you think of that?~ */ GOTO 5
  IF ~~ THEN REPLY #87940 /* ~Hello, Kirik! I am here on important business. Can I ask you a question?~ */ GOTO 3
  IF ~~ THEN REPLY #87941 /* ~Oh, I get it now. Thanks! Bye bye, Kirik.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #87942 /* ~<CHARNAME>? That's a silly name!~ */
  IF ~~ THEN REPLY #87943 /* ~Silly? Why is it silly?~ */ GOTO 6
  IF ~~ THEN REPLY #87944 /* ~Well, I think Kirik is a silly name!~ */ GOTO 7
  IF ~~ THEN REPLY #87945 /* ~You're probably right. Well, nice to meet you, Kirik. I must get going.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #87946 /* ~It sounds like... like a baby name.~ */
  IF ~~ THEN REPLY #87947 /* ~Are you mocking me? That's not nice.~ */ GOTO 3
  IF ~~ THEN REPLY #87948 /* ~Well, I think Kirik is a baby name!~ */ GOTO 7
  IF ~~ THEN REPLY #87945 /* ~You're probably right. Well, nice to meet you, Kirik. I must get going.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.1
  SAY #87949 /* ~No way! I'm Kirik. I can beat up... a lot. Even pirates. I have a chest full of coins.~ */
  IF ~~ THEN REPLY #87950 /* ~Perhaps you can show me this chest?~ */ GOTO 3
  IF ~~ THEN REPLY #87951 /* ~Well, I can beat up dragons. And I have a chest full of dragon gold!~ */ GOTO 8
  IF ~~ THEN REPLY #87953 /* ~Good for you, Kirik. I'd better be going now.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #87954 /* ~Really? Oh, wow! I'm going to go beat a dragon now too!~ */
  IF ~~ THEN REPLY #87955 /* ~Okay, Kirik, but be careful! Dragons are hard.~ */ DO ~SetGlobal("ohn_kirik_plot","global",2)
~ EXIT
END

IF ~  Global("ohn_kirik_plot","global",1)
~ THEN BEGIN 9 // from:
  SAY #87956 /* ~I don't want to talk anymore.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohn_kirik_plot","global",2)
~ THEN BEGIN 10 // from:
  SAY #87957 /* ~Hey, you! I beat the dragon, and now I have dragon gold too. Want to play a game?~ */
  IF ~~ THEN REPLY #87959 /* ~If you have some parchment and twenty-sided dice, I know a great game we can play…~ */ GOTO 11
  IF ~~ THEN REPLY #87960 /* ~I'm sorry, Kirik, but I'm busy. Maybe later.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #98518 /* ~Okay.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
SetGlobal("ohn_kirik_plot","global",3)
FadeToColor([20.0],0)
Wait(4)
FadeFromColor([20.0],0)
Wait(1)
ActionOverride("ohnkirik",StartDialogNoSet(Player1))
~ EXIT
END

IF ~  Global("ohn_kirik_plot","global",3)
~ THEN BEGIN 12 // from:
  SAY #87961 /* ~So many rules! But it's fun!~ */
  IF ~~ THEN REPLY #87962 /* ~It's great, isn't it? But don't stop now—you've almost made it to the dragon.~ */ DO ~SetGlobal("ohn_kirik_plot","global",4)
EndCutSceneMode()
~ GOTO 14
  IF ~~ THEN REPLY #87963 /* ~Isn't it, though? We'll have to do it again sometime.~ */ DO ~SetGlobal("ohn_kirik_plot","global",4)
EndCutSceneMode()
~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 10.1 12.1
  SAY #87964 /* ~Okay. Bye!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #87968 /* ~Really? Oh, wow! Tell me what happens next!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
FadeToColor([20.0],0)
Wait(4)
FadeFromColor([20.0],0)
Wait(1)
EndCutSceneMode()
EscapeArea()
~ EXIT
END

IF ~  Global("ohn_kirik_plot","global",5)
~ THEN BEGIN 15 // from:
  SAY #87969 /* ~I—I'm sorry! I'm sorry! I want to go home… Can you take me home?~ */
  IF ~~ THEN REPLY #87970 /* ~Shhh, child. It's going to be all right.~ */ GOTO 16
  IF ~~ THEN REPLY #87971 /* ~You should not have wandered out here by yourself, boy.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #87972 /* ~Th-thank you. Yes, please take me home! I want to go home! I want to see Mama.~ */
  IF ~~ THEN DO ~SetGlobal("ohn_kirik_plot","global",6)
StartCutSceneMode()
StartCutScene("ohncut11")
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #87973 /* ~I kn-know. I'm sorry. So sorry! Please take me home—I want to go home! I want to see Mama.~ */
  IF ~~ THEN DO ~SetGlobal("ohn_kirik_plot","global",6)
StartCutSceneMode()
StartCutScene("ohncut11")
~ EXIT
END

IF ~  Global("ohn_kirik_plot","global",6)
Global("OHN_KIRIK_WM","global",1)
~ THEN BEGIN 18 // from:
  SAY #87974 /* ~Th-thank you for saving me. I heard what you said to Mama about wild magic. I know I'm little, but I really like it! Thanks for telling her I was strong enough for it.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #87975 /* ~H-hey, why don't you take this? It's a sling Knocktor made me. He told me not to tell Mama, but I feel bad having it now... It's really neat! Thanks again. Bye bye!~ */
  IF ~~ THEN DO ~SetGlobal("ohn_kirik_plot","global",8)
GiveItemCreate("ohnslng1",Player1,0,0,0)
~ EXIT
END

IF ~  Global("ohn_kirik_plot","global",7)
~ THEN BEGIN 20 // from:
  SAY #87976 /* ~Th-thank you for saving me. I—I have to go!~ */
  IF ~~ THEN DO ~SetGlobal("ohn_kirik_plot","global",9)
~ EXIT
END

IF ~  Global("ohn_kirik_plot","global",8)
Global("OHN_KIRIK_WM","global",1)
~ THEN BEGIN 21 // from:
  SAY #87977 /* ~Mereth is really great! She can use wild magic too.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohn_kirik_plot","global",9)
Global("OHN_KIRIK_WM","global",0)
~ THEN BEGIN 22 // from:
  SAY #87978 /* ~Mereth is really great. I wish I could use wild magic like she can.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohn_kirik_plot","global",10)
~ THEN BEGIN 23 // from:
  SAY #91687 /* ~What's gonna happen? Where's my mother?!~ */
  IF ~~ THEN REPLY #91688 /* ~Do not worry, Kirik. We will find her!~ */ DO ~SetGlobal("ohn_kirik_plot","global",11)
~ EXTERN ~OHNTELAN~ 61
  IF ~~ THEN REPLY #91689 /* ~I'm not sure. We'll see what we can do to help.~ */ DO ~SetGlobal("ohn_kirik_plot","global",11)
~ EXTERN ~OHNTELAN~ 62
  IF ~~ THEN REPLY #91690 /* ~Dry your eyes, child. Your mother is dead.~ */ DO ~SetGlobal("ohn_kirik_plot","global",11)
~ EXTERN ~OHNTELAN~ 63
END

IF ~  Global("ohn_kirik_plot","global",11)
~ THEN BEGIN 24 // from:
  SAY #91695 /* ~Please find my mother. Please!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #87913 /* ~...Sorry, Mama.~ */
  IF ~~ THEN EXTERN ~OHNAMANI~ 20
END

IF ~  AreaCheck("OH6200")
Global("ohn_kirik_plot","global",12)
Global("OHN_KIRIK_FINALE","LOCALS",0)
Global("OHN_KIRIK_WM","global",0)
~ THEN BEGIN 26 // from:
  SAY #93505 /* ~Hey! I heard about how you beat the Red Wizards! I'm gonna beat the Red Wizards too. Mama says I can't use magic, so I'm gonna beat them with a dagger to the back!~ */
  IF ~~ THEN DO ~SetGlobal("OHN_KIRIK_FINALE","LOCALS",1)
~ GOTO 28
END

IF ~  Global("OHN_KIRIK_WM","global",1)
~ THEN BEGIN 27 // from:
  SAY #93506 /* ~Hey! I heard about how you beat the Red Wizards! I'm gonna beat the Red Wizards too. Gonna use wild magic. Mama says they hate wild magic.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 26.0 27.0
  SAY #93507 /* ~Do you think I'll win?~ */
  IF ~~ THEN REPLY #93508 /* ~I'm positive you will! Just keep practicing.~ */ GOTO 29
  IF ~~ THEN REPLY #93509 /* ~I think your mother would prefer you keep out of trouble.~ */ GOTO 32
  IF ~~ THEN REPLY #93510 /* ~Not a chance. Steer clear of the Red Wizards, Kirik.~ */ GOTO 32
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #93511 /* ~Yay! I knew you'd say that.~ */
  IF ~~ THEN GOTO 31
  IF ~  See("OHNMERET")
~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.1 32.1
  SAY #93512 /* ~I'm going to go play with Mereth now. Bye!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.0 32.0
  SAY #93513 /* ~I'm going to go play... by myself, I guess. I wish... I wish we knew what happened to Mereth. Bye, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from: 28.1 28.2
  SAY #93514 /* ~BORing!~ */
  IF ~~ THEN GOTO 31
  IF ~  See("OHNMERET")
~ THEN GOTO 30
END

IF ~  AreaCheck("OH6200")
Global("OHN_KIRIK_FINALE","LOCALS",1)
~ THEN BEGIN 33 // from:
  SAY #93515 /* ~Let's play! You be the Red Wizard, and I'll be the hero.~ */
  IF ~~ THEN EXIT
END
