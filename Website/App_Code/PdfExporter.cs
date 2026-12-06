using System;
using System.Data;
using System.Web;
using iTextSharp.text;
using iTextSharp.text.pdf;

/// <summary>
/// Builds the "purchase history - last 3 months" PDF required by the brief
/// (Task 1, requirement 9) and streams it to the browser as a download.
/// Uses the open-source iTextSharp 5 library (Bin/itextsharp.dll).
/// </summary>
public static class PdfExporter
{
    static readonly BaseColor Lagoon = new BaseColor(11, 79, 82);    // #0B4F52
    static readonly BaseColor Sand   = new BaseColor(250, 246, 238); // #FAF6EE
    static readonly BaseColor Coral  = new BaseColor(228, 89, 59);   // #E4593B

    public static void WritePurchaseHistory(HttpResponse response, Guid userId, string customerName)
    {
        DataTable rows = DataHelper.GetTable(
            @"SELECT OrderID, OrderDate, PackageTitle, CategoryName, Quantity, UnitPrice, LineTotal
              FROM   vw_PurchaseHistory
              WHERE  UserId = @UserId
                AND  OrderDate >= DATEADD(MONTH, -3, SYSDATETIME())
              ORDER BY OrderDate DESC, OrderID DESC",
            DataHelper.P("@UserId", userId));

        Font h1    = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 18, Lagoon);
        Font small = FontFactory.GetFont(FontFactory.HELVETICA, 9, BaseColor.DARK_GRAY);
        Font head  = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 9, BaseColor.WHITE);
        Font cell  = FontFactory.GetFont(FontFactory.HELVETICA, 9, BaseColor.BLACK);
        Font total = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 10, Coral);

        response.Clear();
        response.ContentType = "application/pdf";
        response.AddHeader("Content-Disposition",
            "attachment; filename=IslandEscape_PurchaseHistory_" + DateTime.Now.ToString("yyyyMMdd") + ".pdf");

        Document doc = new Document(PageSize.A4, 40, 40, 48, 48);
        PdfWriter.GetInstance(doc, response.OutputStream);
        doc.Open();

        doc.Add(new Paragraph("Island Escape Adventures", h1));
        doc.Add(new Paragraph("Purchase history - last 3 months", small));
        doc.Add(new Paragraph("Customer: " + customerName +
            "     Generated: " + DateTime.Now.ToString("dd MMM yyyy HH:mm"), small));
        doc.Add(new Paragraph(" "));

        if (rows.Rows.Count == 0)
        {
            doc.Add(new Paragraph("No purchases were made during the last 3 months.", cell));
        }
        else
        {
            PdfPTable table = new PdfPTable(new float[] { 1.1f, 1.4f, 3.4f, 1.8f, 0.7f, 1.3f, 1.4f });
            table.WidthPercentage = 100;

            string[] headers = { "Order", "Date", "Package", "Category", "Qty", "Unit (Rs)", "Line (Rs)" };
            foreach (string h in headers)
            {
                PdfPCell hc = new PdfPCell(new Phrase(h, head));
                hc.BackgroundColor = Lagoon;
                hc.Padding = 5;
                table.AddCell(hc);
            }

            decimal grandTotal = 0;
            bool shade = false;
            foreach (DataRow r in rows.Rows)
            {
                BaseColor bg = shade ? Sand : BaseColor.WHITE;
                shade = !shade;

                table.AddCell(Cell("#" + r["OrderID"], cell, bg));
                table.AddCell(Cell(Convert.ToDateTime(r["OrderDate"]).ToString("dd MMM yyyy"), cell, bg));
                table.AddCell(Cell(r["PackageTitle"].ToString(), cell, bg));
                table.AddCell(Cell(r["CategoryName"].ToString(), cell, bg));
                table.AddCell(Cell(r["Quantity"].ToString(), cell, bg));
                table.AddCell(Cell(Convert.ToDecimal(r["UnitPrice"]).ToString("N2"), cell, bg));
                table.AddCell(Cell(Convert.ToDecimal(r["LineTotal"]).ToString("N2"), cell, bg));

                grandTotal += Convert.ToDecimal(r["LineTotal"]);
            }
            doc.Add(table);

            doc.Add(new Paragraph(" "));
            Paragraph pTotal = new Paragraph("Total spent (last 3 months): Rs " + grandTotal.ToString("N2"), total);
            pTotal.Alignment = Element.ALIGN_RIGHT;
            doc.Add(pTotal);
        }

        doc.Add(new Paragraph(" "));
        doc.Add(new Paragraph("Thank you for exploring Mauritius with Island Escape Adventures.", small));

        doc.Close();
        response.End();
    }

    static PdfPCell Cell(object text, Font font, BaseColor bg)
    {
        PdfPCell c = new PdfPCell(new Phrase(Convert.ToString(text), font));
        c.BackgroundColor = bg;
        c.Padding = 4;
        return c;
    }
}
