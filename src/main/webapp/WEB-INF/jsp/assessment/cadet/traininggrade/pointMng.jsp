<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" />
</c:set>

<!-- 공개 모달 -->
<jsp:include page="./popup/objectionTaskManage2.jsp" />

<div class="page-content gap-2" id="assessmentPointMng"
	style="padding: 0.25rem 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i
						class="bx bx-home-alt"></i></li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm1}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm2}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm3}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm}</li>
				</ol>
			</nav>
		</div>
	</div>
	<!--end breadcrumb-->

	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div
						class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
							</select>
							<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchGwamok">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" placeholder="과목타이틀" title="과목타이틀" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
						<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
					</div>
					<!--<div class="d-flex flex-row col-4 flex-fill gap-2">
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchGwamok">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" placeholder="과목타이틀" title="과목타이틀" readonly disabled tabindex="-1">
						</div>
					</div>-->
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect01">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
				  <div class="row align-items-center p-0 m-0 gap-0" style="padding:0; margin:0;">
 					 <div class="d-flex justify-content-between align-items-center w-100">
				
				    <!-- 상벌점 + 배점 + 등급 셀렉트 -->
					<div class="d-flex align-items-center gap-2 mb-2">
					  <label class="d-flex align-items-center mb-0">
					    상벌점 관리 
					    <input type="number" class="form-control form-control-sm ms-2 me-2" name="s_gijun_jeosu" id="s_gijun_jeosu" style="width: 80px;" value ="0"> 
					  </label>
					
					</div>
					
					<!-- 버튼 오른쪽 정렬 -->
					<div class="d-flex justify-content-end align-items-center gap-2 mb-2">
					  	
					  	<div hidden>상벌점등급 <select class="form-select form-select-sm" name="s_jechulGb" id="s_jechulGb" title="상벌점 등급" style="width: 150px;"></select>  </div>
						
					  <button type="button" class="btn btn-sm btn-outline-primary" id="btnInsert"><i class="bx bx-search"></i> 일괄적용</button>
					  <button type="button" class="btn btn-sm btn-outline-primary" id="btnOpen"><i class="bx bx-search"></i> 성적공개</button>
					  <button type="button" class="btn btn-sm btn-outline-primary" id="btnCancel"><i class="bx bx-search"></i> 성적공개취소</button>
					  <button type="button" class="btn btn-sm btn-outline-primary" id="btnCreate"><i class="bx bx-search"></i> 성적집계</button>
					  <button type="button" class="btn btn-sm btn-outline-primary" id="btnSave"><i class="bx bx-search"></i> 저장</button>
					  <button type="button" class="btn btn-sm btn-outline-primary" id="btnJechul"><i class="bx bx-search"></i> 평가실제출</button>
					</div>

				    </div>
				  </div>
				
				  <!-- 그리드 -->
				  <div class="row align-items-center mb-0">
				    <div class="col-sm-12 d-flex" id="assessmentPointMng-myContainer01">
				      <div id="assessmentPointMng-myGrid01" class="slick-container alpine-theme"></div>
				    </div>
				  </div>
			</div>
				
				<!-- 그리드와 동기화할 폼 영역 -->
			<div class="col-sm-12">
				<div class="row" id="detailArea">
						<div class="row" style="padding-right: 0px; padding-bottom: 0px;">
							<form class="col-sm-12" name="detailForm" id="detailForm" style="padding-right: 0px;">
								<input type="hidden" name="id" id="id" />
								<input type="hidden" name="stat" id="stat" />
								<!-- SQL 모든 컬럼 존재해야 함 -->
								<input type="hidden" name="daeCd" id="daeCd" />
								<input type="hidden" name="soCd" id="soCd" />
								
								<!-- 그리드 수정 가능하여 양방향 동기화되어야 하는 경우 table onClick 이벤트에 그리드 변경사항 반영하는 스크립트 추가해야 함 -->
								<table class="table table-bordered border-secondary-subtle text-center align-middle" onClick="assessmentPointMng.grid01.getEditController().commitCurrentEdit();">
									<tr>
										<td class="table-primary" colspan="3">S등급</td>
										<td class="table-primary" colspan="3">A등급</td>
										<td class="table-primary" colspan="3">B등급</td>
										<td class="table-primary" colspan="3">C등급</td>
									</tr>
									<tr>
										<td class="table-primary" colspan="1">인원비율</td>
										<td class="table-primary" colspan="1">기준인원</td>
										<td class="table-primary" colspan="1">입력인원</td>
										<td class="table-primary" colspan="1">인원비율</td>
										<td class="table-primary" colspan="1">기준인원</td>
										<td class="table-primary" colspan="1">입력인원</td>
										<td class="table-primary" colspan="1">인원비율</td>
										<td class="table-primary" colspan="1">기준인원</td>
										<td class="table-primary" colspan="1">입력인원</td>
										<td class="table-primary" colspan="1">인원비율</td>
										<td class="table-primary" colspan="1">기준인원</td>
										<td class="table-primary" colspan="1">입력인원</td>
									</tr>
									<tr>
										<td>
											<input class="form-control form-control-sm" name="sBiyul" id="sBiyul" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="sGijun" id="sGijun" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="sInwon" id="sInwon" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="aBiyul" id="aBiyul" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="aGijun" id="aGijun" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="aInwon" id="aInwon" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="bBiyul" id="bBiyul" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="bGijun" id="bGijun" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="bInwon" id="bInwon" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="cBiyul" id="cBiyul" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="cGijun" id="cGijun" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
										<td>
											<input class="form-control form-control-sm" name="cInwon" id="cInwon" readonly onChange="assessmentPointMng.formDataToGrid();" />
										</td>
									</tr>
								</table>
							</form>
						</div>
					</div>
				</div>
			  
			  
				<div class="row align-items-center mb-2">
					<div class="col-sm-6 d-flex">
						<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						<div class="ms-1">상벌점내역</div>
					</div>
				</div>
				<div class="col-sm-12">
						<div class="row align-items-center mb-0">
						    <div class="col-sm-12 d-flex" id="assessmentPointMng-myContainer03">
						      <div id="assessmentPointMng-myGrid03" class="slick-container alpine-theme"></div>
						    </div>
						</div>
				</div>

			   </div>
			   
			</div>
		</div>
	</div>



