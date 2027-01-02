# Official translations in the prompt: Mazzy Romance, 2027-01-01

17 dialogues (146 strings) with lines copied from BG2EE were translated again with `gpt-6.3-astra`, `high`, `both`,
now with the official Russian on those lines (`official_lines.py`). 17 accepted replies, none rejected.
[comparison.txt](comparison.txt) lists the 25 lines with an official source: EN = English, OFF = official Russian,
AST = the first Astra translation where a person had replaced it, OLD = the translation before the rerun, NEW = the rerun.
`|F|` separates the text for a female protagonist, `=` means the same text.

- Of the 12 lines that a person had replaced with the official text by hand, 11 came out with the same wording.
  The exception is @715: "A friend" stayed neutral, because the official texts offer both genders and the dialogue does not say who it is.
- The model corrected gender and number itself: @705 «милостива», @717 «любимую» for both protagonists, @718 «найду её» instead of «их».
- In the 8 similar lines it kept the official sentence and changed the name or the missing part.
- It rejected an official text that does not fit the scene: @311 "Get on with it" is «Переживу» in BG2EE.
- It copied the character «…» in @703 and @968; `official_lines.py` now sends "...".
- 100 of the other 121 strings were reworded too. Do not replace a whole reviewed dialogue for the sake of a few official lines.
