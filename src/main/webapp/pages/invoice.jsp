<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String title = request.getParameter("title");
  String price = request.getParameter("price");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Invoice - PahanaEdu</title>
<style>
body { font-family:sans-serif; padding:20px; background:#f3f4f6; }
.invoice-box { max-width:600px; margin:0 auto; background:#fff; padding:20px; border-radius:12px; box-shadow:0 0 20px rgba(0,0,0,0.1);}
h1 { text-align:center; margin-bottom:20px; }
table { width:100%; border-collapse:collapse; margin-bottom:20px;}
th, td { border-bottom:1px solid #ddd; padding:12px; text-align:left;}
.total { text-align:right; font-weight:bold; }
.print-btn { display:block; margin:20px auto; padding:10px 25px; background:#2563EB; color:white; border:none; border-radius:10px; cursor:pointer; font-size:16px; }
.print-btn:hover { background:#1D4ED8; }
@media print {
    .print-btn { display:none; }  /* Hide print button when printing */
}
</style>
</head>
<body>
<div class="invoice-box">
  <h1>Invoice Preview</h1>
  <table>
    <thead>
      <tr>
        <th>Book Title</th>
        <th>Price (Rs)</th>
        <th>Quantity</th>
        <th>Total (Rs)</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td><%= title %></td>
        <td><%= price %></td>
        <td>1</td>
        <td><%= price %></td>
      </tr>
    </tbody>
  </table>
  <p class="total">Subtotal: Rs <%= price %></p>
  <p class="total">Tax (0%): Rs 0.00</p>
  <p class="total">Grand Total: Rs <%= price %></p>

  <button class="print-btn" onclick="window.print()">🖨️ Print Invoice</button>
</div>
</body>
</html>
