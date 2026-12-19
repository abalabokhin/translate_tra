// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDACT04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDACT04~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 41 36 4 3 2 even though they appear after this state */
~  GlobalGT("PlayQuality","GLOBAL",5)
GlobalLT("PlayQuality","GLOBAL",10)
!Global("BardPlotOn","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #40983 /* ~*sniff* Being an actress is quite difficult. One must get into character... see into the motivation of the role. Capture the essence, so to speak. But I'm sure you wouldn't know anything of that.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 41 36 4 3 2 even though they appear after this state */
~  GlobalGT("PlayQuality","GLOBAL",0)
GlobalLT("PlayQuality","GLOBAL",6)
!Global("BardPlotOn","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #40984 /* ~We are tempting the fates by putting on this play. I even heard Higgold say its real name. Ah well, I suppose this was all fine while it endured.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("BardPlot1","GLOBAL",30)
~ THEN BEGIN 2 // from:
  SAY #40985 /* ~I knew this would happen. You could have asked me, and I would have told you. If this play does well, it will only be due to my talent.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("BardPlot1","GLOBAL",20)
~ THEN BEGIN 3 // from:
  SAY #40986 /* ~Hmph. As long as Higgold continues to pay well, I suppose I will stay. But he had best hire some other good performers, aside from myself, for the next season if he has hopes of surviving.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  Global("BardPlot1","GLOBAL",30)
~ THEN BEGIN 4 // from:
  SAY #40987 /* ~I knew my talent would one day bring me this honor. To be part of an official playhouse in Amn... truly, this was my destiny.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41079 /* ~Higgold? Is all of this nonsense really necessary? You know that I am a far, far better actress than this Jenna is. Why not simply say I am Karenina and be done with this?~ */
  IF ~~ THEN EXTERN ~BDACT03~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41081 /* ~*sigh* I am an elf, my dear. I've had centuries of practice... and the talent, well, is just there to begin with. Don't take it personally, Jenna, that's just the way it is.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #41083 /* ~It's not arrogance, merely fact. And the Turmish play is far too difficult a piece for an amateur. Now, Higgold, tell me this is not all necessary!~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 21
END

IF ~~ THEN BEGIN 8 // from:
  SAY #41086 /* ~While you possess those qualities in abundance, child, that matters little. It is called acting, my dear... and that requires talent and skill and not mere enthusiasm.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 22
END

IF ~~ THEN BEGIN 9 // from:
  SAY #41202 /* ~Do something about me? Why, child, whatever are you talking about? I have done nothing.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 9
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41204 /* ~A coincidence. And my style is my own; do not be so petty. Perhaps if you were a better actress, you would not worry so.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 10
END

IF ~~ THEN BEGIN 11 // from:
  SAY #41206 /* ~I am simply trying to put all I can into a minor role. I don't know why you gave me such a small role... it could be so much better. Luna could do so much more to make the play more emotionally charged.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #41207 /* ~It simply seems so constricting to be exiled to a small role and watch this... this amateur fumble about with Karenina. I can't abide it.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 68
END

IF ~~ THEN BEGIN 13 // from:
  SAY #41212 /* ~MY attitude? I think you are mistaken, little one. I am not the one with an attitude here. Perhaps you should consider paying more attention to your betters.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 12
END

IF ~~ THEN BEGIN 14 // from:
  SAY #41214 /* ~Karenina is the major role in the play, and I have much to concern myself with. It is a role that only I can play properly, and yet I receive almost no recognition for it!~ */
  IF ~~ THEN EXTERN ~BDACT03~ 13
END

IF ~~ THEN BEGIN 15 // from:
  SAY #41216 /* ~No, no. But I do think I deserve more monetary compensation. I AM playing Karenina, after all... and my stellar performance will make this theater shine.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 14
END

IF ~~ THEN BEGIN 16 // from:
  SAY #41227 /* ~Obviously, a <PRO_MANWOMAN> possessing a great deal of common sense.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 70
END

IF ~~ THEN BEGIN 17 // from:
  SAY #41228 /* ~I... I see. I suppose I have little choice, seeing as my role is small enough as it is. You waste my talents, patron.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 16
END

IF ~~ THEN BEGIN 18 // from:
  SAY #41230 /* ~*sigh* I suppose that is better than nothing at all.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 17
END

IF ~~ THEN BEGIN 19 // from: 20.0
  SAY #41232 /* ~You fool! You hand the role over to an amateur?! Have you no sense?!~ */
  IF ~~ THEN EXTERN ~BDACT03~ 18
END

IF ~~ THEN BEGIN 20 // from:
  SAY #41234 /* ~You will see results, patron. I am as talented as you have heard, and I am worth it. I would like an additional 500 gold.~ */
  IF ~~ THEN REPLY #41235 /* ~500? Forget it. Jenna will play the lead instead if you're going to pull that.~ */ DO ~SetGlobal("playlead","GLOBAL",2)
IncrementGlobal("playquality","GLOBAL",-1)
~ GOTO 19
  IF ~~ THEN REPLY #41236 /* ~Don't be absurd! You'll get nothing, then! And if I hear of any more of this idiocy, you'll be out on the street with no role to play!~ */ DO ~IncrementGlobal("playquality","GLOBAL",-1)
~ GOTO 21
  IF ~  PartyGoldGT(99)
~ THEN REPLY #41238 /* ~I'll give you 100 gold, no more. Take that and be happy with it.~ */ DO ~TakePartyGold(100)
~ GOTO 22
  IF ~  PartyGoldGT(499)
~ THEN REPLY #41239 /* ~500... very well. I expect to see your best performance ever.~ */ DO ~TakePartyGold(500)
IncrementGlobal("playquality","GLOBAL",1)
~ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #41242 /* ~I see.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 19
END

IF ~~ THEN BEGIN 22 // from: 20.2
  SAY #41247 /* ~*sigh* I suppose it will have to do. Very well, I accept your offer and will play the role as I am expected.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 20
END

IF ~~ THEN BEGIN 23 // from: 20.3
  SAY #41251 /* ~And you shall. I shall astound the heavens themselves for you, patron.~ */
  IF ~~ THEN EXTERN ~BDACT03~ 20
END

IF ~~ THEN BEGIN 24 // from:
  SAY #41256 /* ~And why should <PRO_HESHE>? This problem lies entirely in your head, Jenna. With some more experience, you will see that things are not always as you assume them to be.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 71
END

IF ~~ THEN BEGIN 25 // from:
  SAY #41307 /* ~Patron! You must do something about all these changes that Zaren is making to the script! They are... are... reprehensible! You cannot change the Turmish play!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 16
END

IF ~~ THEN BEGIN 26 // from:
  SAY #41310 /* ~Patron! You must do something about all this... this... improvisation! It is ghastly! We never know what is going to happen next! What is the point of memorizing our lines?!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 17
END

IF ~~ THEN BEGIN 27 // from:
  SAY #41314 /* ~Patron! Zaren has mentioned to you his desire to change things in the play. And some of us are beginning to feel the same!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 18
END

IF ~~ THEN BEGIN 28 // from:
  SAY #41318 /* ~This play is a masterpiece! You have some gall thinking you can change it for the better!~ */
  IF ~~ THEN EXTERN ~BDACT02~ 7
END

IF ~~ THEN BEGIN 29 // from:
  SAY #41321 /* ~Because we have to be finished for rehearsal, you fool! We... we cannot live like this! We do not get paid enough to put up with this!~ */
  IF ~~ THEN EXTERN ~BDACT02~ 8
END

IF ~~ THEN BEGIN 30 // from:
  SAY #41323 /* ~You dare?! I am a professional, and I cannot continue to work with all these constant changes!~ */
  IF ~~ THEN EXTERN ~BDACT05~ 20
END

IF ~~ THEN BEGIN 31 // from:
  SAY #41327 /* ~And what is wrong with that? Afraid of a few changes? You are not enough of an actor to cope, Ketrick?~ */
  IF ~~ THEN EXTERN ~BDACT02~ 11
END

IF ~~ THEN BEGIN 32 // from:
  SAY #41347 /* ~I... suppose the patron is correct.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 84
END

IF ~~ THEN BEGIN 33 // from:
  SAY #41353 /* ~Hmph. We are just supposed to listen to this and all will be better?~ */
  IF ~~ THEN EXTERN ~BDACT02~ 12
END

IF ~~ THEN BEGIN 34 // from:
  SAY #41369 /* ~But it will serve as an excellent reason not to. Come, Ketrick... remember your days as a starving actor and be thankful.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 84
END

IF ~~ THEN BEGIN 35 // from:
  SAY #41371 /* ~I see.~ */
  IF ~~ THEN EXTERN ~BDACT02~ 14
END

IF WEIGHT #3 ~  Global("ZarenTalk1","AR0523",5)
~ THEN BEGIN 36 // from:
  SAY #41375 /* ~This? This script you have written, patron, is hardly better!~ */
  IF ~~ THEN DO ~SetGlobal("ZarenTalk1","AR0523",8)
~ EXTERN ~BDACT05~ 23
END

IF ~~ THEN BEGIN 37 // from:
  SAY #41380 /* ~I agree. If anything, you have made the Turmish play better than it was. Congratulations, patron. You have done the impossible.~ */
  IF ~~ THEN EXTERN ~BDACT02~ 15
END

IF ~~ THEN BEGIN 38 // from:
  SAY #42055 /* ~I have never been part of such a travesty. I regret that I ever lowered myself to be a part of this troupe.~ */
  IF ~  GlobalLT("playmistake","GLOBAL",3)
~ THEN EXTERN ~BDHIGG01~ 141
  IF ~  GlobalGT("playmistake","GLOBAL",2)
~ THEN EXTERN ~BDHIGG01~ 142
END

IF ~~ THEN BEGIN 39 // from:
  SAY #42087 /* ~A truly commendable effort on all of our parts. I did not think I had joined true peers of mine when I came to this troupe, but obviously I was mistaken.~ */
  IF ~~ THEN EXTERN ~BDACT01~ 6
END

IF ~~ THEN BEGIN 40 // from:
  SAY #42100 /* ~You should have done it. Now you have made fools of us all.~ */
  IF ~~ THEN EXTERN ~BDHIGG01~ 164
END

IF WEIGHT #4 ~  GlobalGT("PlayQuality","GLOBAL",9)
!Global("BardPlotOn","GLOBAL",2)
~ THEN BEGIN 41 // from:
  SAY #42112 /* ~This is one of the finest troupes I have been part of. Truly, they deserve my presence here. We will do well with this play, I think.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~  GlobalLT("PlayQuality","GLOBAL",1)
!Global("BardPlotOn","GLOBAL",2)
~ THEN BEGIN 42 // from:
  SAY #42113 /* ~Ach, this play is going to be an embarrassment, I just know it! Awful, awful! Why did I ever listen to that horrid little Higgold?!~ */
  IF ~~ THEN EXIT
END
