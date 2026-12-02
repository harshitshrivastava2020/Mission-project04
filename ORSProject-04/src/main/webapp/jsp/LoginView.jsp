<%@page import="in.co.rays.proj4.util.ServletUtility"%>
<%@page import="in.co.rays.proj4.controller.UserCtl"%>
<%@page import="in.co.rays.proj4.controller.ORSView"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add User</title>
</head>

<body>

	<%@ include file="Header.jsp"%>

	<div align="center">

		<h1>Login</h1>
		<h3 style="color: red">
			<%=ServletUtility.getErrorMessage(request)%>
		</h3>


		<h3 style="color: green">
			<%=ServletUtility.getSuccessMessage(request)%>
		</h3>

		<form action="<%=ORSView.LOGIN_CTL%>" method="post">

			<table>

				<tr>
					<th>Login <span style="color: red">*</span></th>
					<td><input type="text" name="login" placeholder="Enter login">
					</td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("login", request)%>
					</td>
				</tr>

				<tr>
					<th>Password <span style="color: red">*</span></th>
					<td><input type="password" name="password"
						placeholder="Enter password"></td>
					<td style="color: red"><%=ServletUtility.getErrorMessage("password", request)%>
					</td>
				</tr>

				<tr>
					<th></th>
					<td><input type="submit" name="operation"
						value="<%=LoginCtl.OP_SIGN_IN%>"></td>
				</tr>

			</table>

		</form>

	</div>
	<%@ include file="Footer.jsp"%>

</body>
</html>