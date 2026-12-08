# Module 4: Use AI, then check it ⏱️ 45 to 60 min

**Skills employers ask for:** AI and automation, data quality, judgement.
In the real job ads, employers mostly don't want analysts to *build* AI. They want people who can **use AI tools productively and check whether the output is right**. That's exactly this module.

Maria wants to know what customers complain about. There are 497 comments in `customer_feedback.csv`; nobody will read them all.

The 6 themes: `Delivery`, `Packaging`, `Price`, `Taste / quality`, `Subscription flexibility`, `Customer service`.

## Tasks
Work in a new notebook: `notebooks/02_feedback_ai.ipynb`.

1. **Method A: rules (Python).** Write a function `classify(comment)` that returns a theme using keywords (e.g. "late", "courier", "arrive" → Delivery). Apply it to all 497 comments.

2. **Method B: an AI model.** Write a prompt for Claude (or another LLM) that classifies comments into exactly the 6 themes and returns `feedback_id,theme` as CSV. Paste in the **60 comments from `feedback_labelled_sample.csv`** (comments only, **not** the human labels). Save the result as `data/ai_labels.csv`.
   - Save your final prompt in `docs/ai_prompt.md`. Prompt writing is a skill; show it.

3. **Check both against the humans.** For the 60 labelled comments, calculate the accuracy of Method A and Method B (% matching `human_label`). Build a small confusion table with `pd.crosstab(human, predicted)`. Which themes does each method confuse?

4. **Answer the business question.** Using your better method on all 497 comments: what % of comments are about Delivery **before vs after 1 June 2026**? What's the average rating before vs after?

5. **Write 3 to 4 sentences in `docs/ai_review.md`:** When would you trust the AI here? When wouldn't you? What would you put in place before using it every week (e.g. human review of a sample)?

⚠️ Real-world rule: never paste real customer personal information into a public AI tool. This data is synthetic, so it's fine here, but mention this in your review; interviewers will notice.

## ✅ Checkpoint
| Check | Expected |
|---|---|
| Delivery share of comments | about **13%** before June 2026 → about **27%** after (roughly doubles) |
| Average rating | falls from ~2.9 to ~2.6 |
| Accuracy | A careful keyword method can reach ~85 to 95%; a good AI prompt should be in the same range. If either is below 75%, look at the confusion table and fix it |

## 💾 Commit
```powershell
git add .
git commit -m "Classify customer feedback with rules and AI, validate against human labels"
git push
```

## 🎤 Interview practice
*"How do you use AI in your work?"* Say what you did: used AI to classify feedback, **measured its accuracy** against human labels, and set rules for when to trust it.
