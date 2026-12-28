# Balduran's Seatower: points for the final review

Wording to make consistent by hand after the whole mod is translated. Words that need one translation in the whole
mod go to `work/BS_Baldurans_Seatower/main/mod_dict.csv` instead.

- **"Level" of the Old Temple ruins:** settled as «ярус» on 2026-12-28 and corrected in windows 1-5; from window 6 the
  mod dictionary asks for it. Checked in the items and the journal files of window 6; still to check in the
  other journal files and the map labels. Floors of the tower, the inn and the
  palace are «этаж».
- **Quest names:** settled on 2026-12-28 in `mod_dict.csv` ([list](../../../work/BS_Baldurans_Seatower/main/quest_names.csv)); the
  titles and entries of windows 1-6 are corrected. After the last window, run `collect_quest_names.py` with
  `--translations` and without `--mod-dictionary`: `Other_Russian` must be empty.
- **Settled on 2026-12-28, check in the files of window 7 and later:** the relic is «зуб Йаховаса», with «Зуб» only in quest
  names; "the Old Hermit" (Theome, a woman) is «Старая Отшельница», always with capitals and feminine.
