import re
import csv
import argparse
import os
import sys
from collections import Counter, defaultdict
from wordfreq import zipf_frequency
from name_candidates import candidates, combines_known_names, load_translations, normalize, similar_names
from tra_format import parse_tra, read_text
from translation_common import DEFAULT_MECHANICS_DICTIONARY, atomic_write

ZIPF_THRESH = 2.5  # threshold for common English words
PHRASE_ZIPF_THRESH = 5.0  # common words throughout a phrase
INITIAL_WORD_ZIPF_THRESH = 6.0  # ordinary sentence-opening words
TOKEN_OK_RE = re.compile(r"^[A-Z][A-Za-z''-]*$")
CAPITALIZED_WORD = r"[A-Z][A-Za-z]*(?:[-'’][A-Za-z]+)*"
PHRASE_JOIN = r"[ \t]+(?:(?:of|the|in|on|for|from|to|at|by|with|and|or|de|van|von|&)[ \t]+)*"
CAPITALIZED_PHRASE = re.compile(rf"(?<![\w<>]){CAPITALIZED_WORD}(?:{PHRASE_JOIN}{CAPITALIZED_WORD})+(?![\w<>])")
FIRST_PERSON = re.compile(r"(?<![\w'’])I(?:['’](?:m|ve|ll|d))?(?![\w'’])", re.I)
NAME_CONNECTORS = {'the', 'of', 'de', 'van', 'von'}


def phrase_capitalization_context(text, match):
    """Return evidence for a title or capitalization inside a sentence."""
    line_start = text.rfind('\n', 0, match.start()) + 1
    line_end = text.find('\n', match.end())
    if line_end == -1:
        line_end = len(text)
    before = text[line_start:match.start()].rstrip(" \t\r\"'“‘([{")
    after = text[match.end():line_end].strip(" \t\r\"'”’)]}:")
    quote_pairs = {'"': '"', '“': '”', "'": "'", '‘': '’'}
    quoted = (match.start() > 0 and match.end() < len(text)
              and quote_pairs.get(text[match.start() - 1]) == text[match.end()])
    standalone = (not before and not after) or quoted
    sentence_initial = not before or before[-1] in '.!?'
    return standalone, not match[0].isupper() and (standalone or not sentence_initial)


def iter_capitalized_phrases(text):
    """Treat first-person pronouns as boundaries between capitalized names."""
    for match in CAPITALIZED_PHRASE.finditer(text):
        standalone, _ = phrase_capitalization_context(text, match)
        pronouns = []
        for pronoun in FIRST_PERSON.finditer(text, match.start(), match.end()):
            # A standalone title may end in the Roman numeral I.
            if standalone and pronoun[0] == 'I' and pronoun.end() == match.end():
                continue
            pronouns.append(pronoun)
        if not pronouns:
            yield match, True
            continue
        if match[0].isupper():
            continue
        start = match.start()
        for pronoun in pronouns:
            for fragment in CAPITALIZED_PHRASE.finditer(text, start, pronoun.start()):
                yield fragment, False
            start = pronoun.end()
        for fragment in CAPITALIZED_PHRASE.finditer(text, start, match.end()):
            yield fragment, False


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
                        embedded['name_context'] |= entry['name_context']


def phrase_contains_name(phrase, names, *, at_start=False):
    """Find complete dictionary or independently used names inside a phrase."""
    words = [word.replace("’", "'").upper().removesuffix("'S") for word in phrase.split()]
    # A bare run of already-known names (including plural spellings) does
    # not establish a new expression from one occurrence alone.
    if all(word in names or any(singular.upper() in names
                                for singular in get_singular_forms(word.lower()))
           for word in words):
        return False
    return any(" ".join(words[start:end]) in names
               for start in ([0] if at_start else range(len(words)))
               for end in range(start + 1, len(words) + 1))


def known_subphrases(phrase, names):
    """Yield non-overlapping known multiword names, preferring longer matches."""
    words = phrase.split()
    start = 0
    while start < len(words) - 1:
        for end in range(len(words), start + 1, -1):
            candidate = " ".join(words[start:end])
            if candidate.upper() in names:
                yield candidate
                start = end
                break
        else:
            start += 1


def write_report(path, names, details):
    """Explain every new candidate to the reviewer; the dictionary format stays unchanged."""
    def write(handle):
        writer = csv.writer(handle, lineterminator='\n')
        writer.writerow(['English', 'Reasons', 'Note', 'Source references', 'Example'])
        for name in sorted(names, key=str.casefold):
            writer.writerow([name, *details[normalize(name)]])
    atomic_write(path, write)


