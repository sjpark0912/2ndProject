<%@page import="conn.model.dataDTO"%>
<%@page import="conn.model.memberDTO"%>
<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>감정의 온도</title>
<link rel="stylesheet" href="css/totalStyle.css" type="text/css">
</head>
<body>
	<%
	String one = request.getParameter("1relation");
	String two = request.getParameter("2relation");
	String three = request.getParameter("3relation");
	String four = request.getParameter("4relation");
	String five = request.getParameter("5relation");
	%>
	<!-- 전체 contain -->
	<div id="contain">

		<!-- 섹션 01 로고/메뉴 -->
		<div id="header">
			<div class="top">
				<ul>
					<li><a href="LogoutService"><span data-hover="로그아웃">로그아웃</span></a></li>
				</ul>
			</div>
			<div class="menu">
				<div class="menu-box">
					<div class="logo">
						<a href="home.jsp"><img src="img/logo.png"></a>
					</div>
					<nav class="navbar">
						<ul>
							<li><a href="data.jsp"><span>온도계</span></a></li>
							<li><a href="memory.jsp"
								method="post" enctype="multipart/form-data"><span>연결고리</span></a></li>
							<li><a href="dictionary.jsp"><span>감정사전</span></a></li>
						</ul>
					</nav>
				</div>
			</div>
		</div>

		<!-- 섹션 02 관계도 -->
		<div id="main">

			<div class="relation">
				<div class="relation-title">나의 감정관계도</div>
				<div class="relation-form">
					<form action="http://118.40.82.69:9000/timefile">
						<input type="submit" value="확인하기" style="display: none;"
							name="relation-btn" id="relation">
					</form>
				</div>
				<div style="margin-bottom: 45px;" onclick="onclick=document.all.relation.click()">
					<p>확인하기</p>
				</div>
			</div>

			<!-- 관계도 -->
			<div class="result02">
				<div class="relationship">
					<%if(one!=null){ %>
					<iframe	src="graph\bubble.jsp?one=<%=one%>&two=<%=two%>&three=<%=three%>&four=<%=four%>&five=<%=five%>"></iframe>
					<%}else{ %>					
					<iframe	src="graph\bubble.jsp?&one=0&two=0&three=0&four=0&five=0"></iframe>
					<%} %>
				</div>
			</div>
		</div>
		<!-- 섹션 03 footer -->
		<div id="footer" style="height: 43px;">
			<span>Made by</span> <span>LAB 병아리</span>
		</div>
	</div>
	<!-- 전체 contain 끝 -->
	</div>
</body>
</html>