// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW10~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #52698 /* ~Ahh! I didn't see you approach. My failing eyes shall net me a blade in my back soon enough, I swear it. I should be at home, dying properly like an old male drow, rather than here listening to tales so often.~ */
  IF ~~ THEN REPLY #52700 /* ~Can I ask you some questions?~ */ GOTO 3
  IF ~~ THEN REPLY #52701 /* ~Do you have any tales of your own?~ */ GOTO 1
  IF ~~ THEN REPLY #52702 /* ~I'll be on my way.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #52703 /* ~I have many tales of my past, but I have told them so often I do not care to repeat my words. Let the younger drow boast and beat their chests as they wish.~ */
  IF ~~ THEN REPLY #52704 /* ~Can I ask you some questions, then?~ */ GOTO 3
  IF ~~ THEN REPLY #52705 /* ~I'll be on my way.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.1
  SAY #52706 /* ~Yes, yes, as you wish.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)~ THEN BEGIN 3 // from: 0.0 1.0 8.0 10.0 14.0 21.0
  SAY #52708 /* ~Go ahead and ask if you need to know something. I suppose I am old enough that I can sit still and answer a query or two.~ */
  IF ~~ THEN REPLY #52710 /* ~Tell me of Lolth.~ */ GOTO 4
  IF ~~ THEN REPLY #52711 /* ~Tell me of House Despana.~ */ GOTO 9
  IF ~GlobalGT("PhaereJob","GLOBAL",0)~ THEN REPLY #52712 /* ~Do you know anything of Phaere or Solaufein?~ */ GOTO 11
  IF ~~ THEN REPLY #52713 /* ~Do you know anything of dragons in the area?~ */ GOTO 15
  IF ~~ THEN REPLY #52714 /* ~I'll be going now.~ */ GOTO 22
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #52716 /* ~Ahhhh, I'll not be one to talk overmuch of the Spider Queen. She is a proud one, Lolth is, and she rules her cities with a careful eye. If you've any sense, you'll never mention any of the... other... gods.~ */
  IF ~~ THEN REPLY #52717 /* ~Other gods?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #52724 /* ~Oh, yes. Vhaeraun, the thief god, and Ghaunadaur, the slime god of the caverns, are two of her most implacable foes. And then, of course, there is Eilistraee...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #52725 /* ~The Dark Maiden is a good deity of our kind, if such a thing exists. She seeks to turn us from our path of darkness, you see. Hah! But such gods hold little truck with most of the drow. Lolth is paramount.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #52728 /* ~The Spider Queen is a jealous goddess, reserving all worship for herself. Most drow will not even breathe the names of the others for fear of retribution. Myself, I am old enough to care little any longer.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #52730 /* ~But surely you know all of this. I am not saying anything that any drow would not know, yes? Overlook my long-windedness, if you can.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 9 // from: 3.1
  SAY #52734 /* ~A strong House, branches of which you'll find in cities other than simply Ust Natha. Many of the great families have their beginnings here in the first city, yes?~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #52735 /* ~Despana is high in Lolth's favor, and many say that it schemes to place itself above all others here. I know little of such plans, however.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 11 // from: 3.2
  SAY #52736 /* ~Hmm? Oh, yes... the daughter of House Despana and the commander of the Male Fighters' Society. Oh, yes indeed... there is a history there if you have not heard it from elsewhere.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #52737 /* ~It is said that the daughter Phaere held this Solaufein in high esteem once. And not merely as a personal male, as Lolth decrees... she did not use him and cast him off as is a female's wont.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #52738 /* ~It is said that Phaere held feelings for the commander that were most un-drow-like indeed. The matron mother of the Despana was greatly displeased by her daughter's weakness.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #52739 /* ~What was done then, who knows? It is obvious they hold no regard for each other now. Indeed, the commander would be a drider were it not for his position and favor in another House of great rank.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 15 // from: 3.3
  SAY #52740 /* ~Hm. I know of only one dragon that inhabits the near caverns of the Underdark, and that is the ancient silver beast, Adalon... she who was sent by our surface cousins to guard the old passages.~ */
  IF ~~ THEN REPLY #52754 /* ~Yes, that one... what can you tell me about her?~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #52748 /* ~It is said that the silver dragon once had a mate, long ago... a mate who was captured by our people when we were still dwellers of the southern reaches. The heart of her mate was ripped from its body whole, as I hear.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #52749 /* ~The queen of the drow used its heart in a ceremony of great darkness, one that angered an old, pale god of the surface elves... I know not which one. Does it matter?~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #52750 /* ~When we were driven beneath the surface, sentenced by our fiendish cousins, their god made a pact with Adalon. In return for her vow to guard the old passages to the surface, he would give her what she desired most.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #52752 /* ~At a time of her choosing, when she had grown old, Adalon could call on the god and he would grant her children... eggs that would be made real by the soul of her lost dragon love.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #52753 /* ~Or so the story goes. I hold little truck with it myself... but then I would never venture into those old passages just in case the tales of her presence are true.~ */
  IF ~~ THEN REPLY #52755 /* ~Is there any news more recent? Perhaps you've heard of her eggs?~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #52756 /* ~Well... I have heard the passages to the surface are open once more. At least the matron mothers certainly believe so, gathering their armies as they are. Perhaps Adalon is dead; I know not.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 22 // from: 3.4
  SAY #52758 /* ~As you wish, <MALEFEMALE>. On your way, then.~ */
  IF ~~ THEN EXIT
END
