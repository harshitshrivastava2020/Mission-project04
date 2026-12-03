<%@page import="in.co.rays.proj4.controller.StudentCtl"%>
<%@page import="java.util.Iterator"%>
<%@page import="in.co.rays.proj4.bean.StudentBean"%>
<%@page import="java.util.List"%>
<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
	List<StudentBean> list = ServletUtility.getList(request);
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<StudentBean> it = list.iterator();
	%>
	<%@include file="Header.jsp"%>
	<div align="center">

		<form action="<%=ORSView.STUDENT_LIST_CTL%>" method="post">
			<input type="hidden" name="pageNo" value="<%=pageNo%>">

			<table>
				<tr>
					<th>First Name</th>
					<td><input type="text" name="firstName" value=""
						placeholder="search by first name"><input type="submit"
						name="operation" value="<%=StudentCtl.OP_SEARCH%>"></td>
			</table>
			<table border="1px" width="100%">
				<tr>
					<th>S No.</th>
					<th>First Name</th>
					<th>Last Name</th>
					<th>College</th>
					<th>Email</th>
					<th>Mobile No.</th>
					<th>Dob</th>
					<th>Edit</th>
				</tr>
				<%
				while (it.hasNext()) {
					StudentBean bean = it.next();
				%>
				<tr align="center">
					<td><%=index++%></td>
					<td><%=bean.getFirstName()%></td>
					<td><%=bean.getLastName()%></td>
					<td><%=bean.getCollegeName()%></td>
					<td><%=bean.getEmail()%></td>
					<td><%=bean.getMobileNo()%></td>
					<td><%=bean.getDob()%></td>
					<td><a href="<%=ORSView.STUDENT_CTL + "?id=" + bean.getId()%>">Edit</a></td>

				</tr>
				<%
				}
				%>
			</table>
			<%@ include file="ListFooter.jsp"%>

		</form>
	</div>
	<%@include file="Footer.jsp"%>
</body>
</html>