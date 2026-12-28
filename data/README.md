# Data

The participant and question data were collected by Raz, Diaz and Kenett (2026). The original authors publish them on the Open Science Framework, in the project "Question asking and Aging" (https://osf.io/7m64a/). They are not re-hosted in this repository.

The first time `analysis.Rmd` is knitted, it downloads the three files it needs into this folder, so that first run needs an internet connection. It then checks each file against the MD5 checksum of the version we analysed, and stops with a message if the file differs. You can also download the files by hand from OSF and put them here under the same names.

| File | OSF location | MD5 |
|---|---|---|
| `YA + MA + OA.sav` | `Analysis/YA + MA + OA.sav` (https://osf.io/download/mf824/) | `08bd925e3076e3ca071066a8ed2b4b99` |
| `AQT_Questions+ID_aging.xlsx` | `Results/AQT_Questions+ID_aging.xlsx` (https://osf.io/download/6b2c1e7ebe47b9820faada20/) | `9df4c2c9ce0854bdd10062a5dab75f10` |
| `AUT_Ocsai2_results.csv` | `Results/AUT_Ocsai2_results.csv` (https://osf.io/download/6b30c82c17631715c16bbed2/) | `a5689d68bb997bad8a92d1f33e7577f8` |

Please cite Raz, Diaz and Kenett (2026) when using these data.

## `YA + MA + OA.sav` (downloaded from OSF)

One row per participant in Study 4, covering younger, middle-aged and older adults. The file has 308 rows. `analysis.Rmd` removes rows with a blank ID and IDs that appear more than once, which leaves 299. Columns used:

| Column | Description |
|---|---|
| `ID` | anonymous participant ID; links to the question file |
| `AUT_Ocsai` | earlier OCSAI originality scores, for younger and older adults only; `analysis.Rmd` replaces them with the scores in `AUT_Ocsai2_results.csv` |
| `AUT_MAD` | AUT maximum associative distance |
| `AUT_Fluency` | AUT fluency: number of uses per object, averaged over the three objects |
| `AQT_Fluency` | AQT fluency: number of questions per object, averaged over the three objects |
| `AQT_Complexity` | AQT question complexity (Bloom's taxonomy, LLM-scored), the person's mean |
| `Age` | age in years |
| `Education` | years of education, as recorded in the original data |
| `Old` | 1 for the older-adult group (101 people), 0 otherwise |

## `AUT_Ocsai2_results.csv` (downloaded from OSF)

AUT originality for all three age groups, one row per person (321 rows). These are the originality scores used in the analysis.

| Column | Description |
|---|---|
| `ID` | anonymous participant ID; links to the participant file |
| `Group` | age group: Younger, Middle or Older |
| `N_AUT_responses` | number of alternative uses scored |
| `AUT_Ocsai2` | AUT originality, scored with OCSAI (mean over responses) |

When `analysis.Rmd` reads this file, it:

1. restores two IDs that Excel had turned into numbers: `6.15E+05` is `614741e0`, and `6.61E+82` is `66057e78`;
2. keeps only the 299 people in the cleaned participant data. This leaves out 20 older adults who are not in the participant file, and one ID that appears in two age groups;
3. stops with a message if anyone has no score, or if the number of uses scored differs from `AUT_Fluency` in the participant file.

## `AQT_Questions+ID_aging.xlsx` (downloaded from OSF)

One row per question asked in the AQT in Study 4, 6,475 rows in all. After linking to the participant file, the analysis uses 6,378 questions from 297 people. Columns used:

| Column | Description |
|---|---|
| `study` | study label (Study 4, by age group) |
| `master_participant_id` | participant ID; the part after the underscore is `ID` |
| `prompt_object` | the object the question is about (pencil, pillow or sock) |
| `question_number` | order of the question within the participant's responses |
| `question` | the question as typed, unedited |
| `complexity_bloom` | question complexity on Bloom's taxonomy, scored by a fine-tuned large language model |

We originally received these data as a CSV file. When `analysis.Rmd` reads this Excel file, it makes two small repairs so that the data match that CSV exactly:

1. Saving the file in Excel format garbled 38 questions one extra time: those with curly apostrophes, curly quotes or a pound sign. They now contain "Ã". The code undoes that extra layer of encoding.
2. 37 questions have a blank participant ID, which is read as missing; the code sets these back to blank. The analysis excludes these questions either way.

## `subtlex_us_frame_words.xlsx` (included here)

Word counts from the SUBTLEX-US corpus (Brysbaert & New, 2009) for the 25 words that make up the 23 question frames. The columns `Word` and `FREQcount` are as in the original SUBTLEX-US file, which its authors make freely available for research use. The analysis uses only these 25 rows.

## Sources

- Raz, T., Diaz, M. T., & Kenett, Y. N. (2026). The effect of aging on question-asking, divergent thinking, and problem-solving abilities. *Creativity Research Journal, 38*(3), 565–579. https://doi.org/10.1080/10400419.2025.2498916. Data: https://osf.io/7m64a/
- Brysbaert, M., & New, B. (2009). Moving beyond Kučera and Francis: A critical evaluation of current word frequency norms and the introduction of a new and improved word frequency measure for American English. *Behavior Research Methods, 41*(4), 977–990.
