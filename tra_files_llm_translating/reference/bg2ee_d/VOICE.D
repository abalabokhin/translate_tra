// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VOICE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VOICE~

IF ~~ THEN BEGIN 0 // from:
  SAY #9194 /* ~Jan~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9195 /* ~My brother, Elgar Buttercup, had skin the shade of charcoal, too. Well, technically it WAS charcoal. He died in a nasty fire, you see. ~ */
  IF ~~ THEN EXTERN ~WARRID~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9196 /* ~You do love the sound of your own voice, don't you, gnome?~ */
  IF ~~ THEN EXTERN ~WARRID~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9197 /* ~My own voice? Heartless wench! Do you not know? I am deaf. I have never heard the sound of my own voice. I read lips... *sob*... only lips...~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 4 // from:
  SAY #9198 /* ~Deaf? Truly? In the Underdark, the deaf are killed or used in pain threshold experiments.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9199 /* ~I heard that! In fact, it reminds me of the time I was eaten by an avatar of Lolth. I was stuck inside her stomach with a miserable drow called Biffle Chump for days. Of course, I was forced to eat him. A matter of survival, you understand. Nothing personal. He tasted a bit like chicken.~ */
  IF ~~ THEN EXTERN ~MESSED~ 1
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9200 /* ~<CHARNAME>, how is it that you travel with such a wee buffoon?~ */
  IF ~~ THEN EXTERN ~MESSED~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9201 /* ~Hey, don't look at me! You got him started.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #9202 /* ~Truthfully, it all goes back to the time that Jan's cousin, Plooty Paladin-piper, got caught in a nasty flesh-golem-eating contest...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9203 /* ~What I would have given for just a pinch of pepper!~ */
  IF ~~ THEN EXTERN ~SORCED~ 1
END

IF ~~ THEN BEGIN 10 // from:
  SAY #9224 /* ~Good, good, that's good...~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #9225 /* ~Mother, can we go now?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #9226 /* ~Of course, dears. Go on back to the sitting room while your father and I talk.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #9227 /* ~So who are these? Heathen you converted in Calimport, traveling pilgrims you stumbled across in Saradush?~ [MARIAX02] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #9228 /* ~Well, mageling, how goes the battle against all that is right and good in the world?~ [JANJAN52] */
  IF ~~ THEN EXTERN ~WHITKD~ 0
END

IF ~~ THEN BEGIN 15 // from:
  SAY #9229 /* ~(It would surely go better without annoying gnomes asking questions) Question not my designs, else you too will become an unwilling part of them.~ [EDWIN50] */
  IF ~~ THEN EXTERN ~OGRED~ 1
END

IF ~~ THEN BEGIN 16 // from:
  SAY #9230 /* ~I sometimes believe that it is my destiny to become a part of some incompetent mage's fizzled schemes. Golodon the Unmanned being a case in point. You too, I suppose.~ */
  IF ~~ THEN REPLY #9231 /* ~Maria, this is <CHARNAME>. We are searching for <PRO_HISHER> childhood companion, who—~ */ EXTERN ~OGRED~ 2
  IF ~~ THEN REPLY #9232 /* ~And by what authority do you make this threat? This is not the way of right-thinking servants of nature. Explain yourself.~ */ EXTERN ~WHITKD~ 2
END

IF ~~ THEN BEGIN 17 // from:
  SAY #9233 /* ~Cernd! You... you have been away some time. Much has changed.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #9234 /* ~So I see, though I am confused. The Great Druid has not heard good things about what has happened here. Attacks, threats, brutality.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #9235 /* ~I don't care, Keldorn! It has been two months since you were here last, and then it was barely for a day! Not even enough to leave your scent about this place...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from:
  SAY #9236 /* ~I am to be continually plagued by fools? Conversation with you does not rate highly on my list of things to accomplish. Run along now. (Yes, that will do.)~ */
  IF ~~ THEN EXTERN ~POISOD~ 0
END

IF ~~ THEN BEGIN 21 // from:
  SAY #9238 /* ~Truth be told, I feel a bit sorry for you. It must be frustrating to see your entire life's goals amount to absolutely nothing. ~ */
  IF ~~ THEN EXTERN ~POISOD~ 1
END

IF ~~ THEN BEGIN 22 // from:
  SAY #9239 /* ~What about me? What about my heart, Keldorn? What... if I don't love you anymore?~ [MARIAX08] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #9240 /* ~It is the new way, Cernd. We have a new leader to follow, and she has moved us in this direction.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #9241 /* ~What do you know of my goals, gnome?~ */
  IF ~~ THEN EXTERN ~WOMAND~ 1
END

IF ~~ THEN BEGIN 25 // from:
  SAY #9242 /* ~She? What of Gragus? Was he not the Great Druid of this wood?~ */
  IF ~~ THEN REPLY #9243 /* ~By the gods, Edwin, you mumble about them often enough. Oh! Looks like I've hit a vein. Sorry about that.~ */ EXTERN ~WOMAND~ 2
  IF ~~ THEN REPLY #9244 /* ~Yes, Cernd, but Gragus has been... replaced. Faldorn is the new leader's name, and none have dared challenge her yet.~ */ EXTERN ~WOMAND~ 3
END

IF ~~ THEN BEGIN 26 // from:
  SAY #9245 /* ~One day you will bow before me, gnome. That shall be a time of reckoning.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #9247 /* ~Maria!~ [KELDOR91] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #9248 /* ~If you say so. Let me know when it's time to bow. I might not notice it.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #9250 /* ~Such a ritual is unheard of and quite costly to the grove. I shall discuss this matter with her in a language that she will understand. Get out of my sight.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #9251 /* ~I... I've been seeing another man... The children and the servants already know... He—he took the girls out to the circus twice... oh, Keldorn...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #9253 /* ~Jan! I have heard that you are an inventor of sorts. Where do your interests lie in the field?~ [YOSHIM52] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #9254 /* ~Well, well, look who has come from the sheltered north to join his brothers in the trenches. Tell me, Cernd, are you here to lecture us? ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from:
  SAY #9255 /* ~This is not our role! Balance is the goal, not slaughter. Trademeet never gouged the land, and yet you besiege it. Where is Gragus? He would not allow this.~ */
  IF ~~ THEN EXIT
END
