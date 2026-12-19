// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DOPPSM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOPPSM~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #981 /* ~It is a day to get out into the world, to breathe in the fresh air.~ */
  IF ~~ THEN REPLY #988 /* ~ 'Tis no trick. *cough* *cough* Nevertheless, you are correct about one thing, my oafish friend. I do not deserve happiness. Please, leave me to my excruciatingly painful death. I am close now... Spanky, I miss you!~ */ DO ~SetGlobal("CheckedSevenSuns","GLOBAL",2)
~ GOTO 2
  IF ~~ THEN REPLY #989 /* ~Ah, thank you, Minsc. May I have a moment alone?~ */ DO ~SetGlobal("AskedForTour","GLOBAL",1)
SetGlobal("CheckedSevenSuns","GLOBAL",2)
~ GOTO 1
  IF ~~ THEN REPLY #990 /* ~At last Boo is mine! I cannot believe this stupid trick worked. Come, noble hamster, a life of frivolity awaits.~ */ DO ~SetGlobal("CheckedSevenSuns","GLOBAL",2)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #982 /* ~Too bad, though...~ */
  IF ~~ THEN REPLY #991 /* ~All right, all right. It was only a jest, Minscy. I meant no harm.~ */ GOTO 7
  IF ~~ THEN REPLY #992 /* ~There is nothing I want here. Goodbye.~ */ GOTO 3
  IF ~Global("AskedForTour","GLOBAL",1)
~ THEN REPLY #993 /* ~Perhaps I have come back to release you and ask forgiveness. Perhaps...~ */ GOTO 8
  IF ~~ THEN REPLY #994 /* ~I am truly sorry for what was said earlier. I do intend to rescue you.~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #983 /* ~It's too bad that I won't live to enjoy it.~ */
  IF ~~ THEN REPLY #995 /* ~I'm not going to leave you here for long, just until I find the key for your chains.~ */ GOTO 3
  IF ~~ THEN REPLY #996 /* ~You had best leave, and quickly. If I find my release from here, I will have your head on a pike! It will be as I should have done long ago!~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0
  SAY #984 /* ~Hadn't you heard, old friend? I've got the Calimshan itch. Alas, poor Jan! *sob* *sob*~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #6587 /* ~The prophecy of Sekolah

The talk with Prince Villynaty has ended in a fight. Once I defeat him, I suppose all that will remain will be to return to King Ixilthetocal with his heart.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #985 /* ~Only death will cure this itch. I shall not live out this day. Oh, terrible powers of the heavens! Why will you let me die without granting me a final wish? Cruel, cruel fate!~ */
  IF ~~ THEN REPLY #997 /* ~Do you think me so weak of mind as to believe you, or so weak of spirit as to beg you? No, your choice is made clear and I will not indulge you further.~ */ GOTO 5
  IF ~~ THEN REPLY #998 /* ~No matter. Goodbye, Jaheira.~ */ GOTO 5
  IF ~~ THEN REPLY #999 /* ~Then we have nothing more to discuss. ~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.2
  SAY #986 /* ~I do have one final wish... no, no. I do not wish to burden my companions with my death. My teensy-weensy wish is unimportant. Travel on, good Minsc. Carry the torch and so forth.~ */
  IF ~~ THEN JOURNAL #6587 /* ~The prophecy of Sekolah

The talk with Prince Villynaty has ended in a fight. Once I defeat him, I suppose all that will remain will be to return to King Ixilthetocal with his heart.~ */ EXTERN ~SSUNGU~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #987 /* ~Truly, it is a small thing. As a child, I had a pet hamster, named Spanky. Those were the only pure days in my life. Every day was perfection. Oh, the pain! If I could just hold a hamster while I die, perhaps I could capture the innocence of my youth and die a happy gnome.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.0
  SAY #16590 /* ~Rielev~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.2 1.3 2.1
  SAY #11853 /* ~I have no desire to speak with you further.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
