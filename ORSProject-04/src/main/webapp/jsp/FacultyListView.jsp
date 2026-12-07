<%@page import="in.co.rays.proj4.controller.FacultyCtl"%>
<%@page import="java.util.Iterator"%>
<%@page import="in.co.rays.proj4.bean.FacultyBean"%>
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
	List<FacultyBean> list = ServletUtility.getList(request);
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<FacultyBean> it = list.iterator();
	%>

	<%@include file="Header.jsp"%>
	<div align="center">

		<h1>Faculty List</h1>
		<h3 style="color: red"><%=ServletUtility.getErrorMessage(request)%></h3>
		<h3 style="color: green"><%=ServletUtility.getSuccessMessage(request)%></h3>

		<form action="<%=ORSView.FACULTY_LIST_CTL%>" method="post">
			<input type="hidden" name="pageNo" value="<%=pageNo%>">
			<table>
				<tr>
					<th>First Name</th>
					<td><input type="text" name="firstName" value=""
						placeholder="search by first name">
					<th>Last Name</th>
					<td><input type="text" name="lastName" value=""
						placeholder="search by last name"><input type="submit"
						name="operation" value="<%=FacultyCtl.OP_SEARCH%>"></td>
				</tr>
			</table>
			<table border="1px" width="100%">
				<tr>
					<th><input type="checkbox"
						onclick="document.querySelectorAll('input[name=ids]').forEach(c=>c.checked = this.checked)">Select
						all</th>
					<th>S No.</th>
					<th>College Id</th>
					<th>College Name</th>
					<th>First Name</th>
					<th>Last Name</th>
					<th>Email</th>
					<th>Mobile No</th>
					<th>Address</th>
					<th>Gender</th>
					<th>DOB</th>
					<th>Edit</th>
				</tr>
				<%
				while (it.hasNext()) {
					FacultyBean bean = it.next();
				%>
				<tr align="center">
					<td><input type="checkbox" name="ids"
						value="<%=bean.getId()%>"></td>
					<td><%=index++%></td>
					<td><%=bean.getCollegeId()%></td>
					<td><%=bean.getCollegeName()%></td>
					<td><%=bean.getFirstName()%></td>
					<td><%=bean.getLastName()%></td>
					<td><%=bean.getEmail()%></td>
					<td><%=bean.getMobileNo()%></td>
					<td><%=bean.getAddress()%></td>
					<td><%=bean.getGender()%></td>
					<td><%=bean.getDob()%></td>
					<td><a href="<%=ORSView.FACULTY_CTL + "?id=" + bean.getId()%>">Edit</a></td>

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