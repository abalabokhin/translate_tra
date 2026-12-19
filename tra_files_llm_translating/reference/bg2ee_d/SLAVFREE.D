// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLAVFREE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLAVFREE~

IF ~Global("FREESLAV","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #10424 /* ~Moody bastard. As you wish.~ */
  IF ~~ THEN DO ~ReputationInc(2)
AddexperienceParty(2000)
EscapeArea()
~ JOURNAL #20632 /* ~Chapter 4

I have completed the tasks that Aran Linvail set out for me, including destroying the rival guild that Bodhi had set up and forcing the vampire herself to flight, and now the Shadowmaster has enlightened me about several things.

The Shadow Thieves were the ones who attacked Irenicus in the dungeon that I awoke in. They had heard about my kidnapping, but not thought much of it... but then Bodhi's guild appeared, and many of the Shadow Thieves began to disappear. They managed to track down Irenicus's dungeon and link it to Bodhi... and I was witness to their subsequent disastrous assault.

Aran feels partly responsible for Imoen's kidnapping and told me that she and Irenicus were taken to the same place: an island asylum for mages called Spellhold. The gold I supplied was used to book passage to the isle, and it is there that I will find the answers I seek. Aran warns me, though, that the asylum is a veritable fortress meant to contain insane wizards and other "deviants"... and even gaining entry will be a feat unto itself. Regardless, passage with a privateer named Saemon Havarian has been booked, and I am on my way...~ */ EXIT
END

IF ~Global("FREESLAV","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #10425 /* ~Yes... yes, I suppose your experience has not been typical for a surface-dweller or their parents and siblings, but you have had something similar, it seems.~ */
  IF ~~ THEN DO ~ReputationInc(-2)
AddexperienceParty(800)
EscapeArea()
~ JOURNAL #20633 /* ~Chapter 4

Now that I have completed the tasks that Bodhi set out for me, which included the disruption of the Shadow Thieves and the assassination of the Shadowmaster, Aran Linvail himself, she has made several things quite a bit clearer.

Irenicus, the mage who kidnapped me, is Bodhi's brother. She says she did not support his abduction of me, which was apparently done because I am a child of Bhaal. What Imoen and I perceived as torture was actually the mage trying to discover and activate "my true potential"... whether I wished it or not.

Bodhi wants to find her brother and gain access to the knowledge that he possesses, and for my aid, she will turn over whatever information he has about me. She will accompany me beyond this point, as Irenicus and Imoen are held at the same place: a fortress asylum called Spellhold on a remote island far from Amn. The gold I gave her has been used to book passage with a privateer named Saemon Havarian. Once I am at the island, I will need to find a way into the asylum... although I do not know how Bodhi will participate herself. Soon, I will have the answers I seek...~ */ EXIT
END
