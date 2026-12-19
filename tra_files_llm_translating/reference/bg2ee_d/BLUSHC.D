// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BLUSHC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BLUSHC~

IF ~~ THEN BEGIN 0 // from:
  SAY #2101 /* ~Lissa, what is happening?~ */
  IF ~~ THEN REPLY #2113 /* ~Perhaps he has changed. I shall have to trust Lissa, though I suspect that Vaelag will not become a good husband. I cannot bear to hurt Lissa and so, I shall leave again. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */ GOTO 1
  IF ~~ THEN REPLY #2114 /* ~My thanks, in advance. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #2102 /* ~Why? Did you not leave him because of his cruelty? ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2103 /* ~He is a beast! He is a criminal and a murderer! Why can't you see that?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2104 /* ~What if he hurts Jaella again?~ */
  IF ~~ THEN REPLY #2115 /* ~I understand this. But be aware that I will leave the party if word comes to me of Vaelag's return to violence. I do have contingency plans to deal with him. Let us take to the road, <CHARNAME>. My sword arm needs a bit of exercise.~ */ GOTO 4
  IF ~~ THEN REPLY #2116 /* ~Well done, friends of Jan. You found a way to cure the poor girl.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #2105 /* ~I've only asked about the things that you told me.~ */
  IF ~~ THEN JOURNAL #6555 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Aerie forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Aerie not only to life, but has removed the vampiric curse from her as well. ~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2106 /* ~Go if you must. I'm sorry that I couldn't offer more help to you.~ */
  IF ~~ THEN REPLY #2117 /* ~It did. She's recovered and is acting like a child again, playing with Tat and the kitty. Go upstairs and see Jan.~ */ GOTO 6
  IF ~~ THEN REPLY #2118 /* ~Madulf wants to make a deal with the village

It seems obvious that Madulf and his followers are not responsible for the deaths in Imnesvale. If he can be believed, some of his people were murdered as well. The ogre has asked me to bring word to Minister Lloyd and tell him that he wishes an alliance... Madulf and his followers will protect the village from the orcs in the hills if the villagers will leave them in peace and let them trade occasionally. I have agreed to bring this proposal before the mayor, but have not promised anything.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #2107 /* ~I fear for her life, her and the girl. You've met Vaelag now; what do you think?~ [JANJAN76] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #2108 /* ~It did seem like he was ready to kill you for insulting him. He's a violent sort who is used to power and seems to enjoy wielding it. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #2109 /* ~He seems like a pleasant enough fellow. I wouldn't worry about it. Lissa does trust him, after all. ~ */
  IF ~~ THEN REPLY #2119 /* ~Investigate the deaths in the Umar Hills

Now that Madulf and his band have been killed, I can return to the mayor and tell him that the deed has been done. Hopefully the village will be safe from here on.~ */ GOTO 9
  IF ~~ THEN REPLY #2120 /* ~Ah, Jansen! Been here all the time while your cronies look for a cure. She recovered on her own. No thanks to you.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #2110 /* ~I'll be honest with you. This issue is of great importance to me. I have contacts in the city, and if I find out that he's hurt her again, I'll hurt him. I should like your support when the time comes.~ */
  IF ~~ THEN JOURNAL #6556 /* ~Lavok is dead, the sphere returned

The planar sphere has returned to our home plane, and I have fulfilled my end of the bargain by bringing Lavok outside of the sphere to die under his home sky. He passed peacefully and with little comment other than to thank me.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #2111 /* ~If I am able to support you when that time comes, I will.~ */
  IF ~~ THEN REPLY #2121 /* ~You listen, girl, this is between me and him. He's been trying to steal you from me ever since we first met.~ */ GOTO 11
  IF ~~ THEN REPLY #2122 /* ~You've been away too long, boy. You don't know whom you're talking to. Guards! Take him outside. ~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #2112 /* ~I do have concerns of my own, Jan. My own quest takes precedence over your personal concerns.~ */
  IF ~~ THEN JOURNAL #6557 /* ~Inside the planar sphere

I have encountered and defeated Lavok, only to discover that an evil force had inhabited his body. The dying Lavok is once again himself, openly regretful of his evil past. He wishes nothing more than to die under the skies of Faerûn.

He said that when the sphere is entered, it automatically travels between the planes as a self-defense measure. To get back home, I have to go outside and find the heart of a demon, and then place it in the great golem that powers the sphere. While I hunt, Lavok will set the machine so that it will return to Faerûn. There is no other way home.~ */ EXIT
END
