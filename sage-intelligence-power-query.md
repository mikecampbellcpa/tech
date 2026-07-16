Below is your **step‑by‑step technical guide in clean Markdown**, written for CFO direct reports and data‑tech professionals. It highlights Sage Intelligence capability, Excel/Power Query as the bridge, and the fact that this workflow applies even to ProvideX‑based systems and other budget ERPs.

---

# **Step‑by‑Step Technical Guide: Sage Intelligence → Power Query → Modern BI**

This guide is written for finance analysts, senior accountants, and data‑tech professionals who support CFOs with reporting and analytics. The goal is to show how **Sage Intelligence**—even on the budget‑friendly ProvideX DB version—can act as a structured data source for **Power Query**, enabling real‑time dashboards without SQL Server or a data warehouse.

Excel serves as the bridge between a legacy ERP and modern BI tools like Power BI.

---

## **1. Confirm Sage Intelligence Container Structure**
Sage Intelligence exposes normalized containers that unify multiple Sage tables into a single dataset.  
A typical AR container includes:

- **AR_InvoiceHistoryHeader**  
- **AR_InvoiceHistoryDetail**  
- **AR_Customer**

These containers behave like a lightweight data mart: consistent keys, predictable grain, and ready‑to‑join fields.

If you want deeper container design guidance, explore **container modeling**.

---

## **2. Run the Sage Intelligence Report**
Open the Sage Intelligence report that contains the normalized container.

- Locate the **RawData** object (Sage’s name for the underlying dataset).
- Right‑click **RawData** → *Add to Power Query*.

This exposes the container directly to Power Query as a refreshable data source.

For more detail on this step, see **Power Query ingestion**.

---

## **3. Create a Lookup Table in Excel**
Small dimension tables—like customer tiers—are easiest to maintain in Excel.

Example structure:

| CustomerNo | Tier   |
|------------|--------|
| 100001     | Gold   |
| 100002     | Silver |
| 100003     | Bronze |

Save this as an Excel **Table**, not a range.  
Tables refresh cleanly and behave predictably inside Power Query.

If you want help designing lookup tables, explore **lookup table best practices**.

---

## **4. Import the Lookup Table into Power Query**
In Excel:

1. Go to **Data → Get Data → From Table/Range**  
2. Confirm the table name (e.g., `CustomerTierLookup`)  
3. Load it into Power Query

This becomes your dimension table.

---

## **5. Join RawData to the Lookup Table**
Inside Power Query:

1. Select the **RawData** query  
2. Choose **Merge Queries**  
3. Join on:

```
CustomerNo
```

This creates a clean semantic layer that supports:

- Aging logic  
- Tier segmentation  
- DAX measures  
- Pivot‑based exploration  

If you want a deeper explanation of semantic layers, see **semantic modeling**.

---

## **6. Build Aging Logic and DAX Measures**
Once the model is loaded into Excel or Power BI:

- Create aging buckets (0–30, 31–60, 61–90, 90+)  
- Aggregate by customer tier  
- Add measures for balances, counts, and payment behavior

This is where CFO‑level visibility emerges: tier‑based aging highlights concentration risk and collections performance.

For more examples, explore **DAX measure patterns**.

---

## **7. Publish or Refresh**
You now have a refreshable BI workflow:

- **Refresh Sage Intelligence** → updates RawData  
- **Refresh Power Query** → updates the model  
- **Refresh Power BI Service** (optional) → updates dashboards

This works even in ProvideX environments and is transferrable to other budget ERPs that expose structured reports.

---

## **8. Why This Matters for CFO Direct Reports**
This workflow teaches rising professionals how to:

- Treat ERP reports as structured data sources  
- Build semantic layers without IT or SQL Server  
- Modernize reporting incrementally  
- Deliver dashboards that scale with CFO expectations  
- Use Excel + Power Query as a bridge into Power BI  

It’s a practical modernization path for organizations that need real‑time visibility but operate on legacy accounting platforms.

---

If you want, I can extend this into a **full GitHub documentation set**, a **sample DAX library**, or a **CFO‑mentoring version** depending on how you plan to use it.
