// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MRSHADE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MRSHADE~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11508 /* ~The future, the past, the present. All of these things and nothing. Tell me <GABBER>, are you prepared to answer a question?~ */
  IF ~~ THEN REPLY #11509 /* ~Alone, I am no match for the essence of a dark god, but that is where faith comes in, is it not? Come, friend, let us forge a path of light into this world.~ */ GOTO 2
  IF ~~ THEN REPLY #11510 /* ~I will answer your question if it leads to you making some sense.~ */ GOTO 1
  IF ~~ THEN REPLY #11513 /* ~I will answer your question if it leads to you making some sense.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1 3.2 5.1 11.1
  SAY #11511 /* ~I will answer none of your questions.~ */
  IF ~~ THEN REPLY #11514 /* ~I will answer none of your questions.~ */ GOTO 6
  IF ~~ THEN REPLY #11515 /* ~I suffer a terrible curiosity; I see paths that branch in a thousand directions, and each a thousand again, but for all I see, <CHARNAME> remains a mystery.~ */ GOTO 2
  IF ~~ THEN REPLY #11532 /* ~This is the end, m'<PRO_LADYLORD>. It always was... My destiny demands it as much as yours.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.1 3.1 4.0 5.2 6.1 7.1 8.0
  SAY #11512 /* ~To what end? Why do you need to ask me a question?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #11516 /* ~All I wish is a single answer. Tip the scales this once to me, and I shall tip them to you in return. Shall you answer me or shall you strike out on your own?~ */
  IF ~~ THEN REPLY #11517 /* ~I cannot allow the essence of Bhaal to manifest itself in a soul that holds no love of good... Forgive me, but it is time we faced each other.~ */ GOTO 4
  IF ~~ THEN REPLY #11518 /* ~Then here is my hypothetical question: You and your sibling are captured and locked in separate cells, unable to communicate. The mage responsible appears and speaks.~ */ GOTO 2
  IF ~~ THEN REPLY #11527 /* ~A knife in the back? So much for your talk of seeing this quest through unto the end.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.0
  SAY #11519 /* ~I will answer your question if it will lead to your making sense.~ */
  IF ~~ THEN REPLY #11520 /* ~I will answer none of your questions.~ */ GOTO 2
  IF ~~ THEN REPLY #11521 /* ~If both of you press your respective buttons, both of you will die. The mage says that you have one turn of the hourglass to decide your action. Then he leaves.~ */ GOTO 6
  IF ~~ THEN REPLY #11522 /* ~If your faith demands it. I thank you for the service you tried to render.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.2 7.0
  SAY #11523 /* ~Tell me, <GABBER>, do you press the button?~ */
  IF ~~ THEN REPLY #11524 /* ~I will press the button.~ */ GOTO 8
  IF ~~ THEN REPLY #11525 /* ~I will not press the button.~ */ GOTO 1
  IF ~~ THEN REPLY #11526 /* ~I don't know. ~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 1.0 4.1 7.2 8.2 12.2
  SAY #11528 /* ~Interesting. No action can be performed without consequences. Especially that which follows the noble path. Deal with this, noble one!~ */
  IF ~~ THEN REPLY #11529 /* ~Then ready your blade, paladin, and prepare to fight the very child of a god.~ */ GOTO 8
  IF ~~ THEN REPLY #11530 /* ~A single act does not evil's minion make. I am the same <CHARNAME> I was a day ago.~ */ GOTO 2
  IF ~~ THEN REPLY #11531 /* ~It has come at a price, but one I would pay again... To the death then, m'<PRO_LADYLORD>, and perhaps we'll meet again on some distant future plane.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #11533 /* ~My blade has been ready all my life... Forgive me, but if there be godly blood in you, then I must spill it. It is my destiny and always was.~ */
  IF ~~ THEN REPLY #11534 /* ~Old friends we have become, m'<PRO_LADYLORD>, I shall not argue, but balance has tipped, and if it takes either my death or yours to set it aright, then so be it.~ */ GOTO 5
  IF ~~ THEN REPLY #11535 /* ~Bit by bit and little by little, thus does innate goodness conquer the blood of an evil god. ~ [KELDOR81] */ GOTO 2
  IF ~~ THEN REPLY #11536 /* ~Truly? I had not thought you to be a coward until this day. Mingle with your brethren, coward. I shall test your mettle!~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 5.0 6.0
  SAY #11537 /* ~Yes, but it is a private struggle, Keldorn. Please, let us not spend every hour in contemplation of it.~ */
  IF ~~ THEN REPLY #11538 /* ~What does the church have to say about us godlings, Keldorn? Is there any hope for us?~ */ GOTO 2
  IF ~~ THEN REPLY #11548 /* ~That answer will not suffice, <GABBER>. Choose again.~ */ GOTO 9
  IF ~~ THEN REPLY #11549 /* ~I will press the button.~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #11550 /* ~I will not press the button.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #11551 /* ~I refuse to answer the question.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #11552 /* ~There's no sense in flattery, Keldorn. Goodness is learned and earned and struggled for, not innate, and you know that as well as I.~ */
  IF ~~ THEN REPLY #11553 /* ~As you wish, though there are times when I cannot help but celebrate on your behalf.~ */ GOTO 12
  IF ~~ THEN REPLY #11554 /* ~Will there be a new god of murder? Will you and your siblings enter into some new pantheon? Are you destined for the Abyss? I wish I knew, <CHARNAME>.~ */ GOTO 1
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #11556 /* ~Aaa... who be thee? Servants of the master?~ [RIELEV02] */
  IF ~PartyHasItem("MISC47")
~ THEN REPLY #11557 /* ~By the gods, what happened to you, man?~ */ GOTO 14
  IF ~!PartyHasItem("MISC47")

~ THEN REPLY #11559 /* ~Who is the master that you speak of?~ */ GOTO 13
  IF ~~ THEN REPLY #11560 /* ~I am servant to no one. Who are you?~ */ GOTO 6
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #11561 /* ~The Abyss?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #11565 /* ~Silence yourself! I've no time to speak with... "pickled" men today.~ */
  IF ~~ THEN DO ~TakePartyItem("MISC47")
EscapeArea()
~ EXIT
END
