# Island Escape Adventures — install & run guide

Project: **IslandEscapeIsaac** · Module WAT2133C · ASP.NET Web Forms (.NET Framework 4.8) + SQL Server

---

## 1. What to install (your "extensions" list)

You need **no Visual Studio Marketplace extensions at all**. Everything is either a
VS workload/component or a separate installer:

| # | Install | Where | Notes |
|---|---------|-------|-------|
| 1 | Visual Studio 2022 Community | visualstudio.microsoft.com | Free |
| 2 | Workload: **ASP.NET and web development** | VS Installer → Workloads | Tick it during install |
| 3 | Component: **.NET Framework project and item templates** | VS Installer → Individual components | Required for Web Forms (.NET Framework 4.8 targeting pack is included with the workload; if pages complain, also tick ".NET Framework 4.8 SDK/targeting pack") |
| 4 | SQL Server 2022 **Developer** edition | microsoft.com/sql-server → Developer | **Not Express** — Express has no SQL Server Agent, which Task 2 (scheduled backup job) needs |
| 5 | SQL Server Management Studio (SSMS) | aka.ms/ssms | To run the schema script and later the backup job |

Everything else (Bootstrap 5.3, jQuery 3.7, Bootstrap Icons, Outfit font, iTextSharp
for PDF export) is **already vendored inside the project** — no internet, no NuGet
restore, no CDN needed.

---

## 2. Database setup (3 steps, in this order)

1. **Run the schema script.** Open SSMS → connect to `localhost` → open
   `Database/IslandEscape_Isaac_Schema.sql` → Execute. This creates the
   `IslandEscapeIsaacDB` database, all tables, indexes, the purchase-history view
   and 16 seed packages. (It will print a note that Section 6 is waiting for step 2.)

2. **Generate the membership tables.** Open a normal Command Prompt and run:

   ```
   C:\Windows\Microsoft.NET\Framework64\v4.0.30319\aspnet_regsql.exe -S localhost -E -d IslandEscapeIsaacDB -A mr
   ```

   `-A mr` = membership + roles. `-E` = Windows authentication.

3. **Re-run SECTION 6** of the same script (just highlight that section in SSMS and
   Execute). It now finds the `aspnet_Users` table and adds the foreign keys linking
   your profile/cart/order tables to it.

> If your SQL instance is named (e.g. `.\SQLEXPRESS` from an older install), change
> `Data Source=localhost` in `Website/Web.config` **and** the `-S` value above to match.

---

## 3. Open and run the site

1. Visual Studio → **File → Open → Project/Solution** → `IslandEscapeIsaac.sln`.
   (If the sln ever misbehaves: **File → Open → Web Site…** → pick the `Website` folder — same thing.)
2. Press **F5** (or Ctrl+F5). IIS Express starts and the home page loads with the
   seeded packages.
3. First run auto-creates the roles and the admin account (see `Global.asax`):

   | | |
   |---|---|
   | Admin URL | `/AdminPortal/Login.aspx` |
   | Username | `admin` |
   | Password | `Isl@nd2026!` |

4. Password-recovery emails are simulated: they land as `.eml` files in
   `C:\IslandEscapeMail` (open them with Outlook/Notepad during your demo).

**Demo flow to test everything:** register a customer → browse → open a package →
add to cart → change quantities in the cart → checkout with a fake card
(e.g. 4111 1111 1111 1111) → see confirmation → Purchase history → Download PDF →
sign out → Contact form as a visitor → sign in as admin → reply to the query,
add/edit/retire a package, deactivate the customer → try logging in as them.

---

## 4. Your build order (UI → framework → database) mapped to the project

You asked to build UI first, then framework, then database — that's exactly how the
project is layered, and it's a good order to *present* it in for the Week 7/9 reviews:

1. **UI layer** — `Assets/css/island-escape.css` (Mauritius design system),
   `Assets/js/island-escape.js` (jQuery behaviours: live filter, qty steppers,
   confirm dialogs), `Site.Master`, the SVG artwork, Bootstrap grid on every page.