<script>	
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentPointMng.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분 
	$('#assessmentPointMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentPointMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentPointMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentPointMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	// 훈련구분
    $('#assessmentPointMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#assessmentPointMng').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#assessmentPointMng').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
	
 // 훈련구분
    $('#assessmentPointMng').find('#s_jechulGb').setCommonCodeList({
	     daeCd       : 'AA230'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "상벌점등급 선택"
	});
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentPointMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 사용자 검색 버튼
	$('#assessmentPointMng').find("#s_btnSearchUser").on("click", function(e) {
		// 사용자검색 실행
		assessmentPointMng.searchUser();
	});
	$('#assessmentPointMng').find("#s_btnSearchGwamok").on("click", function(e) {
		// 사용자검색 실행
		console.log("dasu");
		assessmentPointMng.searchSubject();
	});
	$('#assessmentPointMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentPointMng').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentPointMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentPointMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentPointMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentPointMng').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentPointMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentPointMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#assessmentPointMng').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#assessmentPointMng').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#assessmentPointMng').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	// 조회 
	$('#assessmentPointMng').find("#btnSelect01").on("click", function() {
		assessmentPointMng.selectList01();
		assessmentPointMng.selectList02();
		//assessmentPointMng.selectList03();
	});
	$('#assessmentPointMng').find("#btnOpen").on("click", function() {
		assessmentPointMng.selectOpen();
	});
	$('#assessmentPointMng').find("#btnCreate").on("click", function() {
		assessmentPointMng.selectCreate();
	});
	$('#assessmentPointMng').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) assessmentPointMng.searchCadet();
	});
	$('#assessmentPointMng').find("#btnInsert").on("click", function() {
		assessmentPointMng.rowApply01();
	});
	$('#assessmentPointMng').find("#btnSave").on("click", function() {
		assessmentPointMng.dataSave02();
	});
	$('#assessmentPointMng').find("#btnCancel").on("click", function() {
		assessmentPointMng.cancelSave();
	});
	$('#assessmentPointMng').find("#btnJechul").on("click", function() {
		assessmentPointMng.dataJechul();
	});
});
//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentPointMng = {
		menuInfo : null,
		resizer01 : null,
		resizer02 : null,
		resizer03 : null,
		grid01 : null,
		grid02 : null,
		grid03 : null,
		dataView01 : null,
		dataView02 : null,
		dataView03 : null,
		data01 : {},
		data02 : {},
		data03 : {},
		columns01 : [],
		columns02 : [],
		columns03 : [],
		options01 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		options02 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		options03 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight * 2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
			createPreHeaderPanel: true,	
		},
		
		// 그리드 SelectBox 목록 저장할 변수
		gajeomCdList : [],
		rankHwanSanList : [],
		// 체크박스 행 선택기 할당 변수
		checkboxSelector01 : null,
		
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = assessmentPointMng.grid03.getHeader();
		    var headerColumnWidthDiff = assessmentPointMng.grid03.getHeaderColumnWidthDiff();
		    const columns = assessmentPointMng.grid03.getColumns();

			var preHeaderPanelElm = assessmentPointMng.grid03.getPreHeaderPanel();
		    preHeaderPanelElm.innerHTML = "";
		    preHeaderPanelElm.className = "slick-header-columns";
		    preHeaderPanelElm.style.left = "-1000px";
		    preHeaderPanelElm.style.width = `${assessmentPointMng.grid03.getHeadersWidth()}px`;
		    preHeaderPanelElm.parentElement.classList.add("slick-header");
		    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
		    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
		    
		    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

		    for (var i = 0; i < columns.length; i++) {
		    	m = columns[i];
		    	
		    	if ($("#assessmentPointMng").find("#" + m.id + "_colspan")[0]) {
		    		header.removeChild($("#assessmentPointMng").find("#" + m.id + "_colspan")[0]);
		    	}
		    	
	    		if (m) {
	        		if (lastColumnGroup === m.columnGroup && i>0) {
	          			widthTotal += m.width;
	          			headerElm.style.width = `\${widthTotal - headerColumnWidthDiff}px`;
	        		} else {
	            		widthTotal = m.width;
			            headerElm = document.createElement("div");
			            headerElm.className = "slick-group-header-span slick-group-header-cell slick-header-column";
			            headerElm.style.width = `\${m.width - headerColumnWidthDiff}px`;
			            headerElm.dataset.group = m.columnGroup || "";
		
			            const spanElm = document.createElement("span");
			            spanElm.className = "slick-column-name";
			            spanElm.textContent = m.columnGroupText || "";
			            headerElm.appendChild(spanElm);
			            if (spanElm.textContent == "") headerElm.classList.remove("slick-group-header-span");
			            preHeaderPanelElm.appendChild(headerElm);
			        }
			        
	        		// 헤더 Merge 처리 시작
			        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
			        	// 병합 대상 첫번째 컬럼 정보
			        	var info = {"id": m.id, "left": $("#"+ assessmentPointMng.grid03.getHeaderColumn(m.id).id).position().left};
			        	mergeStartInfo.push(info);
			        }
			        
			        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
			        	var mergeCol = headerElm.cloneNode(true);
			        	mergeCol.id = m.id + "_colspan";
			        	//mergeCol.classList.remove("slick-group-header-span");
			        	mergeCol.style.position = "absolute";
			        	//mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
			        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
			        	header.appendChild(mergeCol);
			        }
			        
			        if (m.headerColspan) {
			        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
			        	$("#"+ assessmentPointMng.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
			        	$("#"+ assessmentPointMng.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
			        }
			        // 헤더 Merge 처리 끝		        

			        lastColumnGroup = m.columnGroup;
	    		}
	    	}
		},
		
		initGridAll : function() {
			assessmentPointMng.initGrid01();
			//assessmentPointMng.initGrid02();
			//assessmentPointMng.initGrid03();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (assessmentPointMng.dataView01) assessmentPointMng.dataView01.destroy();
			if (assessmentPointMng.grid01) assessmentPointMng.grid01.destroy();

			assessmentPointMng.columns01 = [
				{id: "no"				,name: "No." 	,field: "no"					,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gyobeon"			,name: "교번"		,field: "gyobeon"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sagwanNo"			,name: "후보생번호",field: "sagwanNo"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "kname"			,name: "성명" 	,field: "kname"					,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "hakgundanNm"		,name: "학군단"	,field: "hakgundanNm"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "ipgyoSangtaeNm"	,name: "입교상태"	,field: "ipgyoSangtaeNm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "jeomsuS"			,name: "상점"		,field: "jeomsuS"				,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "총계"	,columnGroupText: "총계"	,headerColspan: true},
			  	{id: "jeomsuB"			,name: "벌점"		,field: "jeomsuB"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "총계"	,columnGroupText: "총계"	,headerColspan: true},
			  	{id: "jeomsuSum"		,name: "소계" 	,field: "jeomsuSum"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false  ,columnGroup: "총계"	,columnGroupText: "총계"	,headerColspan: true},
			  	{id: "rankNo"			,name: "서열"		,field: "rankNo"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sayongYn"			,name: ""		,field: "sayongYn"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
			  	{id: "hwansanRank"		,name: "등급"		,field: "hwansanRank"			,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "hwansanJeomsu"	,name: "최종점수"	,field: "hwansanJeomsu"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "bigo"				,name: "비고"		,field: "bigo"					,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "hwakinYnNm"		,name: "성적확인" 	,field: "hwakinYnNm"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false  ,columnGroup: "성적확인"	,columnGroupText: "성적확인"	,headerColspan: true},
			  	{id: "hwakinDt"			,name: "확인일자"	,field: "hwakinDt"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "성적확인"	,columnGroupText: "성적확인"	,headerColspan: true},
			  	{id: "jeongjeongGbNm"	,name: "정정구분"	,field: "jeongjeongGbNm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "성적확인"	,columnGroupText: "성적확인"	,headerColspan: true},
			  	{id: "sincheongSayu"	,name: "이의제기사유",field: "sincheongSayu"		,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "성적확인"	,columnGroupText: "성적확인"	,headerColspan: true},
			  	{id: "jeongjeongNaeyong",name: "이의신청결과",field: "jeongjeongNaeyong"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "성적확인"	,columnGroupText: "성적확인"	,headerColspan: true},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentPointMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentPointMng.grid01 = new Slick.Grid("#assessmentPointMng-myGrid01", assessmentPointMng.dataView01, assessmentPointMng.columns01, assessmentPointMng.options01);
			assessmentPointMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

			assessmentPointMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#assessmentPointMng-myContainer01', // DOM element selector, can be an ID or a class name

		        // optionally define some padding and dimensions
		        rightPadding: 0,    // defaults to 0
		        bottomPadding: 30,  // defaults to 20
		        minHeight: 180,     // defaults to 180
		        minWidth: 300,      // defaults to 300

		        // you can also add some max values (none by default)
		        // maxHeight: 1000
		        // maxWidth: 2000
		    }
		    // the 2nd argument is an object and is optional
		    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
		    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
		    // { height: 300 }
		  	);
			assessmentPointMng.grid01.registerPlugin(assessmentPointMng.resizer01);
		  	
			// 총 건수 초기화
		    $('#assessmentPointMng').find('#rowCnt01').text("총 0 건");
		    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentPointMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentPointMng.grid01.updateRowCount();
				assessmentPointMng.grid01.render();
				
				// 총 건수 표시
				$('#assessmentPointMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});
			
			assessmentPointMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				assessmentPointMng.grid01.invalidateRows(args.rows);
				assessmentPointMng.grid01.render();
			});
			
			assessmentPointMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentPointMng.dataView01.sort(comparer, args.sortAsc);
			});

			assessmentPointMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentPointMng.dataView01.items[args.row].stat = "U";
			});
			
			assessmentPointMng.grid01.onClick.subscribe(function (e, args) {
			});
			
			assessmentPointMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentPointMng.dataView01.getItem(args.rows[0]);
				assessmentPointMng.selectFormList(item);
				setTimeout(function() {
					//assessmentPointMng.selectList02(item);
				}, 100);
				assessmentPointMng.selectRankValueList01(item);
				assessmentPointMng.selectList03(item);
			});
		},
		
		initGrid03 : function() {
			if (assessmentPointMng.dataView03) assessmentPointMng.dataView03.destroy();
			if (assessmentPointMng.grid03) assessmentPointMng.grid03.destroy();

			assessmentPointMng.columns03 = [
			  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sDt"			,name: "일자"			,field: "sDt"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false  ,columnGroup: "상"	,columnGroupText: "상"	,headerColspan: true},
			  	{id: "sBunryuNm"	,name: "분류"			,field: "sBunryuNm"		,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false  ,columnGroup: "상"	,columnGroupText: "상"	,headerColspan: true},
			  	{id: "sNm"			,name: "내용"			,field: "sNm"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "상"	,columnGroupText: "상"	,headerColspan: true},
			  	{id: "sJeomsu"		,name: "점수"			,field: "sJeomsu"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "상"	,columnGroupText: "상"	,headerColspan: true},
			  	{id: "bDt"			,name: "일자"			,field: "bDt"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "벌"	,columnGroupText: "벌"	,headerColspan: true},
			  	{id: "bBunryuNm"	,name: "분류"			,field: "bBunryuNm"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "벌"	,columnGroupText: "벌"	,headerColspan: true},
			  	{id: "bNm"			,name: "내용"			,field: "bNm"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "벌"	,columnGroupText: "벌"	,headerColspan: true},
			  	{id: "bJeomsu"		,name: "점수"			,field: "bJeomsu"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false  ,columnGroup: "벌"	,columnGroupText: "벌"	,headerColspan: true},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentPointMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentPointMng.grid03 = new Slick.Grid("#assessmentPointMng-myGrid03", assessmentPointMng.dataView03, assessmentPointMng.columns03, assessmentPointMng.options03);
			assessmentPointMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

			assessmentPointMng.resizer03 = new Slick.Plugins.Resizer({
			 	container: '#assessmentPointMng-myContainer03', // DOM element selector, can be an ID or a class name
			
			     // optionally define some padding and dimensions
			     rightPadding: 0,    // defaults to 0
			     bottomPadding: 30,  // defaults to 20
			     minHeight: 100,     // defaults to 180
			     minWidth: 300,      // defaults to 300
			
			     // you can also add some max values (none by default)
			     // maxHeight: 1000
			     // maxWidth: 2000
			 }
			 // the 2nd argument is an object and is optional
			 // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
			 // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
			 // { height: 300 }
			);
			assessmentPointMng.grid03.registerPlugin(assessmentPointMng.resizer03);
			
			// 총 건수 초기화
		    //$('#assessmentPointMng').find('#rowCnt02').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentPointMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentPointMng.grid03.updateRowCount();
				assessmentPointMng.grid03.render();
				
				// 총 건수 표시
				//$('#assessmentPointMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			assessmentPointMng.grid03.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentPointMng.dataView02.sort(comparer, args.sortAsc);
			});
			
			if (assessmentPointMng.createHeaderRow01) assessmentPointMng.createHeaderRow01();	
			    
			 // 헤더 grouping 관련 다시 그리기
				assessmentPointMng.grid03.onRendered.subscribe(function (e, args) {
					assessmentPointMng.createHeaderRow01();
				});
				
		}, 
		
		
		
		//---------------------------------------------------
		// 리스트 조회 
		//---------------------------------------------------
		selectList01 : function() {
			return new Promise((resolve, reject) => {
				// 훈련차수
				if ($('#assessmentPointMng').find('#s_hunryeonChasu').val() == null || $('#assessmentPointMng').find('#s_hunryeonChasu').val() == 0) {
					warningModal.show("확인", "훈련차수를 선택하세요.");
					return;
				}
				if ($('#assessmentPointMng').find('#s_jungdaeGb').val() == null || $('#assessmentPointMng').find('#s_jungdaeGb').val() == 0) {
					warningModal.show("확인", "중대를 선택하세요.");
					return;
				}
				if ($('#assessmentPointMng').find('#s_gwamokCd').val() == null || $('#assessmentPointMng').find('#s_gwamokCd').val() == 0) {
					warningModal.show("확인", "과목을 선택하세요.");
					return;
				}
				var ajaxOption = {
						url : contextRoot + "/assessment/cadet/traininggrade/pointMng/selectSubjectList.do",
						data : {
							s_year			: $('#assessmentPointMng').find("#s_year").val(),
							s_gwajeongGb	: $('#assessmentPointMng').find("#s_gwajeongGb").val(),
							s_hunryeonChasu	: $('#assessmentPointMng').find("#s_hunryeonChasu").val(),
							s_gwamokCd		: $('#assessmentPointMng').find("#s_gwamokCd").val(),
							s_jungdaeGb		: $('#assessmentPointMng').find("#s_jungdaeGb").val(),
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",
						},
						success : assessmentPointMng.selectListCallback01
					};
					ajaxRequest(ajaxOption);
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentPointMng.initGrid01();
			
			assessmentPointMng.data01 = resultList;
			console.log("resultList2 : ",resultList);
			// stat, id, No. 설정
			for (var i = 0; i < assessmentPointMng.data01.length; i++){
				assessmentPointMng.data01[i].stat 	= "R";
				assessmentPointMng.data01[i].id 	= "id_" + i;
				assessmentPointMng.data01[i].no 	= i + 1;
				assessmentPointMng.data01[i].sort 	= (assessmentPointMng.data01[i].sort) ? assessmentPointMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				assessmentPointMng.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			assessmentPointMng.dataView01.beginUpdate();
			assessmentPointMng.dataView01.setItems(assessmentPointMng.data01);
			assessmentPointMng.dataView01.endUpdate();
			
			assessmentPointMng.grid01.setFocus();
			assessmentPointMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			assessmentPointMng.grid01.setActiveCell(0, 0);
		},
		
		selectList02 : function() {
			//console.log(item, "item ///")
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/traininggrade/pointMng/selectFormInwon.do",
					data : {
						s_year			: $('#assessmentPointMng').find("#s_year").val(),
						s_gwajeongGb	: $('#assessmentPointMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#assessmentPointMng').find("#s_hunryeonChasu").val(),
						s_gwamokCd		: $('#assessmentPointMng').find("#s_gwamokCd").val(),
						s_jungdaeGb		: $('#assessmentPointMng').find("#s_jungdaeGb").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : assessmentPointMng.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			 console.log("####11", resultList);
				
			 if (!resultList || resultList.length === 0) return;

			    const data = resultList[0]; // 결과 1건 가정

			    // resultList에 들어온 값을 detailForm에 자동 매핑
			    const form = document.getElementById("detailForm");
			    if (!form) return;

			    // form 안의 모든 input 요소 반복
			    Array.from(form.elements).forEach(input => {
			        const name = input.name;
			        if (name && data.hasOwnProperty(name)) {
			            input.value = data[name] ?? ""; // null/undefined 방지
			        }
			    });
		},
		
		selectFormList : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectFormData.do",
					data : item,
					success : assessmentPointMng.selectFormListCallback
				};
				ajaxRequest(ajaxOption);
		},
		selectFormListCallback : function(responseData, resultList) {
			console.log("resultList : ",resultList[0]);
			const form = $('#assessmentPointMng').find('#detailForm');
			const item = resultList[0];

			// input/textarea 값 세팅
			form.find('#nyeondo').val(item.nyeondo);
			form.find('#gwajeongGb').val(item.gwajeongGb);
			form.find('#chasu').val(item.chasu);
			form.find('#gwamokCd').val(item.gwamokCd);
			form.find('#gwajeCd').val(item.gwajeCd);
			form.find('#sebugwajeCd').val(item.sebuGwajeCd);
			form.find('#pyeonggaNaeyong').val(item.pyeonggaNaeyong || '');
			form.find('#baejeom').val(item.baejeom || '');
			form.find('#gamjeomTypeNm').val(item.gamjeomTypeNm || '');
			form.find('#jungdaeCd').val(item.jungdaeCd || '');
			// select box 설정 
			form.find('#pyeonggaGb').val(item.pyeonggaGb);
			form.find('#inputMethod').val(item.inputMethod);
			form.find('#pyeonggaMethod').val(item.pyeonggaMethod);

			// 체크박스 세팅 - 과제특성
			form.find("input[name='gwajeTeukseong']").each(function() {
				$(this).prop('checked', $(this).val() === item.gwajeTeukseong);
			});

			// 체크박스 세팅 - 가감점사용
			form.find("input[name='gamjeomYn']").each(function() {
				$(this).prop('checked', $(this).val() === item.gamjeomYn);
			});
			//$("#assessmentRegisterTaskInstructor").find("input[name='panjeongMethod'][value='" + resultList[0].panjeongMethod + "']").prop("checked", true);
			//$("#assessmentRegisterTaskInstructor").find("#gijunBiyul").val(resultList[0].gijunBiyul);
		},
		
		selectList03 : function(item) {
			// 변경사항 반영
			assessmentPointMng.grid01.getEditController().commitCurrentEdit();
			
			console.log("item : ",item);
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/traininggrade/pointMng/selectSubjectList3.do",
					data : {
						item
						},
					success : assessmentPointMng.selectListCallback03
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback03 : function(responseData, resultList) {
			
			var activeRow01 = assessmentPointMng.grid01.activeRow;
			
			const item = assessmentPointMng.grid01.data.items[activeRow01]
			
			//assessmentPointMng.selectRankValueList02(item);
			
			// 그리드 초기화 
			assessmentPointMng.initGrid03();
			
			assessmentPointMng.data03 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < assessmentPointMng.data03.length; i++){
				assessmentPointMng.data03[i].stat 	= "R";
				assessmentPointMng.data03[i].id 		= "id_" + i;
				assessmentPointMng.data03[i].no 		= i + 1;
				assessmentPointMng.data03[i].sort 	= (assessmentPointMng.data03[i].sort) ? assessmentPointMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentPointMng.dataView03.beginUpdate();
			assessmentPointMng.dataView03.setItems(assessmentPointMng.data03);
			assessmentPointMng.dataView03.endUpdate();
			
			assessmentPointMng.grid03.setFocus();
			assessmentPointMng.grid03.invalidate();
			
			// 첫번째 Row 선택
			//assessmentInstructorMng.grid02.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// Data 저장
		//---------------------------------------------------
		dataSave02 : function() {
			// 변경사항 반영
			assessmentPointMng.grid01.getEditController().commitCurrentEdit();
			var data01 = [];
			if (!assessmentPointMng.checkValid01(data01)) return;
			
			if (data01.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}

			confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				(async function() {
					try {
	                    var result = await $.ajax({
	                    	url : contextRoot + "/assessment/cadet/traininggrade/pointMng/saveJeomsu.do",
	                        data : {"dataList": JSON.stringify(data01)},
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await assessmentPointMng.saveCallback01(result);
	                } catch (error) {
	                    console.error("저장 실패:", error);
	                    //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	                }
				})();
			});
		},
		saveCallback01 : async function(responseData) {
			var activeRow01 = assessmentPointMng.grid01.activeRow;
			
			//const item = assessmentPointMng.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	await assessmentPointMng.selectList03(item);
		        } else {
		            //await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		
		
		//---------------------------------------------------
		// Data 삭제
		//---------------------------------------------------
		cancelSave : function() {
			
			// 변경사항 반영
			assessmentPointMng.grid01.getEditController().commitCurrentEdit();
			var data = [];
			var items = assessmentPointMng.grid01.data.items;
			var s_jungdaeGb = $('#assessmentPointMng').find("#s_jungdaeGb").val();
			//var selctedIdx = assessmentPointMng.grid01.getSelectedRows();
			//const selectedCount = selctedIdx.length;
			
			if (assessmentPointMng.grid01.data.items.length == 0) {
				warningModal.show("확인", "삭제 할 내역이 없습니다.");
			} else {
				const message = "상벌점 공개내역을 취소하시겠습니까?";
				confirmModal.show("확인", message);
		        $("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	(async function() {
						try {
		                    var result = await $.ajax({
		                    	url : contextRoot + "/assessment/cadet/traininggrade/pointMng/deleteJechul.do",
		                        data : {
		                        	s_year			: $('#assessmentPointMng').find("#s_year").val(),
									s_gwajeongGb	: $('#assessmentPointMng').find("#s_gwajeongGb").val(),
									s_hunryeonChasu	: $('#assessmentPointMng').find("#s_hunryeonChasu").val(),
									s_gwamokCd		: $('#assessmentPointMng').find("#s_gwamokCd").val(),
									s_jungdaeGb		: $('#assessmentPointMng').find("#s_jungdaeGb").val(),
									adminYn			: "${LoginUserVO.assessmentAdminYn}",
									userId			: "${LoginUserVO.userId}",
									},
		                    });
		                    await assessmentPointMng.dataDeleteCallback01(result);
		                } catch (error) {
		                    //console.error("저장 실패:", error);
		                    //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		                }
					})();
		        });
		        
			}
		},
		dataDeleteCallback01 : async function(responseData) {
			//var activeRow01 = assessmentPointMng.grid01.activeRow;
			
			//const item = assessmentPointMng.grid01.data.items[activeRow01]
			try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            	//await assessmentPointMng.selectList03(item);
		        } else {
		           // await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("저장 실패:", error);
                //dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// 데이터 유효성 체크
		//---------------------------------------------------
		checkValid01 : function(data01) {
			var items = assessmentPointMng.grid01.data.items;

			for (var i = 0; i < items.length; i++) {
				assessmentPointMng.grid01.scrollRowIntoView(items.length - 1);
				assessmentPointMng.grid01.setActiveCell(items.length - 1, 0);
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					
					// 담당구분
					//if (items[i].rankCd == null || items[i].rankCd === "") {
					//warningModal.show("확인", "평가점수를 입력하세요.");
					assessmentPointMng.grid01.scrollRowIntoView(i);
					assessmentPointMng.grid01.setActiveCell(i, 1);
					//return false;
					//}
					
					data01.push(items[i]);
				}
			}
			
			return true;
		},
		
		//---------------------------------------------------
		// 셀렉트 박스 검색
		//---------------------------------------------------
		selectRankValueList01 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectRankValueList.do",
					data : item,
					success : assessmentPointMng.selectRankValueList01Callback
				};
				ajaxRequest(ajaxOption);
		},
		selectRankValueList01Callback : function(responseData, resultList) {
			const $select = $('#assessmentPointMng').find('#s_balue01');
			$select.empty();
			resultList.forEach(opt => {
				  $select.append(new Option(opt.rankNm, opt.rankCd));
				});
			
		},
		selectRankValueList02 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/grade/registerTraining/selectRankValueList.do",
					data : item,
					success : assessmentPointMng.selectRankValueList02Callback
				};
				ajaxRequest(ajaxOption);
		},
		selectRankValueList02Callback : function(responseData, resultList) {
			assessmentPointMng.rankHwanSanList = [];
			resultList.forEach(opt => {
				  assessmentPointMng.rankHwanSanList.push({
					  	name: opt.rankNm,
						code: opt.rankCd
					});
				});
			console.log("assessmentPointMng.rankHwanSanList: ",assessmentPointMng.rankHwanSanList);
			assessmentPointMng.columns03.forEach(col => {
				if (col.id === "rankHwanSan") {
					col.dataSource = assessmentPointMng.rankHwanSanList;
				}
			});

			// 컬럼 재적용
			assessmentPointMng.grid03.setColumns(assessmentPointMng.columns03);
			assessmentPointMng.grid03.invalidate();
		},
		
		//---------------------------------------------------
		// 일괄적용 
		//---------------------------------------------------
		rowApply01 : function() {
			
			
			//console.log(item, "11111111221111111");
			// 변경사항 반영
			//assessmentPointMng.grid03.getEditController().commitCurrentEdit();
			// 변경사항 반영
			assessmentPointMng.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = assessmentPointMng.grid01.activeRow;
			console.log("11111111221111111");
			const item = assessmentPointMng.grid01.data.items[activeRow01]
			console.log("11111111221111111");
			var items = assessmentPointMng.grid01.data.items;
			console.log("11111111221111111");
			var selctedIdx = assessmentPointMng.grid01.getSelectedRows();
			const selectedCount = selctedIdx.length;
			console.log("idx xxx", selectedCount);
			const s_balue = $('#assessmentPointMng').find("#s_jechulGb").val();
			const s_balueNM = $('#assessmentPointMng').find("#s_gijun_jeosu").val();
			if (assessmentPointMng.grid01.data.items.length == 0) {
				warningModal.show("확인", "조회된 자료가 없습니다.");
			}
			if (selectedCount <= 0) {
				warningModal.show("확인", "선택된 내역이 없습니다.");
			} else {
				
				const message = "선택하신 " + selectedCount + "건을 일괄 적용하시겠습니까?\n(일괄변경 후 반드시 저장버튼을 클릭하여야합니다)";
				confirmModal.show("확인", message);
				$("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	if (s_balue === "+") {
		        		vGajeomJeomsu = Math.floor(item.hwansanJeomsu * 1000) / 1000;
		        	} else if (s_balue === '-') {
		        	    vGajeomJeomsu = Math.floor(Math.abs(item.hwansanJeomsu) * 1000) / 1000 * -1;
		        	} else {
		        	    vGajeomJeomsu = 0;
		        	}
		        	for (var i = 0; i < selctedIdx.length; i++) {
						
						const idx = selctedIdx[i];  // 선택된 인덱스 값
						
						console.log("idx xxx", idx);
						if (idx >= 0 && items[idx]) {
						    items[idx].hwansanJeomsu = s_balueNM;
						    items[idx].hwansanRank = s_balue;
						    items[idx].stat = "U"; 
						    assessmentPointMng.dataView01.updateItem(items[idx].id, items[idx]);
						}
					}
		        });
		        
			}
			
		},
		rowApply01Callback : function(responseData, resultList) {
			
			console.log("1111111111111111");
			var activeRow01 = assessmentPointMng.grid01.activeRow;
			const item = assessmentPointMng.grid01.data.items[activeRow01]
			var items = assessmentPointMng.grid01.data.items;
			var selctedIdx = assessmentPointMng.grid01.getSelectedRows();
			const selectedCount = selctedIdx.length;
			//const s_balue = $('#assessmentPointMng').find("#s_balue01").val();
			const vRankJeomsu = (baejeom * resultList[0].baejeomBiyul) / 100;
			var vRankHwansan = s_balue;
			var vJeomsuChk = vRankJeomsu;
			var vHwansanJeomsu = 0;
			if (baejeom < vJeomsuChk) {
				vHwansanJeomsu = baejeom;
			} else {
				vHwansanJeomsu = vJeomsuChk;
			}
			const message = "선택하신 " + selectedCount + "건을 일괄 적용하시겠습니까?\n(일괄변경 후 반드시 저장버튼을 클릭하여야합니다)";
			confirmModal.show("확인", message);
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
	        	
	        	for (var i = 0; i < selctedIdx.length; i++) {
					
					const idx = selctedIdx[i];  // 선택된 인덱스 값
					if (idx >= 0 && items[idx]) {
					    items[idx].rankCd = s_balue;
					    items[idx].rankJeomsu = vRankJeomsu;
					    items[idx].rankHwanSan = vRankHwansan;
					    items[idx].hwansanJeomsu = vHwansanJeomsu + items[idx].gajeomJeomsu;
					    items[idx].stat = "U"; 
					    assessmentPointMng.dataView03.updateItem(items[idx].id, items[idx]);
					}
				}
	        });
		},
		
		rowApply02 : function() {
			// 변경사항 반영
			assessmentPointMng.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = assessmentPointMng.grid01.activeRow;
			const item = assessmentPointMng.grid01.data.items[activeRow01]
			var items = assessmentPointMng.grid01.data.items;
			var selctedIdx = assessmentPointMng.grid01.getSelectedRows();
			const selectedCount = selctedIdx.length;
			const s_balue = $('#assessmentPointMng').find("#s_balue02").val();
			const s_balueNM = $('#assessmentPointMng').find("#s_balue02 option:checked").text();
			var vGajeomJeomsu = 0;
			if (assessmentPointMng.grid03.data.items.length == 0) {
				warningModal.show("확인", "저장할 내역이 없습니다.");
			} else if (selectedCount <= 0) {
				warningModal.show("확인", "선택된 내역이 없습니다.");
			} else if (!s_balue || s_balue.trim() === ""){
				warningModal.show("확인", "등급을 입력하세요.");
			} else {
				
				const message = "선택하신 " + selectedCount + "건을 일괄 적용하시겠습니까?\n(일괄변경 후 반드시 저장버튼을 클릭하여야합니다)";
				confirmModal.show("확인", message);
				$("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	if (s_balue === "+") {
		        		vGajeomJeomsu = Math.floor(item.gamjeomJeomsu * 1000) / 1000;
		        	} else if (s_balue === '-') {
		        	    vGajeomJeomsu = Math.floor(Math.abs(item.gamjeomJeomsu) * 1000) / 1000 * -1;
		        	} else {
		        	    vGajeomJeomsu = 0;
		        	}
		        	for (var i = 0; i < selctedIdx.length; i++) {
						
						const idx = selctedIdx[i];  // 선택된 인덱스 값
						if (idx >= 0 && items[idx]) {
						    items[idx].gajeomCd = s_balue;
						    items[idx].gajeomJeomsu = vGajeomJeomsu;
						    items[idx].hwansanJeomsu = rankJeomsu + vGajeomJeomsu;
						    items[idx].stat = "U"; 
						    assessmentPointMng.dataView03.updateItem(items[idx].id, items[idx]);
						}
					}
		        });
			}
			
		},
		//---------------------------------------------------
		// 사용자 검색 
		//---------------------------------------------------
		searchUser : function() {
			// 사용자 입력값 있으면 사용자검색창 조회조건 설정
			
			openModalPopup('searchCadetModal');
			$("#searchCadetModal").find(".confirm").on("click", function(e) {
				if (searchCadetModal.setReturnItem()) {
					var returnItem = searchCadetModal.returnItem;
					
					// 과목 코드와 과목명 설정
					$('#assessmentPointMng').find("#s_sagwanNo").val(returnItem.hakbeon);
					$('#assessmentPointMng').find("#s_kname").val(returnItem.kname);
					closeModalPopup('searchCadetModal');
				}
			});
		},
		
		//---------------------------------------------------
		// 과목 검색
		//---------------------------------------------------
		searchSubject : function() {
			// 과목 입력값 있으면 과목검색창 조회조건 설정
			if ($('#assessmentPointMng').find('#s_gwamokCd').val().trim() != "") {
				$("#searchSubjectModal").find("#s_gwamokNm").val($('#assessmentPointMng').find('#s_gwamokCd').val().trim());
			}
			
			// 사용자검색 모달 열기
			openModalPopup("searchSubjectModal");
			
			$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
				if (!searchSubjectModal.setReturnItem()) return;
				
				$('#assessmentPointMng').find('#s_gwamokCd').val(searchSubjectModal.returnItem.gwamokCd);
				$('#assessmentPointMng').find('#s_gwamokNm').val(searchSubjectModal.returnItem.gwamokNm);
				
				closeModalPopup("searchSubjectModal");
			});
		},
		
		//---------------------------------------------------
		// 성적공개
		//---------------------------------------------------
		selectOpen: function () {
			
			 console.log("성적공개 버튼 클릭됨");
			 
				 var item = {
					    s_year:         $('#assessmentPointMng').find("#s_year").val(),
					    s_gwajeongGb:   $('#assessmentPointMng').find("#s_gwajeongGb").val(),
					    s_hunryeonChasu:$('#assessmentPointMng').find("#s_hunryeonChasu").val(),
					    s_gwamokCd:     $('#assessmentPointMng').find("#s_gwamokCd").val(),
					    s_jungdaeGb:    $('#assessmentPointMng').find("#s_jungdaeGb").val(),
					    g_type:         'SB'
				}; 
			    console.log(item, "성적공개 아이템 클릭12");
			 
			    // 모달 열기
			    openModalPopup("pointMngModal");
			    
			    pointMngModal.setParamItem(item);

			    setTimeout(() => {
			        $('#pointMngModal').modal('show'); // 강제 show
			    }, 100);
			    
		},
		
		
		
		//---------------------------------------------------
		// 성적집계
		//---------------------------------------------------
		selectCreate: function () {
			
			 var item = {
					    s_year:         $('#assessmentPointMng').find("#s_year").val(),
					    s_gwajeongGb:   $('#assessmentPointMng').find("#s_gwajeongGb").val(),
					    s_hunryeonChasu:$('#assessmentPointMng').find("#s_hunryeonChasu").val(),
					    s_gwamokCd:     $('#assessmentPointMng').find("#s_gwamokCd").val(),
					    s_jungdaeGb:    $('#assessmentPointMng').find("#s_jungdaeGb").val(),
				}; 
			 
			ajaxRequest({
				url: contextRoot + "/assessment/cadet/traininggrade/pointMng/ssaCheck.do",
				data: item,
				success: function(responseData) {
					console.log("responseDatazz", responseData);
					console.log("cnt 확인", responseData.resultList);
					const cnt = responseData.resultList?.[0] ?? 0;

					if (cnt> 0) {
						message = "이미 생성된 상벌점 내역이 있습니다.\n삭제 후 재생성하시겠습니까?";
					} else {
						message = "상벌점 내역을 집계하시겠습니까?";
					}

					confirmModal.show("확인", message);
					$("#confirmModal").find(".confirm").off("click").on("click", function () {
						const ajaxOption = {
							url: contextRoot + "/assessment/cadet/traininggrade/pointMng/fnJipgye.do",
							data: {
								...item,
								adminYn: "${LoginUserVO.assessmentAdminYn}",
								userId: "${LoginUserVO.userId}"
							},
							success: assessmentPointMng.selectCreateCallback03
						};
						ajaxRequest(ajaxOption);
					});
				}
			});
		},    
		
		selectCreateCallback03 : function(responseData, resultList) {
				console.log("resultCode:", responseData.resultCode, typeof responseData.resultCode);
				if (responseData.resultCode == "0") {
					alertModal.show("확인", responseData.resultMsg);
					// 저장 성공이므로 재조회
					//pointMngModal.selectList01();
				} else {
					dangerModal.show("확인", "이미 집계가 완료됀 성적입니다.");
				}
			
		},
		
		s_btnSearchGwamok : function() {
			// 과목 입력값 있으면 과목검색창 조회조건 설정
			if ($('#assessmentPointMng').find('#s_gwamokCd').val().trim() != "") {
				$("#searchSubjectModal").find("#s_gwamokNm").val($('#assessmentPointMng').find('#s_gwamokCd').val().trim());
			}
			
			// 사용자검색 모달 열기
			openModalPopup("searchSubjectModal");
			
			$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
				if (!searchSubjectModal.setReturnItem()) return;
				
				$('#assessmentPointMng').find('#s_gwamokCd').val(searchSubjectModal.returnItem.gwamokCd);
				$('#assessmentPointMng').find('#s_gwamokNm').val(searchSubjectModal.returnItem.gwamokNm);
				
				closeModalPopup("searchSubjectModal");
			});
		},
		
		
		//---------------------------------------------------
		// 평가실 제출
		//---------------------------------------------------
		dataJechul: function () {
			
				 var item = {
					    s_year:         $('#assessmentPointMng').find("#s_year").val(),
					    s_gwajeongGb:   $('#assessmentPointMng').find("#s_gwajeongGb").val(),
					    s_hunryeonChasu:$('#assessmentPointMng').find("#s_hunryeonChasu").val(),
					    s_gwamokCd:     $('#assessmentPointMng').find("#s_gwamokCd").val(),
					    s_jungdaeGb:    $('#assessmentPointMng').find("#s_jungdaeGb").val(),
				}; 

			    var ajaxOption = {
						url : contextRoot + "/assessment/cadet/traininggrade/pointMng/dataJechul.do",
						data : {...item,
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",},
						success : assessmentPointMng.dataJechulCallback03
					};
					ajaxRequest(ajaxOption);
		},    
		
		dataJechulCallback03 : function(responseData, resultList) {
			console.log("resultCode:", responseData.resultCode, typeof responseData.resultCode);
			if (responseData.resultCode == "-1") {
				alertModal.show("확인", responseData.resultMsg);
				// 저장 성공이므로 재조회
				//pointMngModal.selectList01();
			} else {
				dangerModal.show("확인", "이미 집계가 완료됀 성적입니다.");
			}
		},
		
		//---------------------------------------------------
		// 검색조건 : 후보생 검색
		//---------------------------------------------------
		searchCadet : function(all) {
			// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
			if ($('#assessmentPointMng').find('#s_sagwanNo').val().trim() != "" && all != "all") {
				$("#searchCadetModal").find("#s_sagwanNo").val($('#assessmentPointMng').find('#s_sagwanNo').val().trim());
			}

			// 후보생 검색 모달 열기
			openModalPopup("searchCadetModal");
			
			$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
				if (!searchCadetModal.setReturnItem()) return;
				
				$('#assessmentPointMng').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
				$('#assessmentPointMng').find('#s_kname').val(searchCadetModal.returnItem.kname);
				
				closeModalPopup("searchCadetModal");
			});
		},
		
		//---------------------------------------------------
		// 공개
		//---------------------------------------------------
		public02: async function () {
			// 변경사항 반영
			assessmentPointMng.grid01.getEditController().commitCurrentEdit();
			// 그리드01 현재 Row
			var activeRow01 = assessmentPointMng.grid01.activeRow;
			var item = assessmentPointMng.grid01.data.items[activeRow01];
			console.log("item",item);
			if (item == null || item === undefined) {
				warningModal.show("확인", "평가과목 목록이 없습니다.");
				return;
			}
		    // 모달 열면서 값 세팅
		    submitRegisterTrainingModal.setParamItem({ 
		        g_year			: item.nyeondo,
		        g_gwajeongGb	: item.gwajeongGb,
		        g_chasu			: item.chasu,
		        g_jungdaeGb		: item.jungdaeCd,
		        g_gwamokCd		: item.gwamokCd,
		        g_gwamokNm		: item.gwamokNm,
		        g_gwajeCd		: item.gwajeCd,
		        g_gwajeNm		: item.gwajeNm,
		        g_sebuGwajeCd	: item.sebuGwajeCd,
		        g_sebuGwajeNm	: item.sebuGwajeNm,
		        g_gyogwan		: item.s_userId,
		        g_adminYn		: "${LoginUserVO.assessmentAdminYn}"
		    });
		
		    await openModalPopup("submitRegisterTrainingModal");
		    
		    setTimeout(() => {
		        $('#submitRegisterTrainingModal').modal('show'); // 강제 show
		    }, 100);
		},
}
</script>
