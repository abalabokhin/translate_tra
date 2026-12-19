// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFUED05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFUED05~

IF ~Global("feudplot","GLOBAL",0)
!Dead("cefald01")
~ THEN BEGIN 0 // from:
  SAY #43741 /* ~I do not know you! For all I am aware, you may even be behind all this nonsense with the beasts attacking the town! Get out of my home! Out! Out!~ */
  IF ~~ THEN EXIT
END

IF ~Global("feudplot","GLOBAL",0)
Dead("cefald01")
~ THEN BEGIN 1 // from:
  SAY #43742 /* ~Hmph. I am Lord Skarmaen Alibakkar, and I think some manner of courtesy is required here. Even though you may have defeated those awful druids, an invitation is required to enter my home. So begone.~ */
  IF ~~ THEN EXIT
END

IF ~Global("feudplot","GLOBAL",1)
Global("lurraxoljob","GLOBAL",0)
Global("alibakkarjob","GLOBAL",0)
Global("alibakkarrefused","GLOBAL",0)
!Dead("trfued01")~ THEN BEGIN 2 // from:
  SAY #43743 /* ~Hello once again, <CHARNAME>! It is pleasing to see that you did not respond to the call of that harlot, Lady Lilith. The woman is too deluded to see the truth, as I said. A commoner that has risen above her station.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #43744 /* ~Our two houses have been feuding for generations. The Lurraxols seem to be possessed of the notion that their family founded this town... what an absurd thought!~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #43745 /* ~Why they would even presume to suppose such a thing, I have no idea. It is sad, however, that the Alibakkars have never had the evidence to prove our claim to them... though it galls me that we would need it.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #43746 /* ~All that has recently changed. An old tome belonging to my family states that there is proof—that proof can be found right here in Trademeet.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #43747 /* ~In the graveyard is a tomb that has been long abandoned... but which also houses the founder of the town. My ancestor. With him lies a large circlet called the Mantle of Waukeen.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #43748 /* ~Possessing that circlet would be all the proof I need, so I wish to acquire it. I would do so myself, but there happens to be a good reason the tomb is abandoned. It is... haunted, so they say.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #43749 /* ~The exact nature of its danger I do not know... but you are a hero who surely could face its perils and return safely with the mantle, yes? In return, I shall pay you 1,000 gold.~ */
  IF ~~ THEN REPLY #43750 /* ~Very well... I will try my best.~ */ GOTO 9
  IF ~~ THEN REPLY #43752 /* ~I think a larger reward is required here.~ */ GOTO 10
  IF ~~ THEN REPLY #43762 /* ~I'm not sure about disturbing a tomb or the buried dead...~ */ GOTO 11
  IF ~~ THEN REPLY #43763 /* ~No, I don't think so.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 8.0 10.0 11.0 14.0
  SAY #43751 /* ~Very good. I shall give you the key, then, which will allow you into the tomb... the key itself having been in my family for some time as well. More proof, yes? Go, then, and return with the mantle.~ */
  IF ~~ THEN DO ~SetGlobal("alibakkarjob","GLOBAL",1)
GiveItemCreate("misc8m",LastTalkedToBy(),0,0,0)~ UNSOLVED_JOURNAL #7264 /* ~The dueling families of Trademeet

I have agreed to enter a tomb here in Trademeet that apparently contains a gold circlet named the Mantle of Waukeen, which will prove Lord Skarmaen's claim of his family being the only true nobility in the town. He has given me a key to the tomb and warns me that it is haunted... I am to return with the circlet once I get it.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1 11.1 14.1
  SAY #43753 /* ~Hmph. I am sure there is treasure to be found in the tomb, if you look for it. And if you are thinking of going to the Lurraxol witch, I doubt she can pay more. No... 1,000 gold is all I offer.~ */
  IF ~~ THEN REPLY #43754 /* ~All right, then. I'll retrieve this mantle for you.~ */ GOTO 9
  IF ~~ THEN REPLY #43755 /* ~I'm still not sure about desecrating a tomb and the buried dead, however...~ */ GOTO 11
  IF ~~ THEN REPLY #43761 /* ~Forget it, then. I haven't the time.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 8.2 10.1 14.2
  SAY #43756 /* ~Do not be squeamish, <CHARNAME>! You have done this before, no? And besides... the haunted tomb has long been a nuisance. I am sure the town will look on this as yet another feat of your heroism.~ */
  IF ~~ THEN REPLY #43757 /* ~Very well. I'll do it.~ */ GOTO 9
  IF ~~ THEN REPLY #43758 /* ~I think a larger payment is necessary.~ */ GOTO 10
  IF ~~ THEN REPLY #43759 /* ~No, I don't think so.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 8.3 10.2 11.2 14.3
  SAY #43760 /* ~Hmph. If you change your mind, I shall be here to speak to you. But if you go to that Lurraxol bitch with this information, you will not be welcome back!~ */
  IF ~~ THEN DO ~SetGlobal("alibakkarrefused","GLOBAL",1)~ EXIT
END

IF ~Global("feudplot","GLOBAL",1)
Global("lurraxoljob","GLOBAL",1)~ THEN BEGIN 13 // from:
  SAY #43764 /* ~Bah! Did you think I would not hear of your deal with the witch?! Begone from my house, fool! I will not stand for your presence!~ */
  IF ~~ THEN EXIT
END

IF ~Global("feudplot","GLOBAL",1)
Global("lurraxoljob","GLOBAL",0)
Global("alibakkarjob","GLOBAL",0)
Global("alibakkarrefused","GLOBAL",1)
!Dead("trfued01")~ THEN BEGIN 14 // from:
  SAY #43765 /* ~I knew you would change your mind. Or have you? 1,000 gold is not so easily come by, and I am sure this would be no trial on your abilities.~ */
  IF ~~ THEN REPLY #43766 /* ~All right... I'll do as you ask.~ */ GOTO 9
  IF ~~ THEN REPLY #43767 /* ~I think a larger payment is needed to change my mind.~ */ GOTO 10
  IF ~~ THEN REPLY #43768 /* ~I am still not sure about desecrating a tomb.~ */ GOTO 11
  IF ~~ THEN REPLY #43769 /* ~No, I don't think so.~ */ GOTO 12
END

IF ~Global("feudplot","GLOBAL",1)
Global("lurraxoljob","GLOBAL",0)
Global("alibakkarjob","GLOBAL",1)
!PartyHasItem("misc8l")
!Dead("trfued01")~ THEN BEGIN 15 // from:
  SAY #43770 /* ~Ah, I see you have returned. I await the sight of my prize, if you have it.~ */
  IF ~~ THEN REPLY #43771 /* ~No, I don't have it yet, but I intend to get it.~ */ GOTO 16
  IF ~False()~ THEN REPLY #43773 /* ~No, I don't have it... and I'm not going to get it either.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #43772 /* ~Hm. Then what are you waiting for? Go to the tomb and retrieve it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #43774 /* ~I see. How you gained your vaunted reputation, then, is beyond my knowledge. But I can do nothing about it. If you courage changes, however, do come and see me again.~ */
  IF ~~ THEN DO ~SetGlobal("alibakkarjob","GLOBAL",0)
SetGlobal("alibakkarrefused","GLOBAL",1)~ EXIT
END

IF ~Global("lurraxoljob","GLOBAL",2)
Global("feudplot","GLOBAL",2)~ THEN BEGIN 18 // from:
  SAY #43795 /* ~Do not be so sure, witch! That mantle rightfully belongs to my family! You have stolen it from us!~ */
  IF ~~ THEN EXTERN ~TRFUED01~ 20
END

IF ~~ THEN BEGIN 19 // from:
  SAY #43797 /* ~The founder is MY ancestor, not yours!~ */
  IF ~~ THEN EXTERN ~TRFUED01~ 21
END

