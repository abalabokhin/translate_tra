// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WILMAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WILMAT~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #29083 /* ~Greetings, my <BROTHERSISTER>, and welcome to the humble abode of the One Who Endures. Ilmater shelters all in need and suffers himself for others' pain.~ */
  IF ~~ THEN REPLY #29084 /* ~I would like to see your services.~ */ GOTO 1
  IF ~~ THEN REPLY #29086 /* ~Tell me about Ilmater, if you could.~ */ GOTO 2
  IF ~~ THEN REPLY #29092 /* ~I see. I shall be going.~ */ GOTO 3
  IF ~  PartyHasItem("miscbu")
~ THEN REPLY #74275 /* ~I have a strange request... sister. I have the heart of a man that died in shame.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #29085 /* ~Of course, my <BROTHERSISTER>... please come with me.~ */
  IF ~~ THEN DO ~StartStore("wilmat",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #29088 /* ~Ilmater is the god of compassion and endurance, my <BROTHERSISTER>. We care for the lost children of the city. Such is the Crying God's will.~ */
  IF ~~ THEN REPLY #29089 /* ~Could I see your services?~ */ GOTO 1
  IF ~~ THEN REPLY #29090 /* ~I see. I shall be going.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.1
  SAY #29091 /* ~May Ilmater watch over you, my <BROTHERSISTER>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #103228 /* ~Interesting, though not unheard of. We often try to guide those that have already fallen. Some live well and then fall unexpectedly. Tell me of this man.~ */
  IF ~~ THEN REPLY #58240 /* ~Yoshimo, a friend that was forced into treachery. He begged that Ilmater spare his soul from the Hell he was promised.~ */ GOTO 5
  IF ~~ THEN REPLY #58241 /* ~Yoshimo, a traitor. I do not know if he lied or not, but he did beg Ilmater to take his heart as he fell. He feared the Hell he was promised.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #58242 /* ~I see. Events took him further than he expected, and he suffered as he struggled between duty and conscience. I have seen such torment in souls before. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #58243 /* ~Very well, we shall take his heart unto the breast of Ilmater. The Crying God will determine what torment is deserved or not. ~ */
  IF ~~ THEN DO ~TakePartyItem("miscbu")
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #58244 /* ~If there is suffering undeserved, this Yoshimo will see relief in his eternal rest. ~ */
  IF ~~ THEN DO ~SetGlobal("yoshimos_heart","GLOBAL",1)
AddexperienceParty(200000)
~ EXIT
END
