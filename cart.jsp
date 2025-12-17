<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="servlet.DAO, model.Product,java.util.List" %>
<%
//アプリケーションスコープに保存されたユーザー情報を取得
	int subtotal = 
			(int)request.getAttribute("subtotal");
	String ImagePath = 
		(String)request.getAttribute("ImagePath");
	//リダイレクト元の保存
	String redirectSource = "cart";
	session.setAttribute("redirectSource",redirectSource);

%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>どこつぶ</title>
</head>
<body align="center">
<h1>商品を追加しました</h1>
	<p><img src="<%= ImagePath %>" width="320" height="320"> </P>
	<p>小計：<%= subtotal%></p>
<form action="Main" method="post">
		<input type="submit" value="カート画面に進む">
	</form>
<a href="JangleJP.jsp">買い物を続ける</a><br>
</body>
</html>