// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ALANBL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ALANBL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #9720 /* ~May have? Don't make me laugh. You're a bitch, plain and simple. Now get lost.~ */
  IF ~~ THEN REPLY #9721 /* ~Understand, <CHARNAME>, I have not been on the surface for all that long. Sometimes I forget that things here are different from the world I once knew.~ */ GOTO 1
  IF ~~ THEN REPLY #9722 /* ~I have toyed with your feelings unfairly, placing you down with the other males I have known... and you have not been like them. It was... wrong of me.~ */ GOTO 3
  IF ~~ THEN REPLY #9723 /* ~I am sick of you running hot and cold all the time. Just leave me alone and I'll be happy!~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9724 /* ~Eating crow again, eh? I could get to like this.~ */
  IF ~~ THEN REPLY #9725 /* ~I... guess it's understandable. Don't worry about it.~ */ GOTO 2
  IF ~~ THEN REPLY #9726 /* ~I try to apologize and you treat me thus? Limp coward, you... are not worthy of my concern. I shall remain silent then. I leave you to your dismal existence.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 4.0
  SAY #9727 /* ~Limp coward, you... you are not worthy of my concern. I shall remain silent then. I leave you to your pathetic existence.~ */
  IF ~~ THEN REPLY #9754 /* ~What are you suggesting? Something against the law?~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #9728 /* ~You sting me, but I shall let it pass. I enjoy seeing anger in you... it shows promise. We drow make few apologies for the way we are, and I make no promises.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #9729 /* ~But before I retch out of pure disgust, let us just continue on our way.~ */
  IF ~~ THEN REPLY #9734 /* ~The land was strange, and each day I huddled under the terrible open sky, sure that I would be pulled into the vastness of it if I but closed my eyes for an instant.~ */ GOTO 2
  IF ~~ THEN REPLY #9736 /* ~Ain't got time to talk to ye. If'n you want to have somethin' buried, you go get the permits and such. Beat it.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.1 4.1
  SAY #9737 /* ~There I was hunted by the darthiir... surface elves... and their honed hatred drove me further. I was sure I would perish, never to see the Underdark again.~ */
  IF ~~ THEN REPLY #9745 /* ~Busy day for you? Find yourself a little rushed?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #9751 /* ~ 'At's all right then. You just watch your step and such. ~ */
  IF ~~ THEN REPLY #9752 /* ~Hey, you look like you're a bit important. Like you're a bit tough and such. You got any... ah... special things you need taken care of? ~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 8.0
  SAY #9753 /* ~A group of goln—you call them goblins—tried to seal my fate, but a human merchant came in his caravan, and his guards scattered them.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #10103 /* ~Dealing with the Trademeet genies

With the druid grove quieted, Lord Logan has another problem. Genies have taken over trade until they get what they want. Logan has sent me to talk with Guildmistress Busya, found within his house, for more information.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0
  SAY #9755 /* ~Like perhaps burying people alive? Are you paid well for this service?~ */
  IF ~~ THEN REPLY #9756 /* ~I will play this game no longer! I know what you have been doing!~ */ GOTO 7
END