def example_text(texts, word, width=80):
    """Return the text around the first use of a candidate."""
    for text in texts:
        text = " ".join(text.split())
        match = re.search(re.escape(word).replace("'", "['’]"), text, re.I)
        if match:
            start, end = max(0, match.start() - width), match.end() + width
            return ('…' if start else '') + text[start:end] + ('…' if end < len(text) else '')
    return " ".join(texts[0].split())[:2 * width]


def collect_fantasy_names_from_tra_files(tra_path, dictionary_csv=None, comment="",
                                         translation_folders=None, report=None):
    mechanics_terms = {term.strip().upper() for term in load_dictionary(DEFAULT_MECHANICS_DICTIONARY)}
    known_names = set()
    if dictionary_csv and os.path.isfile(dictionary_csv):
        known_names = {term.strip().upper() for term in load_dictionary(dictionary_csv)}
    known_phrases = {term for term in known_names if ' ' in term}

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
    single_occurrences = Counter()
    phrase_components = defaultdict(Counter)
    embedded_known_components = defaultdict(Counter)
    component_cache = {}
    known_component_cache = {}
    for tra_file, entries in sources:
        print(f"Processing: {os.path.basename(tra_file)}")
        abs_path = os.path.abspath(tra_file)
        for tra_number, entry in entries.items():
            location = f"{abs_path}@{tra_number}"
            for variant in entry.variants:
                words = collect_fantasy_names_from_text(variant.text)
                all_word_locations.extend((word, location, False, True, False) for word in words)
                available = Counter(word.upper() for word in words)
                single_occurrences.update(available)
                text = variant.text.replace('\r\n', '\n').replace('\r', '\n')
                for match, direct in iter_capitalized_phrases(text):
                    phrase = " ".join(match[0].split())
                    key = phrase.upper()
                    standalone, name_context = phrase_capitalization_context(text, match)
                    if key not in mechanics_terms:
                        all_word_locations.append((phrase, location, name_context and direct,
                                                   direct, standalone and direct))
                        if phrase not in component_cache:
                            component_cache[phrase] = Counter(
                                word.upper() for word in collect_fantasy_names_from_text(phrase))
                        # Count actual occurrences rather than just TRA IDs:
                        # a name may also occur independently in the same line.
                        covered = component_cache[phrase] & available
                        phrase_components[key].update(covered)
                        if phrase not in known_component_cache:
                            known_component_cache[phrase] = Counter(
                                word.upper() for subphrase in known_subphrases(phrase, known_phrases)
                                for word in collect_fantasy_names_from_text(subphrase))
                        embedded_known_components[key].update(known_component_cache[phrase] & covered)
                        available.subtract(covered)

    # Group locations by word and handle case normalization
    word_locations_map = {}
    for word, location, name_context, direct, standalone in all_word_locations:
        # Normalize case (prefer proper case over all caps)
        key = word.upper()
        if key not in word_locations_map:
            word_locations_map[key] = {'word': word, 'locations': {location: None},
                                       'name_context': name_context, 'direct': direct,
                                       'standalone': standalone}
        else:
            # Update word if this version is better (not all caps)
            existing_word = word_locations_map[key]['word']
            if existing_word.isupper() and not word.isupper():
                word_locations_map[key]['word'] = word

            word_locations_map[key]['locations'][location] = None
            word_locations_map[key]['name_context'] |= name_context
            word_locations_map[key]['direct'] |= direct
            word_locations_map[key]['standalone'] |= standalone

    add_embedded_phrase_locations(word_locations_map)

    independent_occurrences = single_occurrences.copy()
    for components in phrase_components.values():
        independent_occurrences.subtract(components)
    anchors = known_names | {name for name, count in independent_occurrences.items() if count > 0}

    # Ordinary phrases still need two distinct TRA entries. A one-off full
    # name can qualify through an existing or independently observed name.
    selected_phrases = set()
    covered_singles = Counter()
    for components in embedded_known_components.values():
        covered_singles.update(components)
    for key, entry in word_locations_map.items():
        word = entry['word']
        if ' ' not in word:
            continue
        conjunction = bool({'and', 'or'}.intersection(word.casefold().split()))
        anchored_in_prose = all(
            part[0].isupper() or part in NAME_CONNECTORS for part in word.split()
        ) and (
            phrase_contains_name(word, anchors, at_start=True)
            or (
                zipf_frequency(word.split()[0], "en") < PHRASE_ZIPF_THRESH
                and phrase_contains_name(word, anchors)
            )
        )
        if key not in known_names:
            # Like the embedded-phrase pass, pronoun boundaries supply
            # extra locations for a phrase seen independently.
            if not entry['direct']:
                continue
            if len(entry['locations']) < 2 and not (
                entry['name_context']
                and (anchored_in_prose or (
                    entry['standalone'] and phrase_contains_name(word, anchors)))
                and (not conjunction or entry['standalone'])
            ):
                continue
            # Common phrases and common sentence-opening words need evidence
            # beyond capitalization at the beginning of a sentence.
            if not entry['name_context']:
                first_word = word.split()[0]
                # A capitalized word following the definite article can be a
                # title even when all occurrences start a sentence.
                article_title = first_word.casefold() == 'the' and not word.isupper()
                if not article_title and (
                    zipf_frequency(word, "en") >= PHRASE_ZIPF_THRESH
                    or (
                        zipf_frequency(first_word, "en") >= INITIAL_WORD_ZIPF_THRESH
                        and sum(part[0].isupper() for part in word.split()) == 2
                    )
                ):
                    continue
        selected_phrases.add(key)
        # Use clear title/name evidence to suppress components. In prose a
        # conjunction may simply join two distinct people or places.
        if key in known_names or entry['standalone'] or (
            entry['name_context'] and anchored_in_prose and not conjunction
        ):
            covered_singles.update(phrase_components[key] - embedded_known_components[key])

    final_word_locations = []
    for key, entry in word_locations_map.items():
        word = entry['word']
        locations = entry['locations']
        if ' ' in word:
            if key not in selected_phrases:
                continue
            locations = sorted(locations)
        elif key not in known_names and covered_singles[key] >= single_occurrences[key]:
            continue
        final_word_locations.append((word, "; ".join(locations)))

    # The rules above are precise; the broad ones below favour recall.
    texts = {(tra_file, number): [variant.text for variant in entry.variants if variant.text.strip()]
             for tra_file, entries in sources for number, entry in entries.items()}
    if translation_folders is None and not os.path.isdir(tra_path):
        translation_folders = []  # siblings of a single file need not be language folders
    used_folders, translations = load_translations(tra_files, translation_folders)
    for folder in used_folders:
        print(f"Comparing with translation: {folder}")
    reference = {key: f"{os.path.abspath(key[0])}@{key[1]}" for key in texts}
    reasons = {normalize(word): (['repeated or known name in a phrase'] if ' ' in word else ['rare name'])
               for word, _ in final_word_locations}
    for key, item in candidates(texts, translations).items():
        listed = next((name for name in (key, 'THE ' + key) if name in reasons), None)
        if listed:
            reasons[listed].extend(item['reasons'])
            continue
        if key in known_names or key in mechanics_terms or any(
                singular.upper() in known_names for singular in get_singular_forms(item['word'])):
            continue
        if combines_known_names(item['word'], known_names):
            continue
        reasons[key] = list(item['reasons'])
        final_word_locations.append(
            (item['word'], "; ".join(reference[location] for location in item['locations'])))

    names = [word for word, _ in final_word_locations]
    if dictionary_csv:
        names = save_to_dictionary(dictionary_csv, final_word_locations, comment)
    if report:
        by_reference = {value: texts[key] for key, value in reference.items()}
        spellings = known_names | {key for key, item in reasons.items()
                                   if {'rare name', 'capitalized word'} & set(item)}
        uses = {normalize(word): len(locations.split('; ')) for word, locations in final_word_locations}
        details = {}
        for word, locations in final_word_locations:
            key = normalize(word)
            note = ''
            if word[0].isupper() and zipf_frequency(word, 'en') < ZIPF_THRESH:
                similar = [name for name in similar_names(word, spellings)
                           if name in known_names or uses[name] > uses[key]]
                if similar:
                    note = 'Possible misspelling of ' + ', '.join(similar[:4])
            details[key] = ("; ".join(reasons[key]), note, "; ".join(
                os.path.basename(location) for location in locations.split('; ')),
                example_text(by_reference[locations.split('; ')[0]], word))
        write_report(report, names, details)
    return names

# ---------------- CLI ----------------
if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Collect glossary candidates (names, titles, rare and foreign words) from complete TRA strings"
    )
    parser.add_argument("tra_path", help="Path to .tra file or folder containing .tra files")
    parser.add_argument("-d", "--dictionary", help="Optional CSV dictionary file (first column = names)")
    parser.add_argument("-t", "--translation", action="append",
                        help="Folder with another Latin-script translation to compare (repeatable); "
                             "default: detect sibling language folders")
    parser.add_argument("-r", "--report", help="Optional CSV explaining each new candidate for review")
    parser.add_argument("-c", "--comment", default="", help="Optional comment to add to the 4th column of CSV")

    args = parser.parse_args()

    try:
        new_names = collect_fantasy_names_from_tra_files(
            args.tra_path,
            dictionary_csv=args.dictionary,
            comment=args.comment,
            translation_folders=args.translation,
            report=args.report
        )

        print("\nNew names found:")
        print("\n".join(new_names))
    except ValueError as e:
        print(f"Error: {e}")
        exit(1)
