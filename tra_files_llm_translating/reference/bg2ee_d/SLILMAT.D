// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLILMAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLILMAT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 14 even though they appear after this state */
~  !Global("SpawnHabib","GLOBAL",6)
!Global("SpawnHabib","GLOBAL",7)
~ THEN BEGIN 0 // from:
  SAY #28925 /* ~Greetings to you, my <BROTHERSISTER>, and welcome to a refuge for the suffering and those in need. Ilmater offers shelter and healing to all who desire it... what is it that I can do for you?~ */
  IF ~~ THEN REPLY #28926 /* ~I would like to see your services.~ */ GOTO 1
  IF ~~ THEN REPLY #28927 /* ~Tell me about Ilmater, if you could.~ */ GOTO 2
  IF ~~ THEN REPLY #28928 /* ~Nothing, actually.~ */ GOTO 4
  IF ~  PartyHasItem("miscbu")
~ THEN REPLY #58237 /* ~I have a strange request... brother. I have the heart of a man that died in shame.~ */ GOTO 10
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #28929 /* ~Of course, my <BROTHERSISTER>... please come with me.~ */
  IF ~~ THEN DO ~StartStore("slilmat",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #28930 /* ~Ilmater is kind and good, aiding those in need. We are taught to help all, no matter who they are. The holy take on the burden of others.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #28931 /* ~As you can see, there is much call for the Crying God's compassion here in Athkatla. We would ask that you give, if you can afford... if not, it is no matter.~ */
  IF ~~ THEN REPLY #28932 /* ~Could I see your services?~ */ GOTO 1
  IF ~~ THEN REPLY #28934 /* ~I see. I shall be going.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.2 3.1
  SAY #28935 /* ~May Ilmater watch over you, my <BROTHERSISTER>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #29039 /* ~This be a sacred church of Ilmater! All are welcome and treated with kindness and dignity! You are unwelcome here if you cannot treat others as equals. Leave this place.~ */
  IF ~~ THEN DO ~SetGlobal("UnwelcomeIlmater","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 14 even though they appear after this state */
~  Global("UnwelcomeIlmater","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #29040 /* ~I shall not deal with those who cannot show respect to one so obviously in need. Please leave this holy place, my <BROTHERSISTER>.~ */
  IF ~  PartyGoldGT(99)
~ THEN REPLY #29041 /* ~Perhaps a donation of 100 gold pieces would restore myself in Ilmater's eyes?~ */ DO ~TakePartyGold(100)
~ GOTO 7
  IF ~~ THEN REPLY #29042 /* ~I meant nothing by it, Brother.~ */ GOTO 8
  IF ~~ THEN REPLY #29043 /* ~Fine, I'll go.~ */ GOTO 9
  IF ~  PartyHasItem("miscbu")
~ THEN REPLY #58245 /* ~Please, I have a strange request. I have the heart of a man that died in shame.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #29044 /* ~*sigh* It will serve to aid those that you have scorned, my <BROTHERSISTER>. Please do not do so again in the future.~ */
  IF ~~ THEN DO ~SetGlobal("UnwelcomeIlmater","GLOBAL",0)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #29045 /* ~Then your unkindness was thoughtless and undeserved. Please... go.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #29047 /* ~Go in peace, <BROTHERSISTER>, and think about your deeds this day.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.3 6.3
  SAY #58238 /* ~Interesting, though not unheard of. We often try to guide those that have already fallen. Some live well and then fall unexpectedly. Tell me of this man.~ */
  IF ~~ THEN REPLY #58240 /* ~Yoshimo, a friend that was forced into treachery. He begged that Ilmater spare his soul from the Hell he was promised.~ */ GOTO 11
  IF ~~ THEN REPLY #58241 /* ~Yoshimo, a traitor. I do not know if he lied or not, but he did beg Ilmater to take his heart as he fell. He feared the Hell he was promised.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1
  SAY #58242 /* ~I see. Events took him further than he expected, and he suffered as he struggled between duty and conscience. I have seen such torment in souls before. ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #58243 /* ~Very well, we shall take his heart unto the breast of Ilmater. The Crying God will determine what torment is deserved or not. ~ */
  IF ~~ THEN DO ~TakePartyItem("miscbu")
~ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #58244 /* ~If there is suffering undeserved, this Yoshimo will see relief in his eternal rest. ~ */
  IF ~~ THEN DO ~SetGlobal("yoshimos_heart","GLOBAL",1)
AddexperienceParty(200000)
~ EXIT
END

IF WEIGHT #0 ~  Global("SpawnHabib","GLOBAL",8)
~ THEN BEGIN 14 // from:
  SAY #59845 /* ~Oh... dear. You really must forgive him. He does that on occasion.~ */
  IF ~~ THEN REPLY #59846 /* ~Who WAS that?!~ */ DO ~SetGlobal("SpawnHabib","GLOBAL",9)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #59847 /* ~One of the locals. A... ah... thief, I believe, from Calimshan. His name is Habib, and as far as I can tell, he feels guilty about his profession, so he tolls to Ilmater for forgiveness.~ */
  IF ~~ THEN REPLY #59848 /* ~So why doesn't he tithe like a regular person?!~ */ GOTO 16
  IF ~~ THEN REPLY #59849 /* ~He throws his money into the church?~ */ GOTO 16
  IF ~~ THEN REPLY #59850 /* ~That's it! I'm going to kill him!~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 15.2
  SAY #59851 /* ~He is afraid to come into the church for fear we will turn him in. Poor, skittish fellow. Have mercy on him, dear <PRO_MANWOMAN>.~ */
  IF ~~ THEN EXIT
END
