# Instructions for AI assistants (GitHub Copilot and others)

This repository is a university student's CV. On every commit it is built into a **PDF** and a **website** by [mech-cv-builder](https://github.com/ImperialCollegeLondon/mech-cv-builder). The student edits it in the GitHub website and is usually not a programmer: keep explanations short and plain.

## Files

- **`cv.md`**: the **master CV**: everything relevant the student has done, up to 3 A4 pages. It becomes a PDF and the website home page. Short tailored CVs for specific jobs go in `applications/` (below).
  - Keep the first line, `<!-- theme: classic -->`. It picks the design: `classic`, `modern` or `minimal`.
  - Format: `# Full Name` once at the top, then a contact line. `## Section` for sections. `### Entry title` followed on the next line by `*dates*` (shown on the right). `-` for bullet points.
  - Plain Markdown only: no YAML front matter, and no HTML except `<!-- comments -->`.
- **Every other `.md` file** is an extra page on the website only (not in the PDF), linked automatically in the menu. Start each with `# Page title`. Link to it from `cv.md` with `[text](page-name.md)`.
- **`wind-turbine.md` is an example page** that came with the template. **When helping with the CV, always point this out**: the student should rewrite it about one of their own projects (and rename the file), or delete it. Then update or remove the link to it in `cv.md`.
- **`applications/<job-name>/`**: **tailored CVs**, one folder per job application. Private: never on the website.
  - `job.md` is the job advert. `cv.md` is the tailored CV, in exactly the same format as the master `cv.md`.
  - The build makes a PDF of each tailored `cv.md` in its folder (the `*-CV.pdf` files are generated, so don't edit them).
  - **To tailor a CV:** read the master `cv.md` and the folder's `job.md`. Write the folder's `cv.md` using **only facts from the master CV**: select, reorder and reword them to match the job, and write a Profile aimed at this job. Aim for 2 pages at most. If the job asks for something the student hasn't got in their master CV, don't add it: tell the student, so they can decide.
  - The build warns about anything in a tailored CV that isn't in the master CV.
- **`images/`**: pictures (JPG or PNG, lower-case names without spaces). Show with `![What it shows](images/name.jpg)`.
- Don't change `.github/`, `.cv/` or `README.md`: they run the build and identify the repo.

## Content rules

- **Never invent facts**: no made-up experience, grades, skills, dates or numbers. If something is missing, ask the student, or leave `<!-- TODO: ... -->` for them to fill in.
- Remove all example text: Alex Example, Example Engineering Ltd, Example School, Example Shop, and the example wind turbine details.
- UK English and UK CV conventions: no photo, no date of birth, no "References available on request".
- Achievement-focused bullet points that start with an action verb, one or two lines each, with numbers where the student has given them.
- Keep the student's own voice. It is their CV.
- After each change, the build's "CV feedback" (on the commit's ✅/❌ details) lists any problems.
