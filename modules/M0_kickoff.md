# Module 0: Kickoff, think like a Business Analyst ⏱️ 45 min

**Skills employers ask for:** stakeholder engagement, requirements gathering, communication, commercial acumen.
Most analysts jump straight into the data. Good BAs first work out **what decision the business needs to make**.

## Tasks
1. Read [`BRIEF.md`](../BRIEF.md) and [`DATA_DICTIONARY.md`](../DATA_DICTIONARY.md) carefully. (10 min)
2. Copy [`templates/requirements.md`](../templates/requirements.md) to `docs/requirements.md` and fill it in: (30 min)
   - **Problem statement:** one or two sentences. What is wrong, for whom, and why it matters.
   - **Stakeholder map:** for Maria, Dan and Priya: what they care about, what decision they will make, how they like information.
   - **Business questions:** turn the 3 emails into **6 to 8 specific, answerable questions**. Each must say which data you'll use.
   - **Hypotheses:** for each question, your *guess* before looking at the data. (You'll check later whether you were right. Interviewers love this.)
   - **Success measures:** how will Maria know the project worked?
   - **Assumptions and out of scope**
3. Commit and push. (5 min)

<details><summary>Hint: what makes a good business question?</summary>

❌ "Analyse sales." (Too vague)
✅ "What is our gross margin by channel, and how did it change after the March 2026 cost rise?" (Specific, measurable, tied to a decision)

Good questions usually have: a **metric** (margin, churn rate, late %), a **cut** (by channel, by courier, by café), and a **time comparison** (before vs after an event).
</details>

<details><summary>Hint: three events in the brief are suspicious</summary>

The brief lists a price rise, a cost rise and a courier switch. Each one could explain part of Maria's "less money in the bank". Write a hypothesis for each.
</details>

## ✅ Checkpoint
Your questions should cover at least: **margin by channel**, **delivery performance by courier**, **subscription cancellations**, **at-risk wholesale cafés**, **wholesale pricing**, and **data quality**.

## 💾 Commit
```powershell
git add .
git commit -m "Kickoff: problem statement, stakeholders and business questions"
git push
```

## 🎤 Interview practice
*"Tell me about a time you had to clarify an unclear request from a stakeholder."* Use this module as your answer: the three emails were vague, so you turned them into measurable questions and hypotheses before touching data.
