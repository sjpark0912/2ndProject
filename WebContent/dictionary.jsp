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
<%HttpSession session_user = request.getSession();
  memberDTO user = (memberDTO)session_user.getAttribute("user");%>
  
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
	                  		<li><a href="memory.jsp" method="post" enctype="multipart/form-data"><span>연결고리</span></a></li>
		                    <li><a href="dictionary.jsp"><span>감정사전</span></a></li>
		                </ul>
		       	    </nav>
	       	    </div>
	       </div>
        </div>
        
        <!-- 섹션 02 단어사전 설문조사 -->
   	    <div id="main">
   	    
   	    	<div class="ditionary">
   	    		<div class="dictionary-title">
   	 				감정사전 구축에 참여하세요!
   	    		</div>

               
               <div class="dictionary-list">
                	<form action="" method="" enctype="">
						<table>
							<tr>
								<td></td>
								<td></td>
								<td>기쁨</td>
								<td>분노</td>
								<td>슬픔</td>
								<td>걱정</td>
							</tr>
							<%String[] array={"감사", "그래프", "값", "걱정", "발표", "뭐", "고민", "아", "사진", "데이터", "분", "셋"};%>
							<%for(int i=0; i<12; i++) {%>
								<tr>
									<%for(int j=0; j<1; j++) {%>
										<td>
											<%=i+1 %>
										</td>
									<%} %>									
									<%for(int j=1; j<2; j++) {%>
										<td>
											<%=array[i] %>
										</td>
									<%} %>
									<%for(int j=2; j<6; j++) {%>
										<td>
											<input type="radio" name==<%=i%>>
										</td>
									<%} %>
								</tr>
							<%} %>
						</table>
                    </form>               
            </div>
            <form action="DataMemory">
            <input type="submit" style="display: none;" id="back">
            </form>
            <div class="dictionary-save-bnt" onclick="onclick=document.all.back.click()">
            <p>저장하기</p></div>
   	    </div>
    </div>
    
            <!-- 섹션 03 footer -->
        <div id="footer" style="height: 43px; margin-top: 106px;">
            <div class="footer-box">
                <span>Made by</span>
                <span>LAB 병아리</span>  
            </div>
        </div>
	</div>

</body>
</html>