<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<!-- 평가 과목, 과제, 세부과제 복사 모달 -->
<jsp:include page="./popup/copyRegisterTaskInstructor.jsp" />

<div class="page-content" id="assessmentRegisterTaskInstructor" style="padding: 0.25rem 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i class="bx bx-home-alt"></i></li>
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
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>								
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-4">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="assessmentRegisterTaskInstructor-myContainer01">
							<div id="assessmentRegisterTaskInstructor-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목 상세정보</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCopy02" style="white-space: nowrap;"><i class="bx bx-plus"></i> 과제 및 점검표 복사</button>
		                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02" style="white-space: nowrap;"><i class="bx bx-plus"></i> 행추가</button>
		                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02" style="white-space: nowrap;"><i class="bx bx-trash"></i> 행삭제</button>
		                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02" style="white-space: nowrap;"><i class="bx bx-save"></i> 저장</button>								
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="card mb-1 warning-message">
						  <p style="color: red;">- 판정방법이 합불제일 경우 합격기준 비율, 등급제일 경우 세부 등급기준표를 반드시 입력하여야 합니다. </p>
						  <p>- 합불제 : 평가성적에 따라서 합격, 불합격 여부를 판정</p>
						  <p>- 이수제 : 해당 과목 이수, 미이수 여부만을 판정 (배점이 없는 과목)</p>
						  <p>- 등급제 : 과목별 총 취득점수의 구간에 따라 등급과 환산점수를 부여</p>
					</div>	
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row align-items-center" id="detailArea">
						<form class="col-sm-12" name="detailForm" id="detailForm">
							<input type="hidden" name="id" id="id" />
							<input type="hidden" name="stat" id="stat" />
							<!-- SQL 모든 컬럼 존재해야 함 -->
							<input type="hidden" name="nyeondo" id="nyeondo" />
							<input type="hidden" name="gwajeongGb" id="gwajeongGb" />
							<input type="hidden" name="chasu" id="chasu" />
							<input type="hidden" name="gwamokCd" id="gwamokCd" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary">판정방법</td>
									<td class="text-start">
										<c:forEach var="item" items="${panjeongMethodList}">
										<input type="radio" class="form-check-input" name="panjeongMethod" id="panjeongMethod${item.code}" value="${item.code}" />
										<label class="form-check-label" for="panjeongMethod${item.code}">${item.name}&nbsp;&nbsp;</label>
										</c:forEach>
									</td>
									<td class="table-primary">합격기준비율</td>
									<td>
										<div class="input-group input-group-sm">
											<input type="text" class="form-control form-control-sm num-only text-center" name="gijunBiyul" id="gijunBiyul" />
											<span class="input-group-text">%</span>
										</div>
									</td>
								</tr>
							</table>
						</form>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가 등급 및 기준범위관리</div>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="row">
							<div class="col-sm-12" id="assessmentRegisterTaskInstructor-myContainer02">
								<div id="assessmentRegisterTaskInstructor-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목별 과제목록</div>
						</div>
						<div class="col-sm-5 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd03"><i class="bx bx-plus"></i>행추가</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete03"><i class="bx bx-minus"></i>행삭제</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="row">
							<div class="col-sm-12" id="assessmentRegisterTaskInstructor-myContainer03">
								<div id="assessmentRegisterTaskInstructor-myGrid03" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>

<script>
/* jshint esversion : 6 */
//==================================================
// DOMContentLoaded
//==================================================
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	assessmentRegisterTaskInstructor.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#assessmentRegisterTaskInstructor').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentRegisterTaskInstructor').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentRegisterTaskInstructor').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
 	// 훈련구분
    $('#assessmentRegisterTaskInstructor').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#assessmentRegisterTaskInstructor').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#assessmentRegisterTaskInstructor').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	assessmentRegisterTaskInstructor.panjeongMethodList = ${panjeongMethodList};	// 평가방법
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterTaskInstructor.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#assessmentRegisterTaskInstructor').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTaskInstructor').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterTaskInstructor').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTaskInstructor').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentRegisterTaskInstructor').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#assessmentRegisterTaskInstructor').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#assessmentRegisterTaskInstructor').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#assessmentRegisterTaskInstructor').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	// 조회 
	$('#assessmentRegisterTaskInstructor').find("#btnSelect01").on("click", function() {
		assessmentRegisterTaskInstructor.selectList01();
	});
	// 행추가
	$('#assessmentRegisterTaskInstructor').find("#btnAdd02").on("click", function() {
		assessmentRegisterTaskInstructor.rowAdd02();
	});
	// 복사
	$('#assessmentRegisterTaskInstructor').find("#btnCopy02").on("click", function() {
		assessmentRegisterTaskInstructor.copy01();
	});
	// 저장
	$('#assessmentRegisterTaskInstructor').find("#btnSave02").on("click", function() {
		assessmentRegisterTaskInstructor.dataSave02();
	});
	// 행삭제
	$('#assessmentRegisterTaskInstructor').find("#btnDelete02").on("click", function() {
		assessmentRegisterTaskInstructor.rowDelete02();
	});
	// 행추가
	$('#assessmentRegisterTaskInstructor').find("#btnAdd03").on("click", function() {
		assessmentRegisterTaskInstructor.rowAdd03();
	});
	// 행삭제
	$('#assessmentRegisterTaskInstructor').find("#btnDelete03").on("click", function() {
		assessmentRegisterTaskInstructor.rowDelete03();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentRegisterChecklist.selectList01();
});

