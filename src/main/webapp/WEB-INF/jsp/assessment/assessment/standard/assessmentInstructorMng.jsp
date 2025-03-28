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
<jsp:include page="./popup/copyRegisterTask.jsp" />

<div class="page-content" id="assessmentInstructorMng" style="padding: 10px 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCopy01"><i class="bx bx-copy"></i>복사</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>									
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-5">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="assessmentInstructorMng-myContainer01">
							<div id="assessmentInstructorMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-7">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">대대별 담당교관</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-plus"></i>행추가</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-minus"></i>행삭제</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="assessmentInstructorMng-myContainer02">
							<div id="assessmentInstructorMng-myGrid02" class="slick-container alpine-theme"></div>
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
	assessmentInstructorMng.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#assessmentInstructorMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentInstructorMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentInstructorMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentInstructorMng').find("#s_gwajeongGb").val()
			});
   		}
	});
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	assessmentInstructorMng.damdangGbList = ${damdangGbList};
	assessmentInstructorMng.sodaeCdList = ${sodaeCdList};
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentInstructorMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#assessmentInstructorMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInstructorMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInstructorMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInstructorMng').find("#s_gwajeongGb").val()
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentInstructorMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInstructorMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInstructorMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInstructorMng').find("#s_gwajeongGb").val()
		});
	});
	
	// 조회
	$('#assessmentInstructorMng').find("#btnSelect01").on("click", function() {
		assessmentInstructorMng.selectList01();
	});
	//복사
	$('#assessmentInstructorMng').find("#btnCopy01").on("click", function() {
		assessmentInstructorMng.copy01();
	});
	// 엑셀
	$('#assessmentInstructorMng').find("#btnExcel01").on("click", function() {
		assessmentInstructorMng.excel01();
	});
	// 행추가
	$('#assessmentInstructorMng').find("#btnAdd02").on("click", function() {
		assessmentInstructorMng.rowAdd03();
	});
	// 행삭제
	$('#assessmentInstructorMng').find("#btnDelete02").on("click", function() {
		assessmentInstructorMng.rowDelete03();
	});
	// 저장
	$('#assessmentInstructorMng').find("#btnSave02").on("click", function() {
		assessmentInstructorMng.dataSave03();
	});
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentInstructorMng = {
		menuInfo : null,
		resizer01 : null,
		resizer02 : null,
		grid01 : null,
		grid02 : null,
		dataView01 : null,
		dataView02 : null,
		data01 : {},
		data02 : {},
		columns01 : [],
		columns02 : [],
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
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
		},
		
		damdangGbList : [],
		sodaeCdList : [],
		
		initGridAll : function() {
			assessmentInstructorMng.initGrid01();
			assessmentInstructorMng.initGrid02();
		},
		
		initGrid01 : function() {
			if (assessmentInstructorMng.dataView01) assessmentInstructorMng.dataView01.destroy();
			if (assessmentInstructorMng.grid01) assessmentInstructorMng.grid01.destroy();
			
			assessmentInstructorMng.columns01 = [
				{id: "nyeondo"			,name: "연도"		,field: "nyeondo"		,minWidth: 100	,hidden: true},
			  	{id: "gwajeongGb"		,name: "과정구분"	,field: "gwajeongGb"	,minWidth: 100	,hidden: true},
			  	{id: "chasu"			,name: "훈련명"	,field: "chasu"			,minWidth: 100	,hidden: true},
			  	{id: "gwamokCd"			,name: "과목코드"	,field: "gwamokCd"		,minWidth: 60	,hidden: true},
			  	{id: "gwajeCd"			,name: "과제코드"	,field: "gwajeCd"		,minWidth: 100	,hidden: true},
			  	{id: "sebuGwajeCd"		,name: "세부과제코드",field: "sebuGwajeCd"	,minWidth: 100	,hidden: true},
			  	{id: "gwajeNoNm"		,name: "과제내용"	,field: "gwajeNoNm"			,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "baejeom"			,name: "평가배점"	,field: "baejeom"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "pyeonggaMethod"	,name: "평가방법"	,field: "pyeonggaMethod"	,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "gamjeomYn"		,name: "가감점"	,field: "gamjeomYn"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false}
			];
			
			// instantiate SlickGrid and SlickDataView
			assessmentInstructorMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentInstructorMng.grid01 = new Slick.Grid("#assessmentInstructorMng-myGrid01", assessmentInstructorMng.dataView01, assessmentInstructorMng.columns01, assessmentInstructorMng.options01);
			assessmentInstructorMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

			assessmentInstructorMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#assessmentInstructorMng-myContainer01', // DOM element selector, can be an ID or a class name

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
			assessmentInstructorMng.grid01.registerPlugin(assessmentInstructorMng.resizer01);
		  	
			// 총 건수 초기화
		    $('#assessmentInstructorMng').find('#rowCnt01').text("총 0 건");   

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentInstructorMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentInstructorMng.grid01.updateRowCount();
				assessmentInstructorMng.grid01.render();
				
				// 총 건수 표시
				$('#assessmentInstructorMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});
			
			assessmentInstructorMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				assessmentInstructorMng.grid01.invalidateRows(args.rows);
				assessmentInstructorMng.grid01.render();
			});
			
			assessmentInstructorMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentInstructorMng.dataView01.sort(comparer, args.sortAsc);
			});

			assessmentInstructorMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentInstructorMng.dataView01.items[args.row].stat = "U";
			});
			
			assessmentInstructorMng.grid01.onClick.subscribe(function (e, args) {
			});
			
			assessmentInstructorMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentInstructorMng.dataView01.getItem(args.rows[0]);

		    	// 세부과제목록 조회
				setTimeout(function() {
					assessmentInstructorMng.selectList02(item);
				}, 100);
			});
		},
		
		initGrid02 : function() {
			if (assessmentInstructorMng.dataView02) assessmentInstructorMng.dataView02.destroy();
			if (assessmentInstructorMng.grid02) assessmentInstructorMng.grid02.destroy();

			assessmentInstructorMng.columns02 = [
			  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "nyeondo"		,name: "연도"			,field: "nyeondo"		,minWidth: 100	,hidden: true},
			  	{id: "gwajeongGb"	,name: "과정구분"		,field: "gwajeongGb"	,minWidth: 100	,hidden: true},
			  	{id: "chasu"		,name: "훈련명"		,field: "chasu"			,minWidth: 100	,hidden: true},
			  	{id: "gwamokCd"		,name: "과목코드"		,field: "gwamokCd"		,minWidth: 60	,hidden: true},
			  	{id: "gwajeCd"		,name: "과제코드"		,field: "gwajeCd"		,minWidth: 100	,hidden: true},
			  	{id: "sebuGwajeCd"	,name: "세부과제코드"	,field: "sebuGwajeCd"	,minWidth: 100	,hidden: true},
			  	{id: "gyegeupCd"	,name: "계급코드"		,field: "gyegeupCd"		,minWidth: 100	,hidden: true},
			  	{id: "damdangGb"	,name: "담당구분"		,field: "damdangGb"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: assessmentInstructorMng.damdangGbList	},
			  	{id: "sodaeCd"		,name: "교육대대"		,field: "sodaeCd"		,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: assessmentInstructorMng.sodaeCdList	},
			  	{id: "userId"		,name: "교관번호"		,field: "userId"		,minWidth: 	60	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "교관"	,columnGroupText: "교관번호"	,headerColspan: true	},
			  	{id: "btnSearchUser",name: "검색"			,field: "btnSearchUser"	,maxWidth: 	60	,cssClass: "text-center",resizable: false	,sortable: false								,formatter: Slick.Formatters.ButtonSearch			,columnGroup: "교관"	,columnGroupText: "교관번호"	,headerColspan: true	},
			  	{id: "userNm"		,name: "성명"			,field: "userNm"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "gyegeupNm"	,name: "계급"			,field: "gyegeupNm"		,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "bigo"			,name: "비고"			,field: "bigo"			,minWidth:  100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			  	{id: "lastChgNm"	,name: "최종수정자"	,field: "lastChgNm"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentInstructorMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentInstructorMng.grid02 = new Slick.Grid("#assessmentInstructorMng-myGrid02", assessmentInstructorMng.dataView02, assessmentInstructorMng.columns02, assessmentInstructorMng.options02);
			assessmentInstructorMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

			assessmentInstructorMng.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#assessmentInstructorMng-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			assessmentInstructorMng.grid02.registerPlugin(assessmentInstructorMng.resizer02);
			
			// 총 건수 초기화
		    $('#assessmentInstructorMng').find('#rowCnt02').text("총 0 건");	
			
		 	// 헤더 grouping 함수 있는 경우 실행
		    if (assessmentInstructorMng.createHeaderRow01) assessmentInstructorMng.createHeaderRow01();

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentInstructorMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentInstructorMng.grid02.updateRowCount();
				assessmentInstructorMng.grid02.render();
				
				// 총 건수 표시
				$('#assessmentInstructorMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			assessmentInstructorMng.dataView02.onRowsChanged.subscribe(function (e, args) {
				assessmentInstructorMng.grid02.invalidateRows(args.rows);
				assessmentInstructorMng.grid02.render();
			});
			
			assessmentInstructorMng.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentInstructorMng.dataView02.sort(comparer, args.sortAsc);
			});

			assessmentInstructorMng.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentInstructorMng.dataView02.items[args.row].stat = "U";
			});
			
			
			assessmentInstructorMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentInstructorMng.dataView02.getItem(args.rows[0]);
			});
			
			assessmentInstructorMng.grid02.onBeforeEditCell.subscribe(function (e, args) {
		    	var item = assessmentInstructorMng.dataView02.getItem(args.row);

		    	if (item.stat != "C") {
		    		if (args.column.field == "damdangGb") return false;			// 담당구분
		    		if (args.column.field == "sodaeCd") return false;			// 교육대대
		    		if (args.column.field == "userId") return false;			// 교관번호
		    		if (args.column.field == "btnSearchUser") return false;		// 검색
		    		if (args.column.field == "userNm") return false;			// 교관명
		    		if (args.column.field == "gyegeupNm") return false;			// 계급
		    		if (args.column.field == "lastChgNm") return false;			// 최종수정자
		    	}
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/instructorMng/selectSubjectList.do",
					data : {
						s_year			: $('#assessmentInstructorMng').find("#s_year").val(),
						s_gwajeongGb	: $('#assessmentInstructorMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#assessmentInstructorMng').find("#s_hunryeonChasu").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : assessmentInstructorMng.selectListCallback01
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentInstructorMng.initGrid01();
			
			assessmentInstructorMng.data01 = resultList;
			console.log(assessmentInstructorMng.data01);
			// stat, id, No. 설정
			for (var i = 0; i < assessmentInstructorMng.data01.length; i++){
				assessmentInstructorMng.data01[i].stat 	= "R";
				assessmentInstructorMng.data01[i].id 	= "id_" + i;
				assessmentInstructorMng.data01[i].no 	= i + 1;
				assessmentInstructorMng.data01[i].sort 	= (assessmentInstructorMng.data01[i].sort) ? assessmentInstructorMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentInstructorMng.dataView01.beginUpdate();
			assessmentInstructorMng.dataView01.setItems(assessmentInstructorMng.data01);
			assessmentInstructorMng.dataView01.endUpdate();
			
			assessmentInstructorMng.grid01.setFocus();
			assessmentInstructorMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			assessmentInstructorMng.grid01.setActiveCell(0, 0);
			assessmentInstructorMng.grid01.setSelectedRows([0]);
		},
		
		selectList02 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/instructorMng/selectDamdanglList.do",
					data : item,
					success : assessmentInstructorMng.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentInstructorMng.initGrid02();
			
			assessmentInstructorMng.data02 = resultList;
			console.log(assessmentInstructorMng.data02);
			// stat, id, No. 설정
			for (var i = 0; i < assessmentInstructorMng.data02.length; i++){
				assessmentInstructorMng.data02[i].stat 	= "R";
				assessmentInstructorMng.data02[i].id 		= "id_" + i;
				assessmentInstructorMng.data02[i].no 		= i + 1;
				assessmentInstructorMng.data02[i].sort 	= (assessmentInstructorMng.data02[i].sort) ? assessmentInstructorMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				assessmentInstructorMng.data02[i].btnSearchUser= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			assessmentInstructorMng.dataView02.beginUpdate();
			assessmentInstructorMng.dataView02.setItems(assessmentInstructorMng.data02);
			assessmentInstructorMng.dataView02.endUpdate();
			
			assessmentInstructorMng.grid02.setFocus();
			assessmentInstructorMng.grid02.invalidate();
			
			// 첫번째 Row 선택
			assessmentInstructorMng.grid02.setActiveCell(0, 0);
		},
}
	
</script>