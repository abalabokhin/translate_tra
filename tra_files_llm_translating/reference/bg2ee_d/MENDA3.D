// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MENDA3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MENDA3~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #20906 /* ~Yes, show me to your home.~ */
  IF ~~ THEN REPLY #20907 /* ~I don't have much time for this right now.~ */ GOTO 1
  IF ~~ THEN REPLY #20909 /* ~I have more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #20910 /* ~I can handle myself in a fight, if that's what you're asking.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20911 /* ~You there! Unwashed one! I would have a word with you!~ */
  IF ~~ THEN REPLY #20913 /* ~That's a bleedin' shame, it is. I'd be interested in it, were I you. But I shan't hold it against ye. If ye change your mind, I'll be here waitin'.~ [GAELEN21] */ GOTO 2
  IF ~~ THEN REPLY #20914 /* ~Hah! I have no interest in settin' up a trap. It be more profitable to serve. I will speak no more... Come with me, and you can decide whether to enter me house.~ [GAELEN22] */ GOTO 4
  IF ~~ THEN REPLY #20915 /* ~Coo! Come with me then!~ [GAELEN23] */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #20917 /* ~Well, I'll show you where the house is, and you can come back when you have the time.~ [GAELEN24] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #20919 /* ~I canna answer more questions here, me <PRO_LADYLORD>. Follow me and I will be answerin' all ye pleases at my place.~ [GAELEN25] */
  IF ~~ THEN REPLY #20920 /* ~Xvart Protector~ */ GOTO 6
  IF ~~ THEN REPLY #20921 /* ~Xvart Protector~ */ GOTO 7
  IF ~~ THEN REPLY #20922 /* ~Well, if'n it ain't <CHARNAME>, come an' changed <PRO_HISHER> mind. Or 'ave I got the name right?~ */ GOTO 8
  IF ~~ THEN REPLY #20923 /* ~Yes, you've got it right.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.0 3.3
  SAY #20924 /* ~No. Excuse me.~ */
  IF ~~ THEN REPLY #20925 /* ~Yes, but I'd like to know who you are.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #20926 /* ~Ye're more of a fool than I be thinkin', me <PRO_LADYLORD>. I'll be back anon when ye have more of a cooled head!~ */
  IF ~~ THEN REPLY #20927 /* ~Coo! It's good t' be seeing ye once again, me <PRO_LADYLORD>! I see that ye were able to keep up with me all right, eh? I was afraid I'd lost ye there, heh...~ [GAELEN26] */ GOTO 10
  IF ~~ THEN REPLY #20928 /* ~I kept up just fine. Now tell me what all this is about.~ */ GOTO 20
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #20929 /* ~Aye, I'll be doing that as quick as ye blink. I tell ye straight that I know a powerful group that can be helping ye. They can be findin' the wizard and the young woman both, they can.~ [GAELEN27] */
  IF ~~ THEN REPLY #20930 /* ~They can rescue Imoen? Of course I'm interested!~ */ GOTO 11
  IF ~~ THEN REPLY #20931 /* ~I've little fondness for her, but I probably should get Imoen back.~ */ GOTO 12
  IF ~~ THEN REPLY #20933 /* ~Just what is this organization, anyway?~ */ GOTO 13
END

IF ~~ THEN BEGIN 7 // from: 3.1 19.0
  SAY #20934 /* ~Ah, good, but you should know that it requires my friends to cross the Cowled Wizards. Not something ye would be able to do on yer own. Tsk.~ */
  IF ~~ THEN REPLY #20935 /* ~Slums~ */ GOTO 14
  IF ~~ THEN REPLY #20936 /* ~I see. And what might this sort of help cost me?~ */ GOTO 12
  IF ~~ THEN REPLY #20937 /* ~All I need is to know where she is. I can handle the rest on my own.~ */ GOTO 16
END

IF ~~ THEN BEGIN 8 // from: 3.2
  SAY #20939 /* ~Anomen's judgment

Anomen has left the party to travel to his trial at the Radiant Heart order on his own. He was angry that I did not accompany him, and it is doubtful that he will rejoin me at any point in the future.~ */
  IF ~~ THEN REPLY #20940 /* ~This I cannot tell ye. Rest ye fine that they be willin' to help... and havin' enough power to challenge the Cowled Wizards. That all ye be needin' to know.~ */ GOTO 11
  IF ~~ THEN REPLY #20941 /* ~I see. And how much might such assistance cost me?~ */ GOTO 16
  IF ~~ THEN REPLY #20942 /* ~All I need is to know where Imoen is. I can handle the rest myself.~ */ GOTO 17
END

IF ~~ THEN BEGIN 9 // from: 4.0
  SAY #20943 /* ~Anomen's judgment

We have arrived at the Order's headquarters for Anomen's trial. I am to go inside with him and observe the judgment as it takes place.~ */
  IF ~~ THEN REPLY #20944 /* ~It may seem to be costly, but think of the danger in crossin' the Cowled Wizards. A fair price, if ye think about it. It be 20,000 gold pieces for their help.~ */ GOTO 18
  IF ~~ THEN REPLY #20945 /* ~20,000 gold pieces! That's an outrageous sum!~ */ GOTO 19
  IF ~~ THEN REPLY #20946 /* ~Is there no way to lower the cost?~ */ GOTO 17
