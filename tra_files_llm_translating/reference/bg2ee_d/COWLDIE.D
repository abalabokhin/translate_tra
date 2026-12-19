// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : COWLDIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~COWLDIE~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #5692 /* ~Sword Dance~ */
  IF ~~ THEN REPLY #5693 /* ~Sir Sarles~ */ GOTO 1
  IF ~~ THEN REPLY #5694 /* ~~ */ GOTO 2
END

IF ~False()~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #5695 /* ~This ring is relatively unadorned, but the vile magic within radiates intense evil. Indeed, its creator, Kangaxx, was no less evil himself, even before millennia of undeath honed his power. It is said that a cadre of Netherese mages fought and imprisoned the demilich once, but being unable to truly destroy him, they became liches themselves to stand guard over his remains. The construction of the ring may have led to their enmity, as each of the gem's nine facets was supposedly empowered by sacrifice and death.

STATISTICS:

Equipped abilities:
– Armor Class: +2
– Saving Throws: +2
– Magic Resistance: +10%
– Regenerate 1 Hit Point every 3 seconds
– Immunity to disease and poison

Charge abilities:
– Invisibility once per day
  Duration: 12 hours
  Area of Effect: The wearer

– Improved Haste three times per day
  Duration: 10 seconds
  Area of Effect: The wearer

Weight: 0~ */
  IF ~~ THEN REPLY #5696 /* ~Heeding the spirit of the grove

I have decided that the leadership of the grove is not my place, despite what the spirit of the grove describes as my "destiny." I will seek my balance elsewhere, and the spirit does not oppose my decision.~ */ GOTO 3
  IF ~~ THEN REPLY #5697 /* ~Heeding the spirit of the grove

There is a troll mound within the boundaries of the grove, and the spirit informs me that a shamaness amongst them, Nilthiri, has begun to call great numbers of the creatures to the mound and threatens to disrupt the balance of nature. I am to go to the mound nearby and end the shamaness's life before too much damage is done.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #5698 /* ~Heeding the spirit of the grove

Nilthiri is dead, and the spirit of the grove has commended me. I am free to go my own way for a while, although the spirit bade me to return before long, perhaps no more than a couple of weeks, lest I am needed again. When I do return, I should rest within the grove and the spirit will approach me.~ */
  IF ~~ THEN REPLY #5699 /* ~Heeding the spirit of the grove

The spirit has asked me to perform another service for the good of the grove... I am to find the descendant of Marek, a boy named Loren, and protect him from Marek's old enemies which threaten his life. Loren can be found in Trademeet, perhaps somewhere outside of the city's walls amongst the many tents.~ */ GOTO 1
  IF ~~ THEN REPLY #5700 /* ~Heeding the spirit of the grove

Loren, the descendant of Marek and future leader of the grove once I have moved on, has been saved and the creature that possessed him destroyed. Loren has been brought to the grove for his training, and the spirit informs me that I will not be called on again... at least, not until I am ready to challenge for leadership of the grove as Archdruid.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #5701 /* ~Item Drained~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.1
  SAY #5702 /* ~Galvena's Medallion~ */
  IF ~~ THEN EXIT
END
