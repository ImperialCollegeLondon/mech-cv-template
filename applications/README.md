# Tailored CVs: one folder per job

Your main `cv.md` is your **master CV**: everything you've done. For each job you apply for, make a **tailored** CV here that keeps only what matters for that job.

Everything in this folder is **private**. It never appears on your website.

## Make one

1. In this folder, click **Add file → Create new file**.
2. Name it after the job, ending in `/job.md`, e.g. `rolls-royce-graduate-design/job.md`. Typing the `/` creates the folder.
3. Paste in the job advert. Commit.
4. Ask **GitHub Copilot**, e.g.:
   > Using my cv.md and applications/rolls-royce-graduate-design/job.md, write a tailored 2-page CV as applications/rolls-royce-graduate-design/cv.md. Use only facts from my master CV.
5. Create `cv.md` in the same folder with the result (or write it yourself: copy your master `cv.md` and cut it down). Commit.

About a minute later, your tailored PDF (e.g. `Alex-Example-CV.pdf`) appears in that folder. Click it to view or download it.

## Feedback

The build checks each tailored CV and tells you (click the ✅ next to your commit, then **CV feedback**):

- if it's longer than 2 pages
- anything that **isn't in your master CV**: check it's true! If it is, add it to your master CV too.
- important words in the job advert that your CV doesn't mention

## Tips

- Keep each folder once you've applied: it's a record of exactly what you sent, useful before an interview.
- The design follows your master CV. To use a different one, put `<!-- theme: modern -->` as the first line of the tailored `cv.md`.