END

IF ~~ THEN BEGIN 10 // from: 5.0
  SAY #20947 /* ~All I need to know is where Imoen is. I can handle the rest on my own.~ */
  IF ~~ THEN REPLY #20948 /* ~Very well, here it is.~ */ GOTO 21
  IF ~~ THEN REPLY #20949 /* ~I don't have that much money... how am I supposed to raise such a fare?~ */ GOTO 11
  IF ~~ THEN REPLY #20950 /* ~Put your hand in my mouth.~ */ GOTO 17
END

IF ~~ THEN BEGIN 11 // from: 6.0 8.0 10.1 12.0
  SAY #20951 /* ~Ye might think this, but I be tellin' it isn't true. Without my organization, there be nothing ye could do. Choose, then, if ye be wanting their help or nay.~ */
  IF ~~ THEN REPLY #20952 /* ~Rabid Dog~ */ GOTO 18
  IF ~~ THEN REPLY #20953 /* ~Rabid Dog~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 6.1 7.1 16.1
  SAY #20954 /* ~How much is this "help" going to cost me?~ */
  IF ~~ THEN REPLY #20955 /* ~Very well. I do want their help in rescuing Imoen, then.~ */ GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 6.2 14.0
  SAY #20957 /* ~Shadow Altar~ */
  IF ~~ THEN REPLY #20958 /* ~If that be what ye truly wantin', then I canna be faultin' ye. I shall remain here, however, awaitin' when ye be changing yer mind.~ */ GOTO 18
  IF ~~ THEN REPLY #20959 /* ~Outrageous, is it? 'Tis a lot, but ye ask me friends to go against the wishes of th' Cowled Wizards. I told ye it not be a thing to be done lightly.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 7.0 16.0
  SAY #20960 /* ~Is there no way to lower the cost?~ */
  IF ~~ THEN REPLY #20962 /* ~Just tell me where Imoen is, then, and I'll handle the rest on my own.~ */ GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 11.1 13.1 20.1 21.0
  SAY #20966 /* ~I see. Well, here it is then.~ */
  IF ~~ THEN DO ~ForceSpell(Myself,LOUPGAR_CHANGE)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 7.2 8.1
  SAY #20968 /* ~I do not have that much money... how am I supposed to raise it?~ */
  IF ~~ THEN REPLY #20991 /* ~20,000 gold pieces! That's an outrageous sum!~ */ GOTO 14
  IF ~~ THEN REPLY #20992 /* ~Is there no way to lower the cost?~ */ GOTO 12
END

IF ~~ THEN BEGIN 17 // from: 8.2 9.2 10.2
  SAY #20969 /* ~You cannot summon any more creatures.~ */
  IF ~~ THEN REPLY #20970 /* ~None. It be 20,000 gp or me friends canna be helping ye.~ */ GOTO 22
  IF ~~ THEN REPLY #20971 /* ~Well, I think it is an outrageous amount!~ */ GOTO 18
  IF ~~ THEN REPLY #20972 /* ~Just tell me where Imoen is, then, and I'll handle the rest on my own.~ */ GOTO 23
END

IF ~~ THEN BEGIN 18 // from: 9.0 11.0 13.0 17.1 20.0 21.2
  SAY #20974 /* ~I know of a bare few things, me <PRO_LADYLORD>, but I be thinkin' these may earn you some quick coin if ye be willing.~ */
  IF ~~ THEN DO ~ForceSpell(Myself,LOUPGAR_CHANGE)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 9.1
  SAY #20977 /* ~I see. Well, here it is then.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 20 // from: 5.1
  SAY #20979 /* ~I do not have that much... how am I supposed to raise such an amount?~ */
  IF ~~ THEN REPLY #20980 /* ~~ */ GOTO 18
  IF ~~ THEN REPLY #20981 /* ~Ah! Ye be havin' it, already, does ye? A great an' good thing it is. I will tell ye of the man who can be helpin' ye.~ [GAELEN31] */ GOTO 15
END

IF ~~ THEN BEGIN 21 // from: 10.0
  SAY #20982 /* ~I am sure ye have spent as much in the past and will again. Surely there be work in the city for ye. Or perhaps some of yer expensive goods to sell?~ */
  IF ~~ THEN REPLY #20986 /* ~The de'Arnise keep has been invaded

I've been told that to kill a troll, you must use fire against them when they fall down. Otherwise, they'll get up again.~ */ GOTO 15
  IF ~~ THEN REPLY #20987 /* ~Where can I sell some goods?~ */ GOTO 23
  IF ~~ THEN REPLY #20988 /* ~Very well, I'll be back with the money.~ */ GOTO 18
END

IF ~~ THEN BEGIN 22 // from: 17.0
  SAY #20989 /* ~Shadow Thief Guildhall~ */
  IF ~~ THEN DO ~ForceSpell(Myself,LOUPGAR_CHANGE)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 17.2 21.1
  SAY #20990 /* ~Ye has the 20,000 gold pieces as a payment for it, then?~ */
  IF ~~ THEN DO ~ForceSpell(Myself,LOUPGAR_CHANGE)
~ EXIT
END