2. **Framework layer** — Web Forms pages + code-behind, the `PackageCard` user
   control, master pages, validators, forms authentication, membership & role
   providers, `DataHelper` (ADO.NET) and `PdfExporter` (iTextSharp).
3. **Database layer** — the schema script, the `aspnet_regsql` tables, the
   `vw_PurchaseHistory` view, and the SqlDataSource CRUD in the admin portal.

## 5. Where each assignment requirement lives

| Requirement | Where |
|---|---|
| Packages from DB, categories | `Default.aspx`, `Packages.aspx`, `PackageDetails.aspx` |
| Registration | `Account/Register.aspx` (full validator set + CustomValidator) |
| Login / profile updates | `Account/Login.aspx`, `Account/Profile.aspx` (FormView Item/Edit) |
| Password recovery | `Account/Recovery.aspx` (`asp:PasswordRecovery` + pickup-folder SMTP) |
| Cart + payment | `Cart.aspx` (GridView), `Checkout.aspx` (SqlTransaction), `OrderConfirmation.aspx` |
| 3-month history + PDF | `PurchaseHistory.aspx` + `App_Code/PdfExporter.cs` |
| Separate secure admin site | `/AdminPortal` folder: role-locked `Web.config`, own master, `noindex` meta, `robots.txt` |
| Manage packages / queries / accounts | `ManagePackages.aspx` (GridView + SqlDataSource, soft delete), `ManageQueries.aspx`, `ManageCustomers.aspx` |
| Master pages & user controls | `Site.Master`, `AdminPortal/Admin.Master`, `Controls/PackageCard.ascx` |
| Roles & membership providers | `Web.config` providers + `Global.asax` bootstrap |
| Data-bound controls | GridView (cart, history, admin), FormView (details, profile), Repeater, SqlDataSource |
| CRUD to SQL Server | Everywhere via `DataHelper` (parameterised ADO.NET) + declarative SqlDataSource |
| Responsive 1024×768, 3 browsers | Bootstrap 5 grid + `@media` rules in `island-escape.css` |

Still separate (not in this zip): **Task 2** backup job (needs SQL Server Agent on
your machine), W3C validation screenshots, the two essays and the Azure research.

## 6. Swapping in real photos

Package cards currently use flat SVG artwork. To upgrade: drop `.jpg` photos into
`Assets/img/packages/`, then set each package's `ImageUrl` (e.g.
`~/Assets/img/packages/lemorne.jpg`) from the admin portal or the seed script.
Royalty-free sources: Unsplash, Pexels (cite them in your report).

## 7. Troubleshooting

- **"Could not connect" / login failed for user** → instance name mismatch; see the note in section 2.
- **`aspnet_regsql.exe` not found** → use the `Framework` (32-bit) path instead of `Framework64`.
- **Password-recovery throws about the pickup directory** → create `C:\IslandEscapeMail` manually (Global.asax normally does it).
- **Validators fire oddly** → `ValidationSettings:UnobtrusiveValidationMode` is already set to `None` in Web.config; don't remove it.

## 8. Citing your AI usage (required by the brief)

The assignment allows AI tools only with acknowledgment. Log what you used Claude
for and cite it Harvard-style per the example on page 10 of the brief, e.g.:

> Anthropic (2026) *Claude* (Version 4.5) [Large language model]. Available at:
> https://claude.ai (Accessed: 20 July 2026).

Also ready-made references for the vendored libraries: Bootstrap v5.3.3 (Bootstrap
Team, 2024), jQuery v3.7.1 (OpenJS Foundation, 2023), Bootstrap Icons v1.11.3,
iTextSharp v5.5.13 (iText Group, AGPL — academic use), Outfit typeface (Google
Fonts, SIL OFL). Check each one's site for the exact author/date format your
lecturer expects.

**Important for the interim reviews:** be ready to explain *why* the code is shaped
the way it is — the soft-delete on packages, the price snapshot in `OrderDetails`,
why checkout recomputes the total server-side inside a transaction. Those are
exactly the questions that separate a demo from a pass.