IF ~~ THEN BEGIN 20 // from:
  SAY #43799 /* ~Bah! You have no claim to the mantle! You are deluded, woman! You shall never have the mantle to yourself!~ */
  IF ~~ THEN EXTERN ~TRFUED01~ 22
END

IF ~~ THEN BEGIN 21 // from:
  SAY #43801 /* ~No, <CHARNAME>... it is MINE! Give it to ME!~ */
  IF ~~ THEN EXTERN ~TRFUED01~ 23
END

IF ~~ THEN BEGIN 22 // from:
  SAY #43803 /* ~Not if I get it first, witch!~ */
  IF ~~ THEN DO ~ActionOverride("trfued01",Enemy())
ActionOverride("trfued02",Enemy())
ActionOverride("trfued03",Enemy())
ActionOverride("trfued04",Enemy())
ActionOverride("trfued06",Enemy())
ActionOverride("trfued07",Enemy())
ActionOverride("trfued08",Enemy())
Enemy()
~ EXIT
END

IF ~Global("feudplot","GLOBAL",1)
Global("lurraxoljob","GLOBAL",0)
Global("alibakkarjob","GLOBAL",1)
PartyHasItem("misc8l")~ THEN BEGIN 23 // from:
  SAY #43804 /* ~You are back? Do you have the mantle with you? Ah... I see that you do. Rather unremarkable, isn't it, for something that is worth so much?~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #43805 /* ~This is a grand, grand day! Finally, that Lurraxol witch will know for certain that it is the Alibakkars who are supreme here and her family nothing but a band of pretenders!~ */
  IF ~~ THEN DO ~GiveGoldForce(1000)
StartCutSceneMode()
StartCutScene("Cut35k")~ EXIT
END

IF ~Global("feudplot","GLOBAL",0)
Dead("trfued01")~ THEN BEGIN 25 // from:
  SAY #43814 /* ~Hah! I hear you actually killed that Lurraxol witch! Good for you! Did you know that our families have had a long-standing feud? Hmmm... perhaps you did not.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #43815 /* ~Regardless, you deserve a reward for such a good deed, and here it is. Don't listen to that fool, Coprith... you are gold in my books, heh.~ */
  IF ~~ THEN DO ~GiveGoldForce(2000)
SetGlobal("feudplot","GLOBAL",3)~ EXIT
END

IF ~Global("feudplot","GLOBAL",1)
Dead("trfued01")~ THEN BEGIN 27 // from:
  SAY #43816 /* ~Hah! I hear you actually killed that Lurraxol witch! Good for you! I suppose the long-standing feud between our families is over, hey?~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #43817 /* ~I had intended to have you search for proof of my family's true nobility, but that is no longer needed. The only one I had to prove it to was that witch anyway.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #43818 /* ~You deserve a reward, no matter what Coprith might say, and here it is. Good luck on your travels, my friend... you're gold in my books.~ */
  IF ~~ THEN DO ~EraseJournalEntry(6592)
EraseJournalEntry(7021)
EraseJournalEntry(7264)
EraseJournalEntry(10119)
GiveGoldForce(2000)
SetGlobal("feudplot","GLOBAL",3)~ SOLVED_JOURNAL #10592 /* ~The dueling families of Trademeet

Lord Skarmaen Alibakkar was quite pleased with the killing of Lady Lilith, and has rewarded me for the deed. Lord Logan Coprith, however, will likely not be so happy with my actions.~ */ EXIT
END

IF ~Global("feudplot","GLOBAL",3)~ THEN BEGIN 30 // from:
  SAY #43821 /* ~Aye, you're welcome enough in my home, for all that you've done. Don't frighten the servants and you can stay as long as you like.~ */
  IF ~~ THEN EXIT
END

IF ~Global("feudplot","GLOBAL",2)
Global("loganmantle","GLOBAL",2)~ THEN BEGIN 31 // from:
  SAY #47103 /* ~Get out of my house! You gave the mantle to Lord Logan, didn't you?! Fool! What is HE supposed to do with it?! Now we'll never get what is rightfully ours! Bah!~ */
  IF ~~ THEN EXIT
END
