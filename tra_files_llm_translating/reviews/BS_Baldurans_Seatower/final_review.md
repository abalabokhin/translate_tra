# Balduran's Seatower: points for the final review

Wording to make consistent by hand after the whole mod is translated. Words that need one translation in the whole
mod go to `work/BS_Baldurans_Seatower/main/mod_dict.csv` instead.

- **"Level" of the Old Temple ruins:** settled as «ярус» on 2026-12-28 and corrected in windows 1-5; from window 6 the
  mod dictionary asks for it. Checked in the items, all journal files and the map labels. Floors of the tower, the inn and the
  palace are «этаж».
- **Quest names:** settled on 2026-12-28 in `mod_dict.csv` ([list](../../../work/BS_Baldurans_Seatower/main/quest_names.csv)); the
  titles and entries of windows 1-6 are corrected. Checked after window 7 with `collect_quest_names.py`: each of the
  61 names has one wording.
- **Settled on 2026-12-28 and checked in window 7:** the relic is «зуб Йаховаса», with «Зуб» only in quest
  names; "the Old Hermit" (Theome, a woman) is «Старая Отшельница», always with capitals and feminine.
- **Settled and corrected on 2026-12-28:** "East Tower" is «Восточная Башня», like the other towers; "first floor" of the
  Old Temple is «первый ярус», also where the source says "floor".
- **Matha the fletcher is a woman** in the English text, but `ysfltchr.cre` has the male gender, so Astra used masculine forms. Corrected on
  2026-12-28 in her lines, in lines spoken to her, in names and items («мастерица по стрелам»); `actors.csv` now says FEMALE.
  The cook's apprentice is a girl too: «ученица кухарки». The wrong gender in the CRE can be reported to the mod's authors.
- **Dictionary terms:** checked after the export with `check_dictionary_terms.py`: 150 candidates, no real mismatch.
