<%@ page contentType="text/html; charset=utf-8" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui" %>
      <%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
        <%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
          <% request.setAttribute("contextRoot", request.getContextPath() !=null ? request.getContextPath() : "" ); %>

            <!DOCTYPE html>
            <html lang="en">

            <head>
              <meta charset="UTF-8">
              <meta name="viewport" content="width=device-width, initial-scale=1.0">
              <!-- Inter 폰트 -->
              <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
                rel="stylesheet">
              <link rel="stylesheet" href="${contextRoot}/resources/ncoa/css/intro.css" type="text/css" />
  			  <title>육군부사관학교 교육정보종합시스템</title>
              <style>
                body {
                  margin: 0;
                  background-image: url("/resources/ncoa/images/introPageImg.png");
                  /* 이미지 경로 */

                }
              </style>
            </head>

            <body>
              <div class="mainLogo">
                <img src="${contextRoot}/resources/ncoa/images/logo.svg" alt="">
              </div>
              <div class="infoIcon">
                <img src="${contextRoot}/resources/ncoa/images/introInfoIcon.svg" alt="">
                <div class="infoIconText">
                  <div>
                    <p>최적화해상도 : 1920 x 1080</p>
                    <p>시스템 이용문의 : 교무과</p>
                  </div>
                  <p>본 사이트는 크롬, Explorer 11에 최적화 되어 있으며 Explorer 9이하 버전에는 정상 작동이 되지않습니다.</p>
                </div>
              </div>
              <div class="mainInfoText">
                <p>Army Cadet Military School</p>
                <h2>대한민국을 넘어 세계를 변화시킬 21세기 리더</h2>
              </div>

              <div class="userBtnWrap">
                <div class="TraineeMain">
                  <p>후보생/교육생</p>
                  <button onClick="location.href='/login.do';">로그인 <img src="${contextRoot}/resources/ncoa/images/introLinkicon.svg" alt=""></button>
                </div>
                <div class="userMain">
                  <p>일반사용자</p>
                  <button onClick="location.href='/login.do';">로그인 <img src="${contextRoot}/resources/ncoa/images/introLinkicon.svg" alt=""></button>
                </div>
              </div>
              <script>
                document.addEventListener('DOMContentLoaded', function () {
                  const infoIcon = document.querySelector('.infoIcon');
                  const img = infoIcon.querySelector('img');
                  const textBox = infoIcon.querySelector('.infoIconText');

                  img.addEventListener('mouseenter', function () {
                    textBox.style.display = 'block';
                  });

                  img.addEventListener('mouseleave', function () {
                    textBox.style.display = 'none';
                  });
                });
              </script>
            </body>

            </html>