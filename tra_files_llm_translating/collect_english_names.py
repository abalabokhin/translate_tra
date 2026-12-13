import re
import csv
import argparse
import os
import sys
from collections import defaultdict
from wordfreq import zipf_frequency
from tra_format import parse_tra, read_text
from translation_common import DEFAULT_MECHANICS_DICTIONARY, atomic_write

ZIPF_THRESH = 2.5  # threshold for common English words
TOKEN_OK_RE = re.compile(r"^[A-Z][A-Za-z''-]*$")
CAPITALIZED_WORD = r"[A-Z][A-Za-z]*(?:[-'’][A-Za-z]+)*"
PHRASE_JOIN = r"[ \t]+(?:(?:of|the|in|on|for|from|to|at|by|with|and|or|de|van|von|&)[ \t]+)*"
CAPITALIZED_PHRASE = re.compile(rf"(?<![\w<>]){CAPITALIZED_WORD}(?:{PHRASE_JOIN}{CAPITALIZED_WORD})+(?![\w<>])")
SENTENCE_FRAGMENTS = {'AND I', 'BUT I', 'OR I', 'SO I', 'YET I'}


def is_common_word(word):
    # For words with hyphens, check each part separately
    # For words with apostrophes, treat as single word (names like O'Connor, D'Angelo)
    if '-' in word and "'" not in word:
        # Split on hyphens only, filter empty parts
        parts = re.split(r"[-]", word)
        parts = [part for part in parts if part and len(part) > 1]  # Skip single letters

        # If any part is a common word, consider the whole thing common
        for part in parts:
            if zipf_frequency(part.lower(), "en") >= ZIPF_THRESH:
                return True
        return False
    else:
        return zipf_frequency(word.lower(), "en") >= ZIPF_THRESH

def is_valid_fantasy_name(word):
    """Check if a word is a valid fantasy name (not onomatopoeia, repetitive patterns, etc.)"""
    # Skip words that are all caps common English words
    if word.isupper() and is_common_word(word):
        return False

    word_upper = word.upper()
    # Skip words with excessive repetition of letter pairs or 3+ consecutive letters
    if re.match(r'^(.)\1{3,}', word_upper) or re.match(r'^(.{2})\1{2,}', word_upper):
        return False

    # Skip words with 3 or more consecutive identical letters anywhere in the word
    if re.search(r'(.)\1{2,}', word_upper):
        return False

    return True

def collect_fantasy_names_from_text(text, min_words=1, location_info=None):
    """Extract consecutive capitalized words and filter common words."""
    sentences = re.split(r'(?<=[.!?])\s+', text)
    expressions = []

    for sent in sentences:
        tokens = sent.split()
        if not tokens:
            continue

        current = []
        for tok in tokens:
            # Strip punctuation but NOT apostrophes (we need them for possessive detection)
            clean = tok.strip("()\"\"\".,;:!?")
            # Normalize fancy quotes/apostrophes to regular ones first
            clean = clean.replace("'", "'").replace("'", "'").replace("–", "-").replace("—", "-")

            # Remove possessive forms (after normalization, all apostrophes are regular ')
            # Check for both lowercase 's and uppercase 'S
            if clean.endswith("'s") or clean.endswith("'S"):
                clean = clean[:-2]
            elif clean.endswith("'"):
                clean = clean[:-1]

            if TOKEN_OK_RE.match(clean) and clean:
                current.append(clean)
            else:
                if current:
                    expressions.append(" ".join(current))
                    current = []
        if current:
            expressions.append(" ".join(current))

    def normalize_capitalization(word):
        """Convert all-caps words to proper case (first letter capitalized)"""
        if word.isupper() and len(word) > 1:
            return word.capitalize()
        return word

    def process_word(word):
        """Process a word - if it has hyphens, extract valid parts; keep apostrophe names whole"""
        if '-' in word and "'" not in word:
            # Split compound words with hyphens only and check each part
            parts = re.split(r"[-]", word)
            parts = [part for part in parts if part and len(part) > 1]  # Skip single letters

            valid_parts = []
            for part in parts:
                # Skip parts that don't start with capital letter (after normalization)
                normalized_part = normalize_capitalization(part)
                if not normalized_part[0].isupper():
                    continue

                # Keep parts that are uncommon and valid fantasy names
                if not is_common_word(part) and is_valid_fantasy_name(part):
                    valid_parts.append(normalized_part)

            return valid_parts
        else:
            # Single word or word with apostrophe - check if it's valid as whole
            if not is_common_word(word) and is_valid_fantasy_name(word):
                normalized_word = normalize_capitalization(word)
                # Skip words that don't start with capital letter (after normalization)
                if not normalized_word[0].isupper():
                    return []
                return [normalized_word]
            else:
                return []

    def keep_and_expand(expr):
        words = expr.split()
        if len(words) < min_words:
            return []

        all_valid_words = []
        for word in words:
            valid_parts = process_word(word)
            all_valid_words.extend(valid_parts)

        return all_valid_words

    # Process all expressions and collect valid words/parts
    final_words = []
    for expr in expressions:
        valid_words = keep_and_expand(expr)
        final_words.extend(valid_words)

    # If location_info provided, return tuples of (word, location), otherwise just words
    if location_info:
        return [(word, location_info) for word in final_words]
    else:
        return final_words

def load_dictionary(csv_file):
    existing = set()
    csv.field_size_limit(sys.maxsize)
    with open(csv_file, newline="", encoding="utf-8-sig") as f:
        reader = csv.reader(f)
        for row in reader:
            if row:
                existing.add(row[0])
    return existing

def load_blacklist(file_path):
    bl = set()
    with open(file_path, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if line:
                bl.add(line.upper())
    return bl

def get_singular_forms(word):
    """Try to get possible singular forms of a word if it appears to be plural.
    Returns a list of possible singular forms to check."""
    if len(word) <= 2:
        return []

    singular_candidates = []

    # Pattern: cities → city, berries → berry
    if word.endswith('ies') and len(word) > 3:
        singular_candidates.append(word[:-3] + 'y')

    # Pattern: boxes → box, heroes → hero
    # But be careful with names ending in 'es' like Jones, Charles
    if word.endswith('es') and len(word) > 3 and not word.endswith('ies'):
        singular_candidates.append(word[:-2])

    # Pattern: cats → cat, dragons → dragon
    # But not: glass → glas, pass → pas
    if word.endswith('s') and not word.endswith('ss') and len(word) > 2:
        singular_candidates.append(word[:-1])

    return singular_candidates

def save_to_dictionary(dictionary_csv, new_word_locations, comment=""):
    """Add only unknown terms; existing rows and metadata are never merged/edited.

    Candidate locations have already been grouped by the collector. Keep the
    existing singular-form suppression and return only names actually added.
    """
    if not dictionary_csv or not new_word_locations:
        return []

    try:
        with open(dictionary_csv, newline="", encoding="utf-8-sig") as f:
            existing_rows = list(csv.reader(f))
    except FileNotFoundError:
        existing_rows = []
    known = {row[0].strip().upper() for row in existing_rows if row and row[0].strip()}
    additions = []
    for word, location in new_word_locations:
        word = word.strip()
        if not word or word.upper() in known:
            continue
        if any(singular.upper() in known for singular in get_singular_forms(word)):
            continue
        additions.append([word, "", location, comment])
        known.add(word.upper())

    if not additions:
        return []  # In particular, repeat runs do not rewrite the dictionary.
    rows = sorted(existing_rows + additions, key=lambda row: row[0] if row else "")
    atomic_write(dictionary_csv, lambda handle: csv.writer(handle, lineterminator='\n').writerows(rows))
    return [row[0] for row in additions]

def get_tra_files(path):
    """Get list of TRA files from a file or folder path."""
    if os.path.isfile(path):
        if path.lower().endswith('.tra'):
            return [path]
        else:
            raise ValueError(f"File {path} is not a .tra file")
    elif os.path.isdir(path):
        # Find all .tra files in the directory
        tra_files = [os.path.join(path, name) for name in os.listdir(path)
                     if name.casefold().endswith('.tra') and os.path.isfile(os.path.join(path, name))]
        if not tra_files:
            raise ValueError(f"No .tra files found in directory {path}")
        return sorted(tra_files)  # Sort for consistent processing order
    else:
        raise ValueError(f"Path {path} does not exist")

def add_embedded_phrase_locations(candidates):
    """Count a known phrase inside a longer run without proposing every fragment."""
    phrases = {key: entry for key, entry in candidates.items() if ' ' in key}
    lengths_by_first_word = defaultdict(set)
    for key in phrases:
        words = key.split()
        lengths_by_first_word[words[0]].add(len(words))

    for key, entry in phrases.items():
        words = key.split()
        for start, first_word in enumerate(words):
            for length in lengths_by_first_word.get(first_word, ()):
                if length < len(words) and start + length <= len(words):
                    embedded = phrases.get(" ".join(words[start:start + length]))
                    if embedded is not None:
                        embedded['locations'].update(entry['locations'])


def collect_fantasy_names_from_tra_files(tra_path, dictionary_csv=None, blacklist_file=None, comment=""):
    blacklist = load_blacklist(blacklist_file) if blacklist_file else set()
    mechanics_terms = {term.strip().upper() for term in load_dictionary(DEFAULT_MECHANICS_DICTIONARY)}
    excluded_phrases = blacklist | mechanics_terms | SENTENCE_FRAGMENTS

    # Get list of TRA files to process
    tra_files = get_tra_files(tra_path)
    print(f"Processing {len(tra_files)} TRA file(s)...")

    # Read complete literals, including both gender variants. Parse all files
    # before saving so malformed input cannot produce a partial dictionary update.
    sources = []
    for tra_file in tra_files:
        try:
            entries = parse_tra(read_text(tra_file), allow_references=True, duplicate_policy='last')
        except ValueError as exc:
            raise ValueError(f'{tra_file}: {exc}') from exc
        sources.append((tra_file, entries))

    all_word_locations = []
    for tra_file, entries in sources:
        print(f"Processing: {os.path.basename(tra_file)}")
        abs_path = os.path.abspath(tra_file)
        for tra_number, entry in entries.items():
            location = f"{abs_path}@{tra_number}"
            for variant in entry.variants:
                words = collect_fantasy_names_from_text(variant.text)
                all_word_locations.extend((word, location) for word in words if word.upper() not in blacklist)
                for match in CAPITALIZED_PHRASE.finditer(variant.text):
                    phrase = " ".join(match[0].split())
                    if phrase.upper() not in excluded_phrases:
                        all_word_locations.append((phrase, location))

    # Group locations by word and handle case normalization
    word_locations_map = {}
    for word, location in all_word_locations:
        # Normalize case (prefer proper case over all caps)
        key = word.upper()
        if key not in word_locations_map:
            word_locations_map[key] = {'word': word, 'locations': {location: None}}
        else:
            # Update word if this version is better (not all caps)
            existing_word = word_locations_map[key]['word']
            if existing_word.isupper() and not word.isupper():
                word_locations_map[key]['word'] = word

            word_locations_map[key]['locations'][location] = None

    add_embedded_phrase_locations(word_locations_map)

    # Each phrase needs two distinct TRA entries, even if one entry repeats it
    # in the same text or in both gender variants.
    final_word_locations = []
    for entry in word_locations_map.values():
        word = entry['word']
        locations = entry['locations']
        if ' ' in word:
            if len(locations) < 2:
                continue
            locations = sorted(locations)
        final_word_locations.append((word, "; ".join(locations)))

    # Save new words to dictionary file
    if dictionary_csv and final_word_locations:
        return save_to_dictionary(dictionary_csv, final_word_locations, comment)

    return [word for word, _ in final_word_locations]

# ---------------- CLI ----------------
if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Extract rare names and repeated capitalized phrases from complete TRA strings"
    )
    parser.add_argument("tra_path", help="Path to .tra file or folder containing .tra files")
    parser.add_argument("-d", "--dictionary", help="Optional CSV dictionary file (first column = names)")
    parser.add_argument("-b", "--blacklist", help="Optional blacklist file (one word/expression per line)")
    parser.add_argument("-c", "--comment", default="", help="Optional comment to add to the 4th column of CSV")

    args = parser.parse_args()

    try:
        new_names = collect_fantasy_names_from_tra_files(
            args.tra_path,
            dictionary_csv=args.dictionary,
            blacklist_file=args.blacklist,
            comment=args.comment
        )

        print("\nNew names found:")
        print("\n".join(new_names))
    except ValueError as e:
        print(f"Error: {e}")
        exit(1)
