---
categories:
  - "[[Templates]]"
type: cheat-sheet
title: "LaTeX & KaTeX Academic Elements Library"
tags:
  - latex
  - math
  - templates
---

# دليل مكتبة LaTeX وعناصر الرياضيات الأكاديمية (Obsidian & KaTeX Library)

يوثق هذا الملف المنظومة الموحدة لعناصر وصناديق ومكتبات LaTeX المستخرجة والمدمجة من:
1. **`SeniorMars/dotfiles`** (Charlie's Math Template — CMT).
2. **`tecosaur/BMC`** (Better Modular Class — نظام الألوان والصناديق التفاعلية).
3. **`sohamch08/LaTeX`** (lambdasolver — مذكرات ونظريات علوم الحاسب والرياضيات المتقدمة).

---

## 1. كيف تعمل هذه المنظومة داخل أوبسيديان؟ (Dual-Track Architecture)

تنقسم المنظومة إلى مسارين متكاملين:

| المسار | بيئة العمل | أين يُستخدم؟ | الناتج |
| :--- | :--- | :--- | :--- |
| **المسار الأول (Native Obsidian)** | محرر أوبسيديان المباشر | تدوين المحاضرات اليومية، الأفكار، المذكرات السريعة | KaTeX Math Formulas + Academic Callouts |
| **المسار الثاني (Full LaTeX)** | VS Code / Neovim / Overleaf / LuaLaTeX | الأوراق البحثية، واجبات تمهيدي الماجستير، الكتب | مستندات PDF طباعية احترافية عالية الدقة |

---

## 2. الصناديق الأكاديمية داخل أوبسيديان (Academic Callouts)

تم تفعيل ستايل CSS مخصص (`.obsidian/snippets/academic-boxes.css`) يحاكي تماماً صناديق `tcolorbox` لـ `BMC` و `CMT`. يمكنك استخدامها مباشرة في أي ملاحظة ماركداون:

### أ) المبرهنة (Theorem)
```markdown
> [!theorem] مبرهنة فيرما الصغرى (Fermat's Little Theorem)
> إذا كان $p$ عدداً أولياً و $\gcd(a, p) = 1$، فإن:
> $$a^{p-1} \equiv 1 \pmod p$$
```

### ب) التعريف (Definition)
```markdown
> [!definition] التشفير الانسيابي (Stream Cipher)
> نموذج تشفير متماثل يدمج بايتات النص الصريح مع سيل مفاتيح عشوائي زائف عبر $\text{XOR} \; (\oplus)$.
```

### ج) التوطئة / التمهيدية (Lemma)
```markdown
> [!lemma] خاصية الانعكاس الذاتي (Self-Inversion)
> $$(A \oplus B) \oplus B = A$$
```

### د) المسألة والحل (Question & Solution)
```markdown
> [!question] مسألة 1
> أثبت أن فضاء الحالات لمولد عشوائي حتمي بحجم منتهٍ يجب أن يدخل في دورة تكرارية دورية.

> [!solution] الحل
> استناداً إلى مبدأ برج الحمام (Pigeonhole Principle)، بما أن عدد الحالات $|S| < \infty$...
```

### هـ) البرهان والملاحظة (Proof & Remark)
```markdown
> [!proof] البرهان الرياضي
> بالاستقراء الرياضي على طول المتجه $n$...

> [!remark] ملحوظة نقدية
> تجنب إعادة استخدام المفتاح تحت أي ظرف لتفادي هجوم الـ Two-Time Pad.
```

---

## 3. حزم وقوالب الـ LaTeX الكاملة في الورك سبيس (Full LaTeX Templates)

توجد في مجلد `Templates/` الملفات التالية الجاهزة للعمل والتجميع عبر محرك LaTeX:

1. **`Templates/academic-math.sty`**:
   - الحزمة الموحدة الأساسية (تحتوي على بيئات النظريات، نظام الألوان، الخطوط، كتل الأكواد `codeblock`، وخوارزميات `algorithm2e`).
2. **`Templates/LaTeX - Problem Set Template.tex`**:
   - قالب حل المسائل والواجبات المنزلية (Assignments & Problem Sets).
3. **`Templates/LaTeX - Academic Notes & Lectures Template.tex`**:
   - قالب المحاضرات والمذكرات الجامعية المتقدمة المزودة بفهرس وعناوين الفصول.
4. **`Templates/LaTeX - Research Paper Template.tex`**:
   - قالب الأوراق البحثية الرسمية بتنسيق العمودين (Two-Column Academic Paper).

---

## 4. جدول الأوامر الرياضية ومطابقتها (Syntax Cheat Sheet)

| المعنى الرياضي | كود LaTeX الكامل (`academic-math.sty`) | كود أوبسيديان الداخلي (KaTeX) | النتيجة المرئية |
| :--- | :--- | :--- | :---: |
| **مجموعة الأعداد الحقيقية** | `\bbR` أو `\RR` | `\mathbb{R}` | $\mathbb{R}$ |
| **مجموعة الأعداد الطبيعية** | `\bbN` أو `\NN` | `\mathbb{N}` | $\mathbb{N}$ |
| **مجموعة الأعداد الصحيحة** | `\bbZ` أو `\ZZ` | `\mathbb{Z}` | $\mathbb{Z}$ |
| **مجموعة الأعداد المركبة** | `\bbC` أو `\CC` | `\mathbb{C}` | $\mathbb{C}$ |
| **مجموعة الأعداد النسبية** | `\bbQ` أو `\QQ` | `\mathbb{Q}` | $\mathbb{Q}$ |
| **حقل منتهٍ (Galois Field)** | `\FF` | `\mathbb{F}` | $\mathbb{F}$ |
| **القيمة المتوقعة (Expected Value)** | `\EE` | `\mathbb{E}` | $\mathbb{E}$ |
| **معيار / طول المتجه (Norm)** | `\norm{x}` | `\|x\|` أو `\Vert x \Vert` | $\|x\|$ |
| **القيمة المطلقة (Absolute Value)** | `\abs{x}` | `|x|` أو `\lvert x \rvert` | $|x|$ |
| **دالة السقف (Ceil)** | `\ceil{x}` | `\lceil x \rceil` | $\lceil x \rceil$ |
| **دالة الأرضية (Floor)** | `\floor{x}` | `\lfloor x \rfloor` | $\lfloor x \rfloor$ |
| **الاشتقاق الجزئي (Partial Derivative)**| `\del{f}{x}` | `\frac{\partial f}{\partial x}` | $\frac{\partial f}{\partial x}$ |
| **الاشتقاق العادي (Ordinary Derivative)**| `\der{y}{x}` | `\frac{\mathrm{d} y}{\mathrm{d} x}` | $\frac{\mathrm{d} y}{\mathrm{d} x}$ |
| **الاستلزام والتكافؤ** | `\implies`, `\iff` | `\implies`, `\iff` | $\implies, \iff$ |
| **الضرب التبادلي الحلقي (XOR)** | `\oplus` | `\oplus` | $\oplus$ |
| **تطابق المقاييس (Modular Congruence)**| `a \equiv b \pmod m` | `a \equiv b \pmod m` | $a \equiv b \pmod m$ |

---

## 5. ماكرو KaTeX السريع لأوبسيديان (Quick Global Macro Setup)

إذا رغبت في استخدام اختصارات سريعة مثل `\RR` و `\ZZ` و `\norm{...}` مباشرة داخل معادلات أوبسيديان دون كتابة `\mathbb{R}` كاملة، يمكنك وضع هذه الكتلة في مطلع مذكرتك أو تضمينها:

```markdown
$$
\gdef\RR{\mathbb{R}}
\gdef\NN{\mathbb{N}}
\gdef\ZZ{\mathbb{Z}}
\gdef\QQ{\mathbb{Q}}
\gdef\CC{\mathbb{C}}
\gdef\FF{\mathbb{F}}
\gdef\norm#1{\left\|#1\right\|}
\gdef\abs#1{\left|#1\right|}
\gdef\ceil#1{\left\lceil#1\right\rceil}
\gdef\floor#1{\left\lfloor#1\right\rfloor}
\gdef\del#1#2{\frac{\partial #1}{\partial #2}}
$$
```

