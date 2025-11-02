<%@include file="B1.jsp"%>
<%
    String c_id,st_id;
    c_id=request.getParameter("H1");
    st_id=request.getParameter("H2");
%>

<form  method="post" action="PaymentCourse1.jsp"> 
        <p>Amount : <input type="text" name="amount" id="txt1" ></p>
        <p>Payment Method : <input type="text" name="payment_date" id="txt2" ></p>
        <input type="hidden" name="H1" value="<%=c_id%>" />
        <input type="hidden" name="H2" value="<%=st_id%>" />
        <button type="submit"> Payment</button>
  </form>
        <%@include file="B2.jsp"%>