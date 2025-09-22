Mini challenge markdown:
## 📌 What to build (today’s slice)
1) **Profile screen**
   - Three fields: **Name**, **Occupation**, **Email**.
   - Use `@State` for editing and persist with `@AppStorage` (UserDefaults).
   - Add a **“View Summary”** button to navigate to Summary.

2) **Hobbies screen/section**
   - Core Data entity `Hobby { name: String, createdAt: Date }`.
   - Show list of hobbies (newest first), **Add**, **Delete**.

3) **Summary screen (read-only)**
   - Display **Name**, **Occupation**, **Email**.
   - Show hobbies as a **bulleted list** (or simple list).
   - Include a back button (nav bar back is fine).

4) **Stretch goal: Export JSON (Files)**
   - Export a single JSON bundle containing **profile + hobbies**.

**Stretch (homework if needed):**
- **Import JSON** (replace hobbies).
- Styling: rounded cards, spacing, accent color.
- Simple validation (e.g., email format).