var assessmentRegisterTaskInstructor = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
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
		editable: false,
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
		headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	options03 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
	},
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = assessmentRegisterTaskInstructor.grid02.getHeader();
	    var headerColumnWidthDiff = assessmentRegisterTaskInstructor.grid02.getHeaderColumnWidthDiff();
	    const columns = assessmentRegisterTaskInstructor.grid02.getColumns();

		var preHeaderPanelElm = assessmentRegisterTaskInstructor.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${assessmentRegisterTaskInstructor.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#assessmentRegisterTaskInstructor").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#assessmentRegisterTaskInstructor").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ assessmentRegisterTaskInstructor.grid02.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ assessmentRegisterTaskInstructor.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ assessmentRegisterTaskInstructor.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝		        

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentRegisterTaskInstructor.initGrid01();
		assessmentRegisterTaskInstructor.initGrid02();
		assessmentRegisterTaskInstructor.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentRegisterTaskInstructor.dataView01) assessmentRegisterTaskInstructor.dataView01.destroy();
		if (assessmentRegisterTaskInstructor.grid01) assessmentRegisterTaskInstructor.grid01.destroy();

		assessmentRegisterTaskInstructor.columns01 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false},
	    	{ id: "gwamokGbNm", name: "과목구분", field: "gwamokGbNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false},
	    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentRegisterTaskInstructor.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentRegisterTaskInstructor.grid01 = new Slick.Grid("#assessmentRegisterTaskInstructor-myGrid01", assessmentRegisterTaskInstructor.dataView01, assessmentRegisterTaskInstructor.columns01, assessmentRegisterTaskInstructor.options01);
		assessmentRegisterTaskInstructor.grid01.setSelectionModel(new Slick.RowSelectionModel());

		assessmentRegisterTaskInstructor.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentRegisterTaskInstructor-myContainer01', // DOM element selector, can be an ID or a class name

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
		assessmentRegisterTaskInstructor.grid01.registerPlugin(assessmentRegisterTaskInstructor.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentRegisterTaskInstructor').find('#rowCnt01').text("총 0 건");
	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentRegisterTaskInstructor.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentRegisterTaskInstructor.grid01.updateRowCount();
			assessmentRegisterTaskInstructor.grid01.render();
			
			// 총 건수 표시
			$('#assessmentRegisterTaskInstructor').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentRegisterTaskInstructor.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentRegisterTaskInstructor.grid01.invalidateRows(args.rows);
			assessmentRegisterTaskInstructor.grid01.render();
		});
		
		assessmentRegisterTaskInstructor.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentRegisterTaskInstructor.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentRegisterTaskInstructor.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentRegisterTaskInstructor.dataView01.items[args.row].stat = "U";
		});
		
		assessmentRegisterTaskInstructor.grid01.onClick.subscribe(function (e, args) {
		});
		
		assessmentRegisterTaskInstructor.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentRegisterTaskInstructor.dataView01.getItem(args.rows[0]);
			
	    	// 세부과제목록 조회
	    	setTimeout(function() {
	    	assessmentRegisterTaskInstructor.selectFormList(item);
	    	}, 100);
			setTimeout(function() {
				assessmentRegisterTaskInstructor.selectList02(item);
			}, 200);
			setTimeout(function() {
			assessmentRegisterTaskInstructor.selectList03(item);
			}, 300);
		});
	},
	
	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (assessmentRegisterTaskInstructor.dataView02) assessmentRegisterTaskInstructor.dataView02.destroy();
		if (assessmentRegisterTaskInstructor.grid02) assessmentRegisterTaskInstructor.grid02.destroy();

		assessmentRegisterTaskInstructor.columns02 = [
		  	{id: "no"				,name: "No."			,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "rankCd"			,name: "등급코드"			,field: "rankCd"		,minWidth: 60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "rankNm"			,name: "등급명"			,field: "rankNm"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "gijunUp"			,name: "이상"				,field: "gijunUp"		,minWidth: 60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text		,columnGroup: "점수비율(%)"	,columnGroupText: "점수비율(%)"	,headerColspan: true},
		  	{id: "gijunDown"		,name: "이하"				,field: "gijunDown"		,minWidth: 60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text		,columnGroup: "점수비율(%)"	,columnGroupText: "점수비율(%)"	,headerColspan: true},
		  	{id: "baejeomBiyul"		,name: "환산점수비율(%)"	,field: "baejeomBiyul"	,minWidth:  120	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "rankNaeyong"		,name: "등급별 평가기준"		,field: "rankNaeyong"	,minWidth:  120	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentRegisterTaskInstructor.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentRegisterTaskInstructor.grid02 = new Slick.Grid("#assessmentRegisterTaskInstructor-myGrid02", assessmentRegisterTaskInstructor.dataView02, assessmentRegisterTaskInstructor.columns02, assessmentRegisterTaskInstructor.options02);
		assessmentRegisterTaskInstructor.grid02.setSelectionModel(new Slick.RowSelectionModel());

		//var detailAreaHeight = $('#assessmentRegisterChecklist').find('#detailArea').height();
		assessmentRegisterTaskInstructor.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#assessmentRegisterTaskInstructor-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		assessmentRegisterTaskInstructor.grid02.registerPlugin(assessmentRegisterTaskInstructor.resizer02);
		
		// 총 건수 초기화
	    $('#assessmentRegisterTaskInstructor').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentRegisterTaskInstructor.createHeaderRow01) assessmentRegisterTaskInstructor.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentRegisterTaskInstructor.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentRegisterTaskInstructor.grid02.updateRowCount();
			assessmentRegisterTaskInstructor.grid02.render();
			
			// 총 건수 표시
			$('#assessmentRegisterTaskInstructor').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		assessmentRegisterTaskInstructor.dataView02.onRowsChanged.subscribe(function (e, args) {
			assessmentRegisterTaskInstructor.grid02.invalidateRows(args.rows);
			assessmentRegisterTaskInstructor.grid02.render();
		});
		
		assessmentRegisterTaskInstructor.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentRegisterTaskInstructor.dataView02.sort(comparer, args.sortAsc);
		});

		assessmentRegisterTaskInstructor.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentRegisterTaskInstructor.dataView02.items[args.row].stat = "U";
		});
		
		assessmentRegisterTaskInstructor.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentRegisterTaskInstructor.dataView02.getItem(args.rows[0]);
			
			
		});
		// 헤더 grouping 관련 다시 그리기
		assessmentRegisterTaskInstructor.grid02.onRendered.subscribe(function (e, args) {
			assessmentRegisterTaskInstructor.createHeaderRow01();
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (assessmentRegisterTaskInstructor.dataView03) assessmentRegisterTaskInstructor.dataView03.destroy();
		if (assessmentRegisterTaskInstructor.grid03) assessmentRegisterTaskInstructor.grid03.destroy();

		assessmentRegisterTaskInstructor.columns03 = [
		  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwajeCd"		,name: "과제코드"		,field: "gwajeCd"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gwajeNo"		,name: "과제번호"		,field: "gwajeNo"		,minWidth: 60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "gwajeNm"		,name: "과제명"		,field: "gwajeNm"		,minWidth:  120	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "baejeom"		,name: "배점"			,field: "baejeom"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "bigo"			,name: "비고"			,field: "bigo"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		assessmentRegisterTaskInstructor.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentRegisterTaskInstructor.grid03 = new Slick.Grid("#assessmentRegisterTaskInstructor-myGrid03", assessmentRegisterTaskInstructor.dataView03, assessmentRegisterTaskInstructor.columns03, assessmentRegisterTaskInstructor.options03);
		assessmentRegisterTaskInstructor.grid03.setSelectionModel(new Slick.RowSelectionModel());

		assessmentRegisterTaskInstructor.resizer03 = new Slick.Plugins.Resizer({
		 	container: '#assessmentRegisterTaskInstructor-myContainer03', // DOM element selector, can be an ID or a class name
		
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
		assessmentRegisterTaskInstructor.grid03.registerPlugin(assessmentRegisterTaskInstructor.resizer03);
		
		// 총 건수 초기화
	    $('#assessmentRegisterTaskInstructor').find('#rowCnt03').text("총 0 건");
	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentRegisterTaskInstructor.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentRegisterTaskInstructor.grid03.updateRowCount();
			assessmentRegisterTaskInstructor.grid03.render();
			
			// 총 건수 표시
			$('#assessmentRegisterTaskInstructor').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		assessmentRegisterTaskInstructor.dataView03.onRowsChanged.subscribe(function (e, args) {
			assessmentRegisterTaskInstructor.grid03.invalidateRows(args.rows);
			assessmentRegisterTaskInstructor.grid03.render();
		});
		
		assessmentRegisterTaskInstructor.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentRegisterTaskInstructor.dataView03.sort(comparer, args.sortAsc);
		});

		assessmentRegisterTaskInstructor.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentRegisterTaskInstructor.dataView03.items[args.row].stat = "U";
		});
		
		assessmentRegisterTaskInstructor.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = assessmentRegisterTaskInstructor.dataView03.getItem(args.rows[0]);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회 
	//---------------------------------------------------
	selectList01 : function() {
		// 훈련차수
		if ($('#assessmentRegisterTaskInstructor').find('#s_hunryeonChasu').val() == null || $('#assessmentRegisterTaskInstructor').find('#s_hunryeonChasu').val() == 0) {
			warningModal.show("확인", "훈련차수를 선택하세요.");
			return;
		}
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/selectGaeseolgwamokList.do",
				data : {
					s_year			: $('#assessmentRegisterTaskInstructor').find("#s_year").val(),
					s_gwajeongGb	: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#assessmentRegisterTaskInstructor').find("#s_hunryeonChasu").val(),
					s_jungdaeGb		: $('#assessmentRegisterTaskInstructor').find("#s_jungdaeGb").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : assessmentRegisterTaskInstructor.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentRegisterTaskInstructor.initGrid01();
		
		assessmentRegisterTaskInstructor.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentRegisterTaskInstructor.data01.length; i++){
			assessmentRegisterTaskInstructor.data01[i].stat 	= "R";
			assessmentRegisterTaskInstructor.data01[i].id 	= "id_" + i;
			assessmentRegisterTaskInstructor.data01[i].no 	= i + 1;
			assessmentRegisterTaskInstructor.data01[i].sort 	= (assessmentRegisterTaskInstructor.data01[i].sort) ? assessmentRegisterTaskInstructor.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentRegisterTaskInstructor.dataView01.beginUpdate();
		assessmentRegisterTaskInstructor.dataView01.setItems(assessmentRegisterTaskInstructor.data01);
		assessmentRegisterTaskInstructor.dataView01.endUpdate();
		
		assessmentRegisterTaskInstructor.grid01.setFocus();
		assessmentRegisterTaskInstructor.grid01.invalidate();
		
		// 첫번째 Row 선택
		assessmentRegisterTaskInstructor.grid01.setActiveCell(0, 0);
	},
	
	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/selectgwamokRankList.do",
				data : item,
				success : assessmentRegisterTaskInstructor.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentRegisterTaskInstructor.initGrid02();
		
		assessmentRegisterTaskInstructor.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentRegisterTaskInstructor.data02.length; i++){
			assessmentRegisterTaskInstructor.data02[i].stat 	= "R";
			assessmentRegisterTaskInstructor.data02[i].id 		= "id_" + i;
			assessmentRegisterTaskInstructor.data02[i].no 		= i + 1;
			assessmentRegisterTaskInstructor.data02[i].sort 	= (assessmentRegisterTaskInstructor.data02[i].sort) ? assessmentRegisterTaskInstructor.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentRegisterTaskInstructor.dataView02.beginUpdate();
		assessmentRegisterTaskInstructor.dataView02.setItems(assessmentRegisterTaskInstructor.data02);
		assessmentRegisterTaskInstructor.dataView02.endUpdate();
		
		assessmentRegisterTaskInstructor.grid02.setFocus();
		assessmentRegisterTaskInstructor.grid02.invalidate();
		
		// 첫번째 Row 선택
		assessmentRegisterTaskInstructor.grid02.setActiveCell(0, 0);
	},
	
	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/selectGwajeList.do",
				data : item,
				success : assessmentRegisterTaskInstructor.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentRegisterTaskInstructor.initGrid03();
		
		assessmentRegisterTaskInstructor.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentRegisterTaskInstructor.data03.length; i++){
			assessmentRegisterTaskInstructor.data03[i].stat	= "R";
			assessmentRegisterTaskInstructor.data03[i].id 	= "id_" + i;
			assessmentRegisterTaskInstructor.data03[i].no 	= i + 1;
			assessmentRegisterTaskInstructor.data03[i].sort 	= (assessmentRegisterTaskInstructor.data03[i].sort) ? assessmentRegisterTaskInstructor.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentRegisterTaskInstructor.dataView03.beginUpdate();
		assessmentRegisterTaskInstructor.dataView03.setItems(assessmentRegisterTaskInstructor.data03);
		assessmentRegisterTaskInstructor.dataView03.endUpdate();
		
		assessmentRegisterTaskInstructor.grid03.setFocus();
		assessmentRegisterTaskInstructor.grid03.invalidate();
		
	},
	
	selectFormList : function(item) {
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/selectFormList.do",
				data : item,
				success : assessmentRegisterTaskInstructor.selectFormListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectFormListCallback : function(responseData, resultList) {
		console.log("resultList : ",resultList[0]);
		$("#assessmentRegisterTaskInstructor").find("input[name='panjeongMethod'][value='" + resultList[0].panjeongMethod + "']").prop("checked", true);
		$("#assessmentRegisterTaskInstructor").find("#gijunBiyul").val(resultList[0].gijunBiyul);
	},
	
	//---------------------------------------------------
	// 행 추가
	//---------------------------------------------------
	rowAdd02 : function() {
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;
		// 과정별 평가과목 리스트
		if (assessmentRegisterTaskInstructor.grid01.data.items.length == 0) {
			warningModal.show("확인", "평가과목 목록이 없습니다.");
			return;
		}
		const rankList = assessmentRegisterTaskInstructor.dataView02.getItems();
		let gijunDown = 100;
		if (rankList.length >= 1) {
			const prevItem = rankList[rankList.length - 1];
			const prevGijunUp = Number(prevItem.gijunUp || 0);
			gijunDown = prevGijunUp - 1;
		}
		
		var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				nyeondo			: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].nyeondo,		// 연도
				gwajeongGb		: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].gwajeongGb,	// 과정구분
				chasu			: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].chasu,			// 차수
				gwamokCd		: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].gwamokCd,		// 과목코드
				jungdaeCd		: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].jungdaeCd,	
				rankCd			: "자동생성",																	// 등급코드
				gijunDown		: gijunDown
				};
		assessmentRegisterTaskInstructor.dataView02.beginUpdate();
		assessmentRegisterTaskInstructor.dataView02.addItem(item);
		assessmentRegisterTaskInstructor.dataView02.endUpdate();

		assessmentRegisterTaskInstructor.grid02.setFocus();
		assessmentRegisterTaskInstructor.grid02.invalidate();
		
		// 마지막 Row로 이동
		assessmentRegisterTaskInstructor.grid02.scrollRowIntoView(assessmentRegisterTaskInstructor.dataView02.items.length - 1);
		assessmentRegisterTaskInstructor.grid02.setActiveCell(assessmentRegisterTaskInstructor.dataView02.items.length - 1, 2);
	},
	rowAdd03 : function() {
		if (assessmentRegisterTaskInstructor.grid01.data.items.length == 0) {
			warningModal.show("확인", "평가과목 목록이 없습니다.");
			return;
		}
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;

		if (assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].stat == "C") {
			warningModal.show("확인", "평가과목을 먼저 저장 후 처리하세요.");
			return;
		}
		
		var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				nyeondo			: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].nyeondo,		// 연도
				gwajeongGb		: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].gwajeongGb,	// 과정구분
				chasu			: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].chasu,			// 차수
				gwamokCd		: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].gwamokCd,		// 과목코드
				jungdaeCd		: assessmentRegisterTaskInstructor.grid01.data.items[activeRow01].jungdaeCd,
				gwajeCd			: "자동생성",																		// 과제코드
				};
		assessmentRegisterTaskInstructor.dataView03.beginUpdate();
		assessmentRegisterTaskInstructor.dataView03.addItem(item);
		assessmentRegisterTaskInstructor.dataView03.endUpdate();

		assessmentRegisterTaskInstructor.grid03.setFocus();
		assessmentRegisterTaskInstructor.grid03.invalidate();
		
		// 마지막 Row로 이동
		assessmentRegisterTaskInstructor.grid03.scrollRowIntoView(assessmentRegisterTaskInstructor.dataView03.items.length - 1);
		assessmentRegisterTaskInstructor.grid03.setActiveCell(assessmentRegisterTaskInstructor.dataView03.items.length - 1, 2);
	},
	//---------------------------------------------------
	// 행 삭제
	//---------------------------------------------------
	rowDelete02 : function() {
		if (assessmentRegisterTaskInstructor.grid02.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (assessmentRegisterTaskInstructor.grid02.activeRow === undefined || assessmentRegisterTaskInstructor.grid02.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentRegisterTaskInstructor.grid02.getEditController().commitCurrentEdit();
			
			var activeRow = assessmentRegisterTaskInstructor.grid02.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (assessmentRegisterTaskInstructor.grid02.data.items[activeRow].stat == "C") {
				assessmentRegisterTaskInstructor.dataView02.deleteItem(assessmentRegisterTaskInstructor.grid02.data.items[activeRow].id);
				assessmentRegisterTaskInstructor.grid02.invalidate();
				return;
			}
			
			confirmModal.show("평가등급", "[" + assessmentRegisterTaskInstructor.grid02.data.items[activeRow].rankNm + "]을(를) 삭제하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/deleteGwamokRank.do",
					data : assessmentRegisterTaskInstructor.grid02.data.items[activeRow],
					success : assessmentRegisterTaskInstructor.deleteCallback02
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback02 : function(responseData) {
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;

		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			assessmentRegisterTaskInstructor.selectList02(assessmentRegisterTaskInstructor.grid01.data.items[activeRow01]);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	rowDelete03 : async function() {
		if (assessmentRegisterTaskInstructor.grid03.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (assessmentRegisterTaskInstructor.grid03.activeRow === undefined || assessmentRegisterTaskInstructor.grid03.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			assessmentRegisterTaskInstructor.grid03.getEditController().commitCurrentEdit();
			
			var activeRow = assessmentRegisterTaskInstructor.grid03.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (assessmentRegisterTaskInstructor.grid03.data.items[activeRow].stat == "C") {
				assessmentRegisterTaskInstructor.dataView03.deleteItem(assessmentRegisterTaskInstructor.grid03.data.items[activeRow].id);
				assessmentRegisterTaskInstructor.grid03.invalidate();
				
			}

			try {
		        var result = await $.ajax({
		            url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/checkSebuCount.do",
		            data : assessmentRegisterTaskInstructor.grid03.data.items[activeRow],
		            type : "post",
		            dataType : "json"
		        });

		        await assessmentRegisterTaskInstructor.deleteCallback03(result);
		    } catch (error) {
		        console.error("삭제 실패:", error);
		        dangerModal.show("오류", "삭제 중 오류가 발생했습니다.");
		    }
			
		}
	},
	deleteCallback03 : function(responseData) {
		var activeRow01 = assessmentRegisterTaskInstructor.grid03.activeRow;

	    if (responseData.resultCode == "1") {
	        confirmModal.show("확인", responseData.resultMsg);
	        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
	            e.currentTarget.blur();

	            (async function() {
	                try {
	                    var result = await $.ajax({
	                        url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/deleteGwaje.do",
	                        data : assessmentRegisterTaskInstructor.grid03.data.items[activeRow01],
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await assessmentRegisterTaskInstructor.deleteCallback04(result);
	                } catch (error) {
	                	console.error("삭제 실패:", error);
	    		        dangerModal.show("오류", "삭제 중 오류가 발생했습니다.");
	                }
	            })(); // 즉시실행 async 함수로 감싸줌
	        });
	    } else {
	        dangerModal.show("확인", responseData.resultMsg);
	    }
	},
	deleteCallback04 : async function(responseData) {
		try {
			// 그리드01 현재 Row
			var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            setTimeout(function() {
	            	assessmentRegisterTaskInstructor.selectList03(assessmentRegisterTaskInstructor.grid01.data.items[activeRow01]);
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	    	console.error("삭제 실패:", error);
	        dangerModal.show("오류", "삭제 중 오류가 발생했습니다.");
	    }
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		assessmentRegisterTaskInstructor.grid01.getEditController().commitCurrentEdit();
		assessmentRegisterTaskInstructor.grid02.getEditController().commitCurrentEdit();
		assessmentRegisterTaskInstructor.grid03.getEditController().commitCurrentEdit();
		var data = [], dataDetail01 = [], dataDetail02 = [];
		if (!assessmentRegisterTaskInstructor.checkValid01(data)) return;
		if (!assessmentRegisterTaskInstructor.checkValid02(dataDetail01)) return;
		if (!assessmentRegisterTaskInstructor.jeomsuCheck()) return;
		if (!assessmentRegisterTaskInstructor.checkValid03(dataDetail02)) return;

		if ((data.length + dataDetail01.length + dataDetail02.length) == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var param = data[0];

			//param.dataList = JSON.stringify(dataDetail01);	// 디테일 데이터
			//param.dataList = JSON.stringify(dataDetail02);	// 디테일 데이터
			param.dataList = JSON.stringify([...dataDetail01, ...dataDetail02]);
			console.log("dataDetail01 : ",dataDetail01);
			console.log("param : ",param);
			var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/saveRegisterTaskInstructor.do",
				data : param,
				success : assessmentRegisterTaskInstructor.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			setTimeout(function() {
				assessmentRegisterTaskInstructor.selectList02(assessmentRegisterTaskInstructor.grid01.data.items[activeRow01]);
			}, 200);
			setTimeout(function() {
				assessmentRegisterTaskInstructor.selectList03(assessmentRegisterTaskInstructor.grid01.data.items[activeRow01]);
			}, 300);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	checkValid01 : function(data) {
		const panjeongMethod = $("#assessmentRegisterTaskInstructor input[name='panjeongMethod']:checked").val();
		const gijunBiyulStr = $("#assessmentRegisterTaskInstructor").find('#detailForm').find("#gijunBiyul").val();
		const gijunBiyul = Number(gijunBiyulStr);
		// 판정방법
		if (panjeongMethod == null || panjeongMethod === "") {
				warningModal.show("확인", "성적 판정방법을 선택하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterTaskInstructor').find('#detailForm').find('#panjeongMethod').focus();
				});
			
			return false;
		}
		
		if (panjeongMethod == "01") {
			if (gijunBiyul <= 0) {
				warningModal.show("확인", "합격 기준비율을 입력하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterTaskInstructor').find('#detailForm').find('#gijunBiyul').focus();
				});
				return false;
			}
			
			if (gijunBiyul > 100) {
				warningModal.show("확인", "합격 기준비율은 100%를 초과할 수 없습니다.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentRegisterTaskInstructor').find('#detailForm').find('#gijunBiyul').focus();
				});
				return false;
			}
		}
		if (panjeongMethod == "03") {
			if (assessmentRegisterTaskInstructor.dataView02.getItems().length == 0) {
				warningModal.show("확인", "평가 등급을 반드시 입력하세요.");

				return false;
			}
			
		}
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;
		var itemdata = assessmentRegisterTaskInstructor.grid01.data.items[activeRow01];
		var item = {...itemdata, panjeongMethod : panjeongMethod, gijunBiyul : gijunBiyulStr};
		data.push(item);
		return true;
	},
	
	checkValid02 : function(data) {
		var items = assessmentRegisterTaskInstructor.grid02.data.items;
		console.log("items02 : ",items);
		for (var i = 0; i < items.length; i++) {
			assessmentRegisterTaskInstructor.grid02.scrollRowIntoView(items.length - 1);
			assessmentRegisterTaskInstructor.grid02.setActiveCell(items.length - 1, 0);
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				
				// 등급코드
				if (items[i].rankCd == null || items[i].rankCd === "") {
					warningModal.show("확인", "등급코드를 입력하세요.");
					assessmentRegisterTaskInstructor.grid02.scrollRowIntoView(i);
					assessmentRegisterTaskInstructor.grid02.setActiveCell(i, 1);
					return false;
				}
				// 등급명
				if (items[i].rankNm == null || items[i].rankNm === "") {
					warningModal.show("확인", "등급명을 입력하세요.");
					assessmentRegisterTaskInstructor.grid02.scrollRowIntoView(i);
					assessmentRegisterTaskInstructor.grid02.setActiveCell(i, 2);
					return false;
				}
				// 이하
				if (items[i].gijunDown == null || items[i].gijunDown === "") {
					warningModal.show("확인", "등급별 점수구간(이하)을 입력하세요.");
					assessmentRegisterTaskInstructor.grid02.scrollRowIntoView(i);
					assessmentRegisterTaskInstructor.grid02.setActiveCell(i, 4);
					return false;
				}
				// 이상
				if (Number(items[i].gijunUp) > Number(items[i].gijunDown)) {
					warningModal.show("확인", "등급별 점수구간을 올바르게 입력하세요.");
					assessmentRegisterTaskInstructor.grid02.scrollRowIntoView(i);
					assessmentRegisterTaskInstructor.grid02.setActiveCell(i, 3);
					return false;
				}
				// 환산점수비율
				if (items[i].baejeomBiyul == null || items[i].baejeomBiyul === "") {
					warningModal.show("확인", "등급별 환산점수 비율을 입력하세요.");
					assessmentRegisterTaskInstructor.grid02.scrollRowIntoView(i);
					assessmentRegisterTaskInstructor.grid02.setActiveCell(i, 5);
					return false;
				}
				items[i].grid = "02";
				data.push(items[i]);
			}
		}
		return true;
	},
	jeomsuCheck : function() {
		const items = assessmentRegisterTaskInstructor.grid02.data.items;
		let jeomsuChk = 0;

		// 점수 오름차순 정렬
		const sortedItems = [...items].sort((a, b) => Number(a.gijunUp) - Number(b.gijunUp));

		for (let i = 0; i < sortedItems.length; i++) {
			const start = Number(sortedItems[i].gijunUp);
			const end = Number(sortedItems[i].gijunDown);

			// 이전 점수와 비교 (중복, 누락 체크)
			if (jeomsuChk !== 0) {
				if (jeomsuChk >= start) {
					warningModal.show("확인", `[${start}] 중복된 점수구간이 있습니다. 확인해주세요.`);
					return false;
				}
				if ((jeomsuChk + 1) !== start) {
					warningModal.show("확인", "점수구간의 누락이 있습니다. 확인해주시기바랍니다.");
					return false;
				}
			}

			// 다음 비교를 위해 현재 구간의 종료점 기억
			if (start < end) {
				jeomsuChk = end;
			} else {
				jeomsuChk = start;
			}
		}

		return true;
	},
	checkValid03 : function(data) {
		var items = assessmentRegisterTaskInstructor.grid03.data.items;
		console.log("items03 : ",items);
		for (var i = 0; i < items.length; i++) {
			assessmentRegisterTaskInstructor.grid03.scrollRowIntoView(items.length - 1);
			assessmentRegisterTaskInstructor.grid03.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 과제번호
				if (items[i].gwajeNo == null || items[i].gwajeNo.trim() === "") {
					warningModal.show("확인", "과제번호를 입력하세요.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentRegisterTaskInstructor.grid03.scrollRowIntoView(i);
						assessmentRegisterTaskInstructor.grid03.setActiveCell(i, 2);
					});
					return false;
				}
				// 과제명
				if (items[i].gwajeNm == null || items[i].gwajeNm.trim() === "") {
					warningModal.show("확인", "과제명을 입력하세요.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						assessmentRegisterTaskInstructor.grid03.scrollRowIntoView(i);
						assessmentRegisterTaskInstructor.grid03.setActiveCell(i, 3);
					});
					return false;
				}
				// 과제번호
                var count = items.reduce(function(acc, curr) {
                    if (curr["nyeondo"] === items[i].nyeondo &&
                   		curr["gwajeongGb"] === items[i].gwajeongGb &&
                   		curr["chasu"] === items[i].chasu &&
                   		curr["gwajeCd"] === items[i].gwajeCd &&
                   		curr["gwajeNo"] === items[i].gwajeNo) {
                        return (acc + 1);
                    }
                    return acc;
                }, 0);
                if (count > 1) {
                    warningModal.show("확인", "이미 사용중인 과제번호입니다.");
                    $("#warningModal").find(".confirm").off("click").on("click", function() {
                    	assessmentRegisterTaskInstructor.grid03.scrollRowIntoView(i);
                    	assessmentRegisterTaskInstructor.grid03.setActiveCell(i, 2);
                    });
                    return false;
                }
                items[i].grid = "03";
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 복사
	//---------------------------------------------------
	copy01: async function () {
		// 변경사항 반영
		assessmentRegisterTaskInstructor.grid01.getEditController().commitCurrentEdit();
		// 그리드01 현재 Row
		var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;
		var item = assessmentRegisterTaskInstructor.grid01.data.items[activeRow01];
		console.log("item",item);
		if (item == null || item === undefined) {
			warningModal.show("확인", "평가과목 목록이 없습니다.");
			return;
		}
	    // 모달 열면서 값 세팅
	    copyRegisterTaskInstructorModal.setParamItem({ 
	        g_year			: item.nyeondo,
	        g_gwajeongGb	: item.gwajeongGb,
	        g_hunryeonChasu	: item.chasu,
	        g_gwamokCd		: item.gwamokCd,
	        g_gwamokNm		: item.gwamokNm,
	        g_jungdaeGb		: item.jungdaeCd
	    });
	
	    await openModalPopup("copyRegisterTaskInstructorModal");
	    
	    setTimeout(() => {
	        $('#copyRegisterTaskInstructorModal').modal('show'); // 강제 show
	    }, 100);
	},
}
</script>