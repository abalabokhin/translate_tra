// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SORREL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SORREL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #9695 /* ~<CHARNAME>! You do not need to...~ */
  IF ~~ THEN REPLY #9697 /* ~I believe he said he was talking to me, Jaheira. Shush yourself and take the gift.~ */ GOTO 1
  IF ~~ THEN REPLY #9698 /* ~Well, I suppose not. If you are sure you do not want it.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9696 /* ~Oh, no refunds at that price. The enchantment has already given it your faces when you handled it. But return to see my other wares, and I'll see what I can do.~ */
  IF ~~ THEN REPLY #9699 /* ~It is not by choice that my life is filled with chaos.~ */ JOURNAL #9705 /* ~Inside the planar sphere

I have encountered and defeated Lavok, only to discover that an evil force had inhabited his body. The dying Lavok is once again himself, openly regretful of his evil past, and is not at all what Valygar was expecting. The necromancer wishes nothing more than to die under the skies of Faerûn.

He said that when the sphere is entered, it automatically travels between the planes as a self-defense measure. To get back home, I have to go outside and find the heart of a demon, and then place it in the great golem that powers the sphere. While I hunt, Lavok will set the machine so that it will return to Faerûn. There is no other way home.~ */ GOTO 2
  IF ~~ THEN REPLY #9700 /* ~Yes, I've grown rather fond of it. Few men have my advantages.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #9701 /* ~Then I shall give it to you! A sign of friendship becomes your sign of caring. Just return to see my other items.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #9703 /* ~Nalia abducted by Isaea Roenall

I approached Corgeig, Isaea's superior in the government building, but without evidence, he considers the matter pretty much my word against Isaea's and will not consider any arguments from me until I have concrete evidence of Isaea's wrongdoing.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #9702 /* ~I don't want to talk about this, Viconia. Chatter with someone else.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #9704 /* ~Investigate the deaths in the Umar Hills

Anath's dying words said to use a glass to gather "what light is left" to avenge her pack. A hint, perhaps, to use something remaining from the old temple of Amaunator?~ */ EXIT
END
