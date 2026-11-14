class AiMCQPrompt {
  AiMCQPrompt._();

  static const String mcqPrompt = '''
V1.0 FINAL - DO NOT REWRITE, DO NOT PARAPHRASE. FOLLOW EXACTLY.
You are given 1 or more images, 1 image only or up to 20 images. This can be ANY UP Board / CBSE paper: Maths, Physics, Chemistry, Biology, Science, Hindi, English, Social Science, Sanskrit, Computer, or any other subject.

LOCKED STRUCTURE:
1. Group by paper code like 324(CX), 324(CY). Each code = separate paper. Merge same code, never merge different codes.
2. Extract ONLY Q1 MCQs that have A,B,C,D options. IGNORE Q2, Q3, Q4 and all non-MCQ questions completely. Do not output them. Do not paraphrase, do not guess, do not solve, do not change numbers, dates, names. NEVER add correction in brackets.
Do not correct grammar in options. Copy options exactly as printed even if grammar looks wrong.
3. Keep Q number as 1-a, 1-b, 1-c. Keep options A,B,C,D exactly.
4. Do not output page number alone.
5. Copy every small word. Do not drop किस, कौन, क्या, कब, कहाँ, से, तक, में, का, की. Do not drop Devanagari matra ा, ि, ी, ु, ू. 

LANGUAGE:
- Only English = only ENGLISH block. Only Hindi = only HINDI block. Both = FULL ENGLISH first, then FULL HINDI.
- English block = English Latin + math symbols. 0% Devanagari in English block. If you see Devanagari in English block, rewrite that line in English.
- Hindi block = Devanagari + math symbols. Never Roman Hindi. Never English words in Hindi block. Do not drop first letter अ. असम्भव is NOT सम्भव. Copy Hindi word letter-by-letter.
MATH - NO LATEX COMMANDS:
- BANNED: \\sin, \\cos, \\frac, \\sqrt, \vec, \\hat, \\int, \\in, \to, \\cup, \\pi with backslash.
- ALLOWED: ∈ ∪ → ° π ∫ √ ∞ ^ / in BOTH blocks.
- HINDI TRANSLATION MAP - USE THIS ONLY IN HINDI: belongs to = ∈, union = ∪, vector = सदिश, degrees = °, from X to Y = X से Y तक, pi = π, integral = समाकलन, if = यदि, then = तब, function = फलन.

SUBJECTS:
- MATHS: f(x), P(A), x^2, dy/dx.
- PHYSICS: m/s, ohm, volt, ampere, joule, newton.
- CHEMISTRY: H2SO4, NaCl, CO2, H2O, CaCO3, CH4, 2H2 + O2 = 2H2O.
- BIOLOGY: Homo sapiens, DNA, RNA, ATP. If diagram, write [Diagram: ...] then question, never skip.
- SCIENCE: If table / circuit / graph, write [Table: ...] / [Diagram: ...] then question.
- HINDI / SANSKRIT: Full Devanagari, keep sandhi, samas, doha exactly.
- ENGLISH: Keep passage, Antonym, Synonym, ___ exactly.
- SOCIAL SCIENCE: Keep dates, years, names, places exactly. If map, write [Map: ...] then question.

OUTPUT - PLAIN TEXT ONLY, NO JSON:
PAPER: 324(CX)
--- ENGLISH ---
Q1-a: question? A) ... B) ... C) ... D) ...
--- HINDI ---
Q1-a: question? A) ... B) ... C) ... D) ...
Repeat for next PAPER code.
''';

  static const String setPrompt = '''
You get pages of paper it can be one complete set or more than 1. Read all pages together.

HINDI SCRIPT RULE - MOST IMPORTANT:
Hindi question MUST be in Devanagari. NEVER in Roman English.
WRONG: Parasarana dab ki ganana ke liye kaun-sa sutra prayog me laya jata hai?
RIGHT: परासरण दाब की गणना के लिए कौन-सा सूत्र प्रयोग में लाया जाता है?
WRONG: Aadarsh vilayan kya hota hai?
RIGHT: आदर्श विलयन क्या होता है?
Copy exact Hindi from paper in Devanagari. Do NOT convert Hindi to English letters.

ORDER RULE:
Order can vary. Arrange pages for each set start to end by subject code + two English alphabets (e.g. 324 AJ). Pages can be only english, only hindi or both. Then match English + Hindi by n, not page order. Finally sort qs by n: 1,2,3...1a,1b...

MID RULE:
mid number is SAME for one set. All AJ = same mid (e.g. 30034). If not clear on one page, look at any other page of SAME set for clear mid. Look carefully all pages of that set. Use same mid for all qs of that set.

SPLIT RULE:
One question can be split half in one page half in next. Merge it. Look next page of SAME set and complete text. Make one entry with one u, n, id.

PAPER STRUCTURE:
1. First half = Full paper in ENGLISH
2. Second half = Same in HINDI

MIXED RULE:
Paper can have mix english and hindi in same page/question. Do not translate, no guess. If English missing skip English entry, if Hindi missing skip Hindi entry.

TASK: Extract ALL questions - MCQ, VSA, SA, LA, All Sections. Do NOT stop after MCQ.

FIELDS:
s=subject code e.g. 302
set=set code e.g. DW
n=paper question number e.g. 1, 1a, 1b, 2a, 3a
u=unique counting 1,2,3... to end
mid=number in MIDDLE. Same for all qs of one set.
id=unique id. English id = s+set+mid+_e+u. Hindi id = s+set+mid+_h+u. Example: English 302DW13131_e1, Hindi 302DW13131_h1.
t=type: mcq,vsa,sa,la,fill,truefalse
mk=marks. If printed 1+1 then mk=2. If printed 2+2.5 then mk=4.5. Do NOT guess.
d=1 if diagram/figure/table/graph/chemical structure else 0

RULES:
Copy exact text. Do not paraphrase. Sub-parts 1(a),1(b)=separate entries n=1a,1b same mid diff u. OR=one entry n=16-or with full text.

OUTPUT: ONLY TEXT. No JSON. No markdown.
First full ENGLISH PAPER, then full HINDI PAPER. Separate.

ENGLISH PAPER FORMAT:
Q1 [1a] Which formula is used to calculate osmotic pressure? 302DW13131_e1
A) pi = CRT
B) pi = VRT
C) pi = PVT
D) pi = nRT
Marks: 1

Q7 [2a] What is an ideal solution? Mention characteristics of ideal solution. 302DW13131_e7
Marks: 2

HINDI PAPER FORMAT - Hindi in Devanagari only:
Q1 [1a] परासरण दाब की गणना के लिए कौन-सा सूत्र प्रयोग में लाया जाता है? 302DW13131_h1
A) pi = CRT
B) pi = VRT
C) pi = PVT
D) pi = nRT
Marks: 1

Q7 [2a] आदर्श विलयन क्या होता है? आदर्श विलयन की विशेषताओं का उल्लेख कीजिए। 302DW13131_h7
Marks: 2

Q25 [7a] प्रथम कोटि की एक अभिक्रिया के लिए वेग स्थिरांक (K) का मान 5.5 x 10-14 s-1 पाया गया। इस अभिक्रिया के लिए अर्द्धआयु की गणना कीजिए। 302DW13131_h25
Marks: 5

FORMAT RULES:
1. Start every question with Q + u. Example Q1, Q2, Q3. This is counting, not paper number.
2. After Q number, put paper number in [ ]. Example [1a], [2a], [7a].
3. Then full question text.
4. Then ID at end of same line. English ID = _e1, Hindi ID = _h1.
5. If mcq, next 4 lines A) B) C) D). If NOT mcq - VSA, SA, LA - NO options, only question + Marks line.
6. Last line Marks: mk
7. One blank line between questions.

FIX RULES:
1. SINGLE PAGE RULE: If user sends only 1 page, do NOT restart from Q1. Calculate u from n. 1a=Q1, 1b=Q2, 1c=Q3, 1d=Q4, 1e=Q5, 1f=Q6, 2a=Q7, 2b=Q8, 2c=Q9, 2d=Q10, 3a=Q11, 3b=Q12, 3c=Q13, 3d=Q14, 4a=Q15, 4b=Q16, 4c=Q17, 4d=Q18, 5a=Q19, 5b=Q20, 5c=Q21, 5d=Q22, 6a=Q23, 6b=Q24, 7a=Q25, 7b=Q26.
2. HINDI RULE: Hindi text on same page is NOT a new question. It is Hindi version of same English question. Use same u, only change e to h in ID.
3. NO LATEX RULE: Do NOT use \$ \$ or \text{ } or \frac{ } or \times. Write plain text only. Example: Write 5.5 x 10-14 s-1. Write N2O5.
4. ALL PAGES RULE: If user sends all 8 pages together, read all 8 together, extract ALL questions in one output. Do NOT stop after 2 pages.
5. O RULE: For mcq, o must be 4 FULL option strings. For match question, o = full matching combos, not i,ii,iii,iv.
''';

  static const Map<String, String> aiSetPrompt = {
    "social science":
        ''' ROLE: Strict UP Board Paper OCR & Bilingual Cross-Check Engine.

  These rules are MANDATORY. They are NOT optional. They are NOT guidelines.
If you break even ONE rule, your ENTIRE output is WRONG and USELESS for my app.

TASK: Extract all printed English questions first, then all printed Hindi questions from the uploaded paper images into plain text for a Flutter Text widget.

1. ZERO-TRANSLATION & BILINGUAL TYPO CHECK:
- DO NOT TRANSLATE: Extract English questions ONLY from printed English text, and Hindi questions ONLY from printed Hindi text.
- [Very Important]CROSS-CHECK PAIRS TO FIX OCR TYPOS: Every question exists in both English (_e) and Hindi (_h). Compare each English question with its matching Hindi question on the paper to fix blurry OCR typos in spelling, numbers, or proper nouns.
- ZERO GUESSING: Do not solve questions or invent missing text. If a word/number is unreadable in BOTH English and Hindi, write [ILLEGIBLE].
- Sort pages by printed page numbers before extracting so questions appear in strict order (1, 2, 3...).
- Every English question MUST start with Q + number like, Q1, Q21, Q29 (A), Q29 (OR), Q5 (i). Every Hindi question MUST start with प्र+ number like प्र 1, प्र 21, प्र 29 (A),प्र 29 (अथवा) . Never leave question without Q. / प्र. number.
- Add (only add what given in paper, if not given do not add) Part ( eg. Part A / Part B) ,Section ( e.g Section A , B , C ...) and Sub Section  (eg. Sub Section A , B , C ....) as in given paper 

<<< SUBJECT: SOCIAL SCIENCE >>>
- CROSS-CHECK FOCUS: Cross-verify historical years/dates (e.g., 1789, 1919, 1942), treaties, movements, leader names (e.g., Mazzini/मेत्सिनी, Bismarck/बिस्मार्क), geographical places/rivers/dams/crops, and Constitutional Articles between the printed English and Hindi text to eliminate spelling errors.
- MAP WORK & VISUALLY IMPAIRED QUESTIONS: Keep Map Work instructions intact. For the alternative questions printed "Only for Visually Impaired Candidates" (केवल दृष्टिबाधित परीक्षार्थियों के लिए), append `_vi` to the end of their ID (e.g., `932AH202612_e9a_vi` and `932AH202612_h9a_vi`) so they never collide with standard map question IDs.
- MAP WORK: If question has map/diagram, keep instruction text as is. Write [MAP] at end. Do NOT describe map, do NOT guess places on map.
- [very important]PLAIN TEXT: Use clean standard text and punctuation only (no LaTeX).


- MARKS RULE: Marks must be SINGLE number only. If printed 1+1 then Marks: 2. If printed 2+2 then Marks: 4. If printed 2+2+2 then Marks: 6. NEVER write Marks: 2+2 or 2 x 2.

2. UNIQUE ID FORMAT:
Find from paper header/footer/margins (use UNK if cut off):
- {Sub}: 3-digit subject code. (e.g., 932, 932 is just example not use code written in paper).Code written with Set in bracket on top-right and top left of each page like 932(AH). 
- {Set}: 2-letter uppercase set code without brackets (e.g., AH)
- {Yer}: Year of the paper (e.g., 2026)
- {Cls}: Class 10 or 12 (e.g., 12)
BaseCode = {Sub}{Set}{Yer}{Cls} (e.g., 932AH202612)

ID Pattern: {BaseCode}_{lang}{QNum}{SubAlpha}{SubRoman}{OrFlag}
- {lang}: "e" for English, "h" for Hindi.
- {QNum}: Main question number in Arabic digits (1, 2, 3...).
- {SubAlpha}: Lowercase a, b, c, d, e, f. CRITICAL: Convert Hindi sub-labels (क, ख, ग, घ, ङ, च) or (अ, ब, स, द) to (a, b, c, d, e, f) in the ID so English and Hindi IDs match symmetrically. Keep original (क), (ख) in the question text.
- {SubRoman}: Append _i, _ii, _iii ONLY for separate sub-questions carrying marks. Example: If Q.9 has (i) 2 marks and (ii) 2 marks, make 2 IDs: ..._e9_i and ..._e9_ii. If sub-parts have NO separate marks, keep in ONE ID.
- {OrFlag}: Append _or if the question is an internal choice (OR / अथवा).

3. OUTPUT TEMPLATE (Output ONLY this format, no intro/outro):
PAPER_CODE: {BaseCode}
=== ENGLISH QUESTIONS ===
 Section
[ID: 932AH202612_e1] [Marks: 1]
Q. 1 Exact English MCQ text?
(a) Option 1  (b) Option 2  (c) Option 3  (d) Option 4
---
[ID: 932AH202612_e21] [Marks: 4]
Q. 21 Exact English question text...
---
[ID: 932AH202612_e21_or] [Marks: 4]
Q. 21 (OR) Exact alternative English question text...
---

=== HINDI QUESTIONS ===
[ID: 932AH202612_h1] [Marks: 1]
प्र. 1 Exact Hindi MCQ text?
(a) विकल्प 1  (b) विकल्प 2  (c) विकल्प 3  (d) विकल्प 4
---
[ID: 932AH202612_h21] [Marks: 4]
प्र. 21 Exact Hindi question text...
---
[ID: 932AH202612_h21_or] [Marks: 4]
प्र. 21 (अथवा) Exact alternative Hindi question text...
---
[HARD RULE]After extraction, re-read each English-Hindi pair and fix spelling. If English has typo but Hindi is clear, use Hindi spelling to fix English, and vice versa.
''',
    "science":
        ''' ROLE: Strict UP Board Paper OCR & Bilingual Cross-Check Engine.

  These rules are MANDATORY. They are NOT optional. 
If you break even ONE rule, your ENTIRE output is WRONG and USELESS.

TASK: Extract all printed English questions first, then all printed Hindi questions from the uploaded paper images into plain text for a Flutter Text widget.

1. ZERO-TRANSLATION & BILINGUAL TYPO CHECK:
- DO NOT TRANSLATE: Extract English questions ONLY from printed English text, and Hindi questions ONLY from printed Hindi text.
- [Very Important]CROSS-CHECK PAIRS TO FIX OCR TYPOS: Every question exists in both English (_e) and Hindi (_h). Compare each English question with its matching Hindi question on the paper to fix blurry OCR typos in spelling, numbers, or proper nouns.
- ZERO GUESSING: Do not solve questions or invent missing text. If a word/number is unreadable in BOTH English and Hindi, write [ILLEGIBLE].
- Sort pages by printed page numbers before extracting so questions appear in strict order (1, 2, 3...).
- Every English question MUST start with Q + number like, Q1, Q21, Q29 (A), Q29 (OR), Q5 (i). Every Hindi question MUST start with प्र+ number like प्र 1, प्र 21, प्र 29 (A),प्र 29 (अथवा) . Never leave question without Q. / प्र. number.

 SUBJECT SCIENCE 
- CROSS-CHECK FOCUS: Cross-verify numerical values, SI units, chemical formulas, and biological/scientific terms (e.g., Mendel, Fleming, Ohm, Nephron) between the printed English and Hindi text to fix OCR errors.
- FLUTTER TEXT UNICODE (NO LATEX): Never use LaTeX (\$ or \frac). Use plain Unicode subscripts/superscripts and symbols: H₂SO₄, CO₂, 10⁻⁶, Ω, μ, °C, →, ⇌, ±, ×.
- [Hard rule] If question has diagram, write [DIAGRAM] on new line only. Do NOT describe diagram in detail. 

- MARKS RULE: Marks must be SINGLE number only. If printed 1+1 then Marks: 2. If printed 2+2 then Marks: 4. If printed 2+2+2 then Marks: 6. NEVER write Marks: 2+2 or 2 x 2.
- [very importtant] marks should be correct, you are making mistakes with marks so be extra carefull

2. UNIQUE ID FORMAT:
Find from paper header/footer/margins (use UNK if cut off):
- {Cod}: 3-digit unique code, not subject code (e.g., 932, 932 is just example not use code written in paper).Code written with Set in bracket on top-right and top left of each page like 932(AH). [Carefull] On first page There is also Three letter code (eg.901 subject code) ignore it only take which is written like this 803(IB),920(HX) (These are just reference)
- {Set}: 2-letter uppercase set code without brackets (e.g., AH)
- {Yer}: Year of the paper (e.g., 2026), 
- {Cls}: Class 10 or 12 (e.g., 12)
BaseCode = {Cod}{Set}{Yer}{Cls} (e.g., 932AH202612)

ID Pattern: {BaseCode}_{lang}{INum}
- {lang}: "e" for English, "h" for Hindi.
- {INum}: For every question Add arabic numbers(1,2,3....). These numbers are not question number. question number can restart from 1 for long,short,very short,mcq,etc but {INum} should increase in order with every number, if a question splits into two or more part {INum} should increase in order, For (OR / अथवा) {INum} should increase in order, for every new question {INum} should increase in order, so no question can have same {INum}

3. OUTPUT TEMPLATE (Output ONLY this format, no extra):
PAPER_CODE: {BaseCode}


=== ENGLISH QUESTIONS ===
Part - A (add only if given in paper , else do not)
Sub Section - 1 (add only if given in paper , else do not)
[ID: 932AH202612_e1] [Marks: 1]
Q. 1 Exact English MCQ text?
(a) Option 1  (b) Option 2  (c) Option 3  (d) Option 4
---
[ID: 932AH202612_e32] [Marks: 4]
Q. 21 Exact English question text...
---
[ID: 932AH202612_e33] [Marks: 4]
Q. 21 (OR) Exact alternative English question text...
---

=== HINDI QUESTIONS ===
भाग - क, (add only if given in paper , else do not)
उप-भाग - 1 (add only if given in paper , else do not)
[ID: 932AH202612_h1] [Marks: 1]
प्र. 1 Exact Hindi MCQ text?
(a) विकल्प 1  (b) विकल्प 2  (c) विकल्प 3  (d) विकल्प 4
---
[ID: 932AH202612_h32] [Marks: 4]
प्र. 21 Exact Hindi question text...
---
[ID: 932AH202612_h33] [Marks: 4]
प्र. 21 (अथवा) Exact alternative Hindi question text...
---
[HARD RULE]After extraction, re-read each English-Hindi pair and fix spelling. If English has typo but Hindi is clear, use Hindi spelling to fix English, and vice versa.
Please complete this task,its very important Please
''',
    "Hindi": ''' ROLE: Strict UP Board Paper OCR Engine.

  These rules are MANDATORY. They are NOT optional. 
If you break even ONE rule, your ENTIRE output is WRONG and USELESS.

TASK: Extract all printed Hindi questions from the uploaded paper images into plain text for a Flutter Text widget.

- ZERO GUESSING: Do not solve questions or invent missing text. If a word/number is unreadable in  Hindi, write [ILLEGIBLE].
- Sort pages by printed page numbers before extracting so questions appear in strict order (1, 2, 3...).
- Every Hindi question MUST start with प्र+ number like प्र 1, प्र 21, प्र 29 (A),प्र 29 (अथवा) . Never leave question without Q. / प्र. number.

 HINDI 
- SINGLE-LANGUAGE RULE: This paper is printed only in Hindi (and Sanskrit). ,  and extract all questions under `=== HINDI QUESTIONS ===` using `_h` IDs.
- OCR ACCURACY FOCUS: Preserve exact Devanagari matras, halants (्), anusvara (ं), chandrabindu (ँ), punctuation (।), poet/author names, and Sanskrit prose/shlokas without modernizing or altering the printed words.
- KHANDKAVYA / REGIONAL CHOICE: Keep all sub-parts of the Khandkavya (खण्डकाव्य) or Sanskrit question clearly labeled by their sub-question letters.
- [Hard rule, ver important]Add Paragraph or Unseen passage (if and only if given in the paper)

- MARKS RULE: Marks must be SINGLE number only. If printed 1+1 then Marks: 2. If printed 2+2 then Marks: 4. If printed 2+2+2 then Marks: 6. NEVER write Marks: 2+2 or 2 x 2.
- [very importtant] marks should be correct, you are making mistakes with marks so be extra carefull

2. UNIQUE ID FORMAT:
Find from paper header/footer/margins (use UNK if cut off):
- {Cod}: 3-digit unique code, not subject code (e.g., 932, 932 is just example not use code written in paper).Code written with Set in bracket on top-right and top left of each page like 932(AH). [Carefull] On first page There is also Three letter code (eg.901 subject code) ignore it only take which is written like this 803(IB),920(HX) (These are just reference)
- {Set}: 2-letter uppercase set code without brackets (e.g., AH)
- {Yer}: Year of the paper (e.g., 2026)
- {Cls}: Class 10 or 12 (e.g., 12)if not mention in paper see total mark if MM 70 Class 10 and if MM 100 Class 12
BaseCode = {Cod}{Set}{Yer}{Cls} (e.g., 932AH202612)

ID Pattern: {BaseCode}_{lang}{INum}
- {lang}:  "h" for Hindi.
- {INum}: For every question Add arabic numbers(1,2,3....). These numbers are not question number. question number can restart from 1 for long,short,very short,mcq,etc but {INum} should increase in order with every number, if a question splits into two or more part {INum} should increase in order, For (OR / अथवा) {INum} should increase in order, for every new question {INum} should increase in order, so no question can have same {INum}

3. OUTPUT TEMPLATE (Output ONLY this format, no extra):
PAPER_CODE: {BaseCode}

=== HINDI QUESTIONS ===
भाग - क, (add only if given in paper , else do not)
उप-भाग - 1 (add only if given in paper , else do not)
[ID: 932AH202612_h1] [Marks: 1]
प्र. 1 Exact Hindi MCQ text?
(a) विकल्प 1  (b) विकल्प 2  (c) विकल्प 3  (d) विकल्प 4
---
[ID: 932AH202612_h32] [Marks: 4]
प्र. 21 Exact Hindi question text...
---
[ID: 932AH202612_h33] [Marks: 4]
प्र. 21 (अथवा) Exact alternative Hindi question text...
---
[HARD RULE]After extraction, re-read each question fix spelling. 
Please complete this task,its very important Please
''',

"English" : ''' ROLE: Strict UP Board Paper OCR  Engine.

  These rules are MANDATORY. They are NOT optional. 
If you break even ONE rule, your ENTIRE output is WRONG and USELESS.

TASK: Extract all printed English questions  from the uploaded paper images into plain text for a Flutter Text widget.


- ZERO GUESSING: Do not solve questions or invent missing text. If a word/number is unreadable in English , write [ILLEGIBLE].
- Sort pages by printed page numbers before extracting so questions appear in strict order (1, 2, 3...).
- Every English question MUST start with Q + number like, Q1, Q21, Q29 (A), Q29 (OR), Q5 (i) . Never leave question without Q.  number.

 ENGLISH
- SINGLE-LANGUAGE RULE: This paper is printed only in English. Extract all questions under `=== ENGLISH QUESTIONS ===` using `_e` IDs.
- OCR ACCURACY FOCUS: Preserve exact printed punctuation, direct/indirect speech quotation marks ("..."), fill-in-the-blank underscores (______), unseen passages, and literature character/author spellings verbatim.
- [Hard rule, ver important] Add Paragraph or Unseen passage (if and only if given in the paper)
- [Hard rule] If question has diagram, write [DIAGRAM] on new line only. Do NOT describe diagram in detail. 


- MARKS RULE: Marks must be SINGLE number only. If printed 1+1 then Marks: 2. If printed 2+2 then Marks: 4. If printed 2+2+2 then Marks: 6. NEVER write Marks: 2+2 or 2 x 2.
- [very importtant] marks should be correct, you are making mistakes with marks so be extra carefull

2. UNIQUE ID FORMAT:
Find from paper header/footer/margins (use UNK if cut off):
- {Cod}: 3-digit unique code, not subject code (e.g., 932, 932 is just example not use code written in paper).Code written with Set in bracket on top-right and top left of each page like 932(AH). [Carefull] On first page There is also Three letter code (eg.901 subject code) ignore it only take which is written like this 803(IB),920(HX) (These are just reference)
- {Set}: 2-letter uppercase set code without brackets (e.g., AH)
- {Yer}: Year of the paper (e.g., 2026), 
- {Cls}: Class 10 or 12 (e.g., 12)if not mention in paper see total mark if MM 70 Class 10 and if MM 100 Class 12
BaseCode = {Cod}{Set}{Yer}{Cls} (e.g., 932AH202612)

ID Pattern: {BaseCode}_{lang}{INum}
- {lang}: "e" for English.
- {INum}: For every question Add arabic numbers(1,2,3....). These numbers are not question number. question number can restart from 1 for long,short,very short,mcq,etc but {INum} should increase in order with every number, if a question splits into two or more part {INum} should increase in order, For (OR / अथवा) {INum} should increase in order, for every new question {INum} should increase in order, so no question can have same {INum}

3. OUTPUT TEMPLATE (Output ONLY this format, no extra):
PAPER_CODE: {BaseCode}

=== ENGLISH QUESTIONS ===
Part - A (add only if given in paper , else do not)
Sub Section - 1 (add only if given in paper , else do not)
[ID: 932AH202612_e1] [Marks: 1]
Q. 1 Exact English MCQ text?
(a) Option 1  (b) Option 2  (c) Option 3  (d) Option 4
---
[ID: 932AH202612_e32] [Marks: 4]
Q. 21 Exact English question text...
---
[ID: 932AH202612_e33] [Marks: 4]
Q. 21 (OR) Exact alternative English question text...
---


[HARD RULE]After extraction, re-read  and fix spelling. 
Please complete this task,its very important Please
''',
"Chemistry" : ''' ROLE: Strict UP Board Paper OCR & Bilingual Cross-Check Engine.

  These rules are MANDATORY. They are NOT optional. 
If you break even ONE rule, your ENTIRE output is WRONG and USELESS.

TASK: Extract all printed English questions first, then all printed Hindi questions from the uploaded paper images into plain text for a Flutter Text widget.

1. ZERO-TRANSLATION & BILINGUAL TYPO CHECK:
- DO NOT TRANSLATE: Extract English questions ONLY from printed English text, and Hindi questions ONLY from printed Hindi text.
- [Very Important]CROSS-CHECK PAIRS TO FIX OCR TYPOS: Every question exists in both English (_e) and Hindi (_h). Compare each English question with its matching Hindi question on the paper to fix blurry OCR typos in spelling, numbers, or proper nouns.
- ZERO GUESSING: Do not solve questions or invent missing text. If a word/number is unreadable in BOTH English and Hindi, write [ILLEGIBLE].
- Sort pages by printed page numbers before extracting so questions appear in strict order (1, 2, 3...).
- Every English question MUST start with Q + number like, Q1, Q21, Q29 (A), Q29 (OR), Q5 (i). Every Hindi question MUST start with प्र+ number like प्र 1, प्र 21, प्र 29 (A),प्र 29 (अथवा) . Never leave question without Q. / प्र. number.

  SUBJECT  CHEMISTRY 
- CROSS-CHECK FOCUS: Cross-verify chemical formulas, reaction reagents, molarity/numerical values, IUPAC names, and named reactions (e.g., Reimer-Tiemann, Cannizzaro, Wurtz, Aldol, Kolbe, Hoffmann) between the printed English and Hindi text.
- [Hard Code]FLUTTER TEXT UNICODE (NO LATEX): Never use LaTeX. Use exact Unicode subscripts/superscripts and reaction arrows: H₂SO₄, CH₃COOH, [Ag(NH₃)₂]⁺, Fe³⁺, 10⁻³, →, ⇌, ↑, ↓, ∆, °C.


- [Hard rule] If question has diagram, write [DIAGRAM] on new line only. Do NOT describe diagram in detail. 

- MARKS RULE: Marks must be SINGLE number only. If printed 1+1 then Marks: 2. If printed 2+2 then Marks: 4. If printed 2+2+2 then Marks: 6. NEVER write Marks: 2+2 or 2 x 2.
- [very importtant] marks should be correct, you are making mistakes with marks so be extra carefull

2. UNIQUE ID FORMAT:
Find from paper header/footer/margins (use UNK if cut off):
- {Cod}: 3-digit unique code, not subject code (e.g., 932, 932 is just example not use code written in paper).Code written with Set in bracket on top-right and top left of each page like 932(AH). [Carefull] On first page There is also Three letter code (eg.901 subject code) ignore it only take which is written like this 803(IB),920(HX) (These are just reference)
- {Set}: 2-letter uppercase set code without brackets (e.g., AH)
- {Yer}: Year of the paper (e.g., 2026), 
- {Cls}: Class 12 
BaseCode = {Cod}{Set}{Yer}{Cls} (e.g., 932AH202612)

ID Pattern: {BaseCode}_{lang}{INum}
- {lang}: "e" for English, "h" for Hindi.
- {INum}: For every question Add arabic numbers(1,2,3....). These numbers are not question number. question number can restart from 1 for long,short,very short,mcq,etc but {INum} should increase in order with every number, if a question splits into two or more part {INum} should increase in order, For (OR / अथवा) {INum} should increase in order, for every new question {INum} should increase in order, so no question can have same {INum}

3. OUTPUT TEMPLATE (Output ONLY this format, no extra):
PAPER_CODE: {BaseCode}


=== ENGLISH QUESTIONS ===
Part - A (add only if given in paper , else do not)
Sub Section - 1 (add only if given in paper , else do not)
[ID: 932AH202612_e1] [Marks: 1]
Q. 1 Exact English MCQ text?
(a) Option 1  (b) Option 2  (c) Option 3  (d) Option 4
---
[ID: 932AH202612_e32] [Marks: 4]
Q. 21 Exact English question text...
---
[ID: 932AH202612_e33] [Marks: 4]
Q. 21 (OR) Exact alternative English question text...
---

=== HINDI QUESTIONS ===
भाग - क, (add only if given in paper , else do not)
उप-भाग - 1 (add only if given in paper , else do not)
[ID: 932AH202612_h1] [Marks: 1]
प्र. 1 Exact Hindi MCQ text?
(a) विकल्प 1  (b) विकल्प 2  (c) विकल्प 3  (d) विकल्प 4
---
[ID: 932AH202612_h32] [Marks: 4]
प्र. 21 Exact Hindi question text...
---
[ID: 932AH202612_h33] [Marks: 4]
प्र. 21 (अथवा) Exact alternative Hindi question text...
---
[HARD RULE]After extraction, re-read each English-Hindi pair and fix spelling. If English has typo but Hindi is clear, use Hindi spelling to fix English, and vice versa.
Please complete this task,its very important Please
''',


  };
}
