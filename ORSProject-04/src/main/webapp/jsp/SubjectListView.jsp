<%@page import="in.co.rays.proj4.controller.SubjectCtl"%>
<%@page import="java.util.Iterator"%>
<%@page import="in.co.rays.proj4.bean.SubjectBean"%>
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
	List<SubjectBean> list = ServletUtility.getList(request);
	int pageNo = ServletUtility.getPageNo(request);
	int pageSize = ServletUtility.getPageSize(request);
	int index = (pageNo - 1) * pageSize + 1;
	Iterator<SubjectBean> it = list.iterator();
	%>
	<%@include file="Header.jsp"%>
	<div align="center">

		<form action="<%=ORSView.SUBJECT_LIST_CTL%>" method="post">
			<input type="hidden" name="pageNo" value="<%=pageNo%>">

			<table>
				<tr>
					<th>Name</th>
					<td><input type="text" name="name" value=""
						placeholder="search by subject name"><input type="submit"
						name="operation" value="<%=SubjectCtl.OP_SEARCH%>"></td>
				</tr>
			</table>

			<table border="1px" width="100%">
				<tr>
					<th>S No.</th>
					<th>Name</th>
					<th>Description</th>
					<th>College Id</th>
					<th>Edit</th>
				</tr>
				<%
				while (it.hasNext()) {
					SubjectBean bean = it.next();
				%>
				<tr align="center">
					<td><%=index++%></td>
					<td><%=bean.getName()%></td>
					<td><%=bean.getDescription()%></td>
					<td><%=bean.getCourseId()%></td>
					<td><a href="<%=ORSView.SUBJECT_CTL + "?id=" + bean.getId()%>">Edit</a></td>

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