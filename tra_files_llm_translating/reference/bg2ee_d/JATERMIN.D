// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JATERMIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JATERMIN~

IF ~Global("TerminselSpawn","GLOBAL",5)
~ THEN BEGIN 0 // from:
  SAY #18946 /* ~Hello, young lady. Might I have a word or two?~ [TERMIN06] */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 187
END

IF ~~ THEN BEGIN 1 // from:
  SAY #19434 /* ~Perhaps we have met. We traveled in much the same circles, though not at the same time. Terminsel is the... ahh... name, and I should like to ask ye a question.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 188
END

IF ~~ THEN BEGIN 2 // from:
  SAY #19436 /* ~Yes, well, calm down for the moment, if ye will. I am well versed in the events that have occurred, and I have but a simple question to put to ye.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 189
END

IF ~~ THEN BEGIN 3 // from:
  SAY #19439 /* ~Oh, this will clear up a great many things. I care little for the specifics of what occurred in the Harper Hold. No, Jaheira, I've a question of a different sort to ask.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #19457 /* ~For better or for worse, ye have thrown thy fate in with this <CHARNAME>, and <PRO_HESHE> is, among many other things, a child of Bhaal. Yes, I know of this, so look ye not surprised.~ */
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN GOTO 5
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #19459 /* ~I know of thy feelings for him, and the turmoil within ye. A rocky road is this relationship, worse still in the midst of avenging fallen friends and lovers.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.0
  SAY #19633 /* ~In the end, ye have gone against thine own fellows guided by your heart; ye have seen <CHARNAME>'s actions and served with <PRO_HIMHER> through battle and peace.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #19656 /* ~Ye have done what ye have done, there is no denying... The reasons for which are thine, and I trust they are valid—if ye believe them to be. This is my question, Jaheira: Did you do the right thing?~ [TERMIN08] */
  IF ~ReputationLT(Player1,15)
OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN EXTERN ~JAHEIRAJ~ 190
  IF ~ReputationGT(Player1,14)
OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN EXTERN ~JAHEIRAJ~ 192
  IF ~ReputationLT(Player1,10)
OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN DO ~AddXPObject(Player1,100000)
~ EXTERN ~JAHEIRAJ~ 190
  IF ~ReputationGT(Player1,9)
OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN DO ~AddXPObject(Player1,100000)
~ EXTERN ~JAHEIRAJ~ 192
END

IF ~~ THEN BEGIN 8 // from:
  SAY #19690 /* ~Tell me true, Jaheira.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 191
END

IF ~~ THEN BEGIN 9 // from:
  SAY #19703 /* ~Hmm. I see. If you are doubting, then perhaps ye are not as much in the right as ye thought. I leave ye with that thought. I'm sure it will serve as penance enough. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #19711 /* ~Fare thee well. Ye shall need my good thoughts.~ */
  IF ~~ THEN DO ~EscapeArea()
~ SOLVED_JOURNAL #19636 /* ~Jaheira judged by the Harpers

The man who gave me Jaheira's note returned, appearing to have full knowledge of the incident with Galvarey and Dermin, and more than a little knowledge of myself. His only concern, it seems, was to ask Jaheira if she regretted her actions... and she was not sure. The man was disappointed and told her that perhaps she was not as in the right as he thought... and that her doubt would be punishment enough. And then he left.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #19734 /* ~Then that is the measure from which the incident shall be judged. Think no more of it.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #19735 /* ~Oh, and before I forget, this little item was meant for ye. I believe it was forgotten in all the excitement. Wear it with pride, will ye? And get back to work.~ */
  IF ~~ THEN DO ~GiveItemCreate("MISC5X","Jaheira",0,0,0)
SetGlobal("ElminsterForgives","GLOBAL",1)~ EXTERN ~JAHEIRAJ~ 193
END

IF ~~ THEN BEGIN 13 // from:
  SAY #19737 /* ~Yes, well, one must keep amused in one's old age. Good luck, Jaheira, and do not think thyself abandoned for the actions of a few. We simply do not work like that.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetInterrupt(FALSE)
CreateVisualEffectObject("SPFLESHS",Myself)
Wait(1)
Polymorph(ELMINSTER)
EscapeArea()
~ SOLVED_JOURNAL #19681 /* ~Jaheira judged by the Harpers

The man who gave me Jaheira's note returned, appearing to have full knowledge of the incident with Galvarey and Dermin, and more than a little knowledge of myself. His only concern was to ask Jaheira if she regretted her actions... and she did not.

Jaheira's steadfast belief in her cause appears to have won the day. The Harpers have judged the matter closed and will not pursue me further... and on top of this, Jaheira has been given a Harper pin, an honor that not all Harpers can claim.

And it appears that "Terminsel" turned out to be none other than Elminster himself. Odd, I have heard he does not usually get involved in such things. His interest in those in my company is quite curious.~ */ EXIT
END

IF ~Global("TerminselSpawn","GLOBAL",2)
~ THEN BEGIN 14 // from:
  SAY #26958 /* ~Good morning, my lad. How are ye this morn? I did not wish to startle ye, but I was walking by and could not help but notice this note blowing in the wind.~ [TERMIN02] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #26959 /* ~It looks important, and I should not wish anyone to lose what is really important. Do ye hear what I am saying to thee? I thought so. Good luck.~ */
  IF ~~ THEN DO ~GiveItemCreate("MISC7G",Player1,0,0,0)
EscapeArea()
~ UNSOLVED_JOURNAL #47985 /* ~The return to Harper Hold

A strange man showed up and handed me a note from Jaheira, indicating that it was quite important. On reading, I discovered that Jaheira has left for Harper Hold in Athkatla on her own, deciding to spare me the revenge of the Harpers, and has forbidden me from following her.~ */ EXIT
END
