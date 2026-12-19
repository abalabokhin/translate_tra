// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DOGHMA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOGHMA~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #29054 /* ~Praise Oghma, the beneficent master of knowledge, invention, and inspiration. Come, seeker, and be welcome within his temple. What can I provide for you?~ */
  IF ~~ THEN REPLY #29058 /* ~I would like to see your services.~ */ GOTO 4
  IF ~~ THEN REPLY #29069 /* ~Can you tell me about Oghma?~ */ GOTO 2
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45731 /* ~I have a question... a friend has been taken captive by the Cowled Wizards. Do you know where they keep their prisoners?~ */ GOTO 5
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45733 /* ~Do you know anything about the war between the thieves' guilds?~ */ GOTO 8
  IF ~Global("RevealUmar","GLOBAL",1)
OR(4)
PartyHasItem("miscbl")
PartyHasItem("miscbm")
PartyHasItem("miscbn")
PartyHasItem("miscbo")~ THEN REPLY #57916 /* ~A friend is afflicted by vampirism. An old book suggested that followers of Oghma might know something about that.~ */ GOTO 10
  IF ~~ THEN REPLY #29059 /* ~I don't need anything.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.5 3.4 7.4 9.4
  SAY #29060 /* ~Then go in peace and strive for greater understanding, seeker.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 7.0 9.0
  SAY #29062 /* ~An idea is a powerful thing, seeker. It can sweep across Faerûn faster than a man can ride. Ideas are tools and knowledge is power...~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #29064 /* ~Oghma teaches that knowledge must be collected and disseminated, and wisdom applied to its use. The Wise God teaches that ideas must never be stifled.~ */
  IF ~~ THEN REPLY #29066 /* ~Could I see your services?~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45737 /* ~I have a question... a friend has been taken captive by the Cowled Wizards. Do you know where they keep their prisoners?~ */ GOTO 5
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45738 /* ~Do you know anything about the war between the thieves' guilds?~ */ GOTO 8
  IF ~Global("RevealUmar","GLOBAL",1)
OR(4)
PartyHasItem("miscbl")
PartyHasItem("miscbm")
PartyHasItem("miscbn")
PartyHasItem("miscbo")~ THEN REPLY #57920 /* ~A friend is afflicted by vampirism. An old book suggested that followers of Oghma might know something about that.~ */ GOTO 10
  IF ~~ THEN REPLY #29068 /* ~I'll be going now.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 0.0 3.0 7.2 9.2
  SAY #29070 /* ~Of course, seeker. All should benefit from greater wisdom and understanding.~ */
  IF ~~ THEN DO ~StartStore("doghma",LastTalkedToBy())
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2 3.1 9.1
  SAY #45739 /* ~An interesting question. Unfortunately, I cannot answer. All I know is that the Cowled Wizards did not build their magical prison inside of this city.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #45741 /* ~The wizards hired many followers of Gond to make their prison a trap with no exit... but Gond's faithful would never reveal the details of the bargain.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #45742 /* ~If you cannot convince the wizards to return your friend, then your quest may be hopeless. But do not give up... the information you seek must exist.~ */
  IF ~~ THEN REPLY #45745 /* ~Can you tell me about Oghma?~ */ GOTO 2
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45746 /* ~What do you know about this war between the thieves' guilds here in the city?~ */ GOTO 8
  IF ~~ THEN REPLY #45747 /* ~I'd like to see your services.~ */ GOTO 4
  IF ~Global("RevealUmar","GLOBAL",1)
OR(4)
PartyHasItem("miscbl")
PartyHasItem("miscbm")
PartyHasItem("miscbn")
PartyHasItem("miscbo")~ THEN REPLY #57921 /* ~A friend is afflicted by vampirism. An old book suggested that followers of Oghma might know something about that.~ */ GOTO 10
  IF ~~ THEN REPLY #45748 /* ~I'll be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 8 // from: 0.3 3.2 7.1
  SAY #45749 /* ~I am aware that the Shadow Thieves are extremely powerful in Amn. Their power goes beyond mere brute force and subtle influence as well.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #45751 /* ~If there is someone standing against such a group, they must have something to aid them... perhaps powerful magic. ~ */
  IF ~~ THEN REPLY #45752 /* ~Can you tell me about Oghma?~ */ GOTO 2
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45753 /* ~A friend has been taken captive by the Cowled Wizards... do you know where they might keep their prisoners?~ */ GOTO 5
  IF ~~ THEN REPLY #45754 /* ~I'd like to see your services.~ */ GOTO 4
  IF ~  Global("RevealUmar","GLOBAL",1)
OR(4)
PartyHasItem("miscbl")
PartyHasItem("miscbm")
PartyHasItem("miscbn")
PartyHasItem("miscbo")
~ THEN REPLY #57922 /* ~A friend is afflicted by vampirism. An old book suggested that followers of Oghma might know something about that.~ */ GOTO 10
  IF ~~ THEN REPLY #45755 /* ~I'll be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 10 // from: 0.4 3.3 7.3 9.3
  SAY #57917 /* ~Hmmm. We have archived books on many subjects. I doubt I could give you specifics... Wait... I do recall a text that dealt with that particular problem...~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #59365 /* ~We had a theft some time back, not long ago. There were three books taken, each on a different subject dealing with vampirism. ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #59366 /* ~The... Dea Vampir Becomos, Conjur Ota Servanta, and Vampiricus Omnibus. Yes, those were the ones. I cannot tell you much about their contents though. ~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #59368 /* ~I'm not too sure where they were acquired... hmm... I seem to recall that the Vampiricus Omnibus was bought from a dealer in Imnesvale, in the Umar Hills. ~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1100")~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #59369 /* ~I'm afraid that's all I know. Has that been of service to you?~ */
  IF ~Global("UmarCut","Global",1)~ THEN REPLY #59370 /* ~I've already been to Imnesvale. I didn't find much directly related to the book.~ */ UNSOLVED_JOURNAL #32084 /* ~The final battle with Bodhi

I spoke to the head of the temple of Oghma, and he mentioned several books that revealed much on curing those afflicted with vampirism, particularly the "Vampiricus Omnibus." He couldn't say much about the books, however, other than that they were acquired from a bookseller in Imnesvale.~ */ GOTO 15
  IF ~~ THEN REPLY #59371 /* ~Possibly. Thanks for your time.~ */ UNSOLVED_JOURNAL #32084 /* ~The final battle with Bodhi

I spoke to the head of the temple of Oghma, and he mentioned several books that revealed much on curing those afflicted with vampirism, particularly the "Vampiricus Omnibus." He couldn't say much about the books, however, other than that they were acquired from a bookseller in Imnesvale.~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #59372 /* ~I don't know what else to say. I would suggest that you read the Vampiricus Omnibus itself for the information you seek, but I do not have access to it myself.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #59373 /* ~The book would likely help you in your task. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.1
  SAY #59374 /* ~No trouble.~ */
  IF ~~ THEN EXIT
END
