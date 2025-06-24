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
<jsp:include page="./popup/copyInstructorMng.jsp" />

<div class="page-content" id="assessmentInstructorMng" style="padding: 0.25rem 3px 3px 3px">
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
							<div class="ms-1">중대별 담당교관</div>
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
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentInstructorMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentInstructorMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 훈련구분
    $('#assessmentInstructorMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#assessmentInstructorMng').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#assessmentInstructorMng').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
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
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentInstructorMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInstructorMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentInstructorMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInstructorMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentInstructorMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInstructorMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#assessmentInstructorMng').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#assessmentInstructorMng').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#assessmentInstructorMng').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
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
		assessmentInstructorMng.rowAdd02();
	});
	// 행삭제
	$('#assessmentInstructorMng').find("#btnDelete02").on("click", function() {
		assessmentInstructorMng.rowDelete02();
	});
	// 저장
	$('#assessmentInstructorMng').find("#btnSave02").on("click", function() {
		assessmentInstructorMng.dataSave02();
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
				
				if (args.cell === assessmentInstructorMng.grid02.getColumnIndex("damdangGb")) {
					const newValue = args.item.damdangGb;
					if (newValue !== '11') {
						// sodaeCd를 대대 전체로 강제 변경
						args.item.sodaeCd = '00000000';
						assessmentInstructorMng.dataView02.updateItem(args.item.id, args.item);
					}
				}
			});
			
			assessmentInstructorMng.grid01.onClick.subscribe(function (e, args) {
			});
			
			assessmentInstructorMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentInstructorMng.dataView01.getItem(args.rows[0]);
				console.log(args.rows[0])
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
			  	{id: "sodaeCd"		,name: "교육대"		,field: "sodaeCd"		,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: assessmentInstructorMng.sodaeCdList	},
			  	{id: "userId"		,name: "교관번호"		,field: "userId"		,minWidth: 	60	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text	},
			  	{id: "btnSearchUser",name: "검색"			,field: "btnSearchUser"	,maxWidth: 	60	,cssClass: "text-center",resizable: false	,sortable: false								,formatter: Slick.Formatters.ButtonSearch},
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
			
			// KeyDown 이벤트 처리
			assessmentInstructorMng.grid02.onKeyDown.subscribe(function (e, args) {
				if (e.keyCode == 13) {
					// 변경사항 반영
					assessmentInstructorMng.grid02.getEditController().commitCurrentEdit();
					var item = assessmentInstructorMng.dataView02.getItem(args.row);
					
					// 교관검색 실행
					if (args.cell == 10) assessmentInstructorMng.searchUser01(item);
				}
			});
			
			// 클릭 이벤트 처리
			assessmentInstructorMng.grid02.onClick.subscribe(function (e, args) {
				// 변경사항 반영
				assessmentInstructorMng.grid02.getEditController().commitCurrentEdit();

				var item = assessmentInstructorMng.dataView02.getItem(args.row);
		    	    	
				// 교관검색 버튼
		    	if (args.cell == 11) {
				  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
				  		// 버튼 클릭인 경우는 전체 검색
				  		assessmentInstructorMng.searchUser01(item, "all");
				  	}
		    	}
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
			
			assessmentInstructorMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentInstructorMng.dataView02.getItem(args.rows[0]);
			});
		},
		
		//---------------------------------------------------
		// 그리드02 : 교관 검색
		//---------------------------------------------------
		searchUser01 : function(item, all) {
			// 사용자 입력값 있으면 사용자검색창 조회조건 설정
			if (item.userId && all != "all") {
				$("#searchUserModal").find("#s_userNm").val(item.userId);
			}

			// 사용자검색 모달 열기
			openModalPopup("searchUserModal");
			
			$("#searchUserModal").find(".confirm").off("click").on("click", function() {
				if (!searchUserModal.setReturnItem()) return;
				
				// 현재 페이지 변수
				//var activePage = educationInstructorMng.pagination01._currentPage;

				item.userId 	= searchUserModal.returnItem.userId;
				item.userNm 	= searchUserModal.returnItem.userNm;
				item.buseoCd 	= searchUserModal.returnItem.buseoCd;
				item.buseoNm 	= searchUserModal.returnItem.buseoNm;
				item.gyegeupCd 	= searchUserModal.returnItem.gyegeupCd;
				item.gyegeupNm 	= searchUserModal.returnItem.gyegeupNm;
				if (item.stat == "R") item.stat = "U";
				assessmentInstructorMng.dataView02.updateItem(item.id, item);
				
				// 현재 페이지로 이동
				//educationInstructorMng.pagination01.movePageTo(activePage);

				closeModalPopup("searchUserModal");
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			// 훈련차수
			if ($('#assessmentInstructorMng').find('#s_hunryeonChasu').val() == null || $('#assessmentInstructorMng').find('#s_hunryeonChasu').val() == 0) {
				warningModal.show("확인", "훈련차수를 선택하세요.");
				return;
			}
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/instructorMng/selectSubjectList.do",
					data : {
						s_year			: $('#assessmentInstructorMng').find("#s_year").val(),
						s_gwajeongGb	: $('#assessmentInstructorMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#assessmentInstructorMng').find("#s_hunryeonChasu").val(),
						s_jungdaeGb		: $('#assessmentInstructorMng').find("#s_jungdaeGb").val(),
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
			//assessmentInstructorMng.grid01.setSelectedRows([0]);
		},
		
		selectList02 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/instructorMng/selectDamdanglList.do",
					data : item,
					success : assessmentInstructorMng.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentInstructorMng.initGrid02();
			
			assessmentInstructorMng.data02 = resultList;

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
			//assessmentInstructorMng.grid02.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// 행 추가
		//---------------------------------------------------
		rowAdd02 : function() {
			// 그리드01 현재 Row
			var activeRow01 = assessmentInstructorMng.grid01.activeRow;
			var item = {
					stat			: "C",
					id				: "id_" + (new Date()).getTime(),
					nyeondo			: assessmentInstructorMng.grid01.data.items[activeRow01].nyeondo,		// 연도
					gwajeongGb		: assessmentInstructorMng.grid01.data.items[activeRow01].gwajeongGb,	// 과정구분
					chasu			: assessmentInstructorMng.grid01.data.items[activeRow01].chasu,			// 차수
					jungdaeCd		: assessmentInstructorMng.grid01.data.items[activeRow01].jungdaeCd,			// 차수
					gwamokCd		: assessmentInstructorMng.grid01.data.items[activeRow01].gwamokCd,		// 과목코드
					gwajeCd			: assessmentInstructorMng.grid01.data.items[activeRow01].gwajeCd,		// 과제코드
					sebuGwajeCd		: assessmentInstructorMng.grid01.data.items[activeRow01].sebuGwajeCd,	// 세부과제코드
					btnSearchUser	: "검색"
					};
			assessmentInstructorMng.dataView02.beginUpdate();
			assessmentInstructorMng.dataView02.addItem(item);
			assessmentInstructorMng.dataView02.endUpdate();

			assessmentInstructorMng.grid02.setFocus();
			assessmentInstructorMng.grid02.invalidate();
			
			// 마지막 Row로 이동
			assessmentInstructorMng.grid02.scrollRowIntoView(assessmentRegisterTask.dataView02.items.length - 1);
			assessmentInstructorMng.grid02.setActiveCell(assessmentRegisterTask.dataView02.items.length - 1, 2);
		},
		
		//---------------------------------------------------
		// Data 저장
		//---------------------------------------------------
		dataSave02 : function() {
			// 변경사항 반영
			assessmentInstructorMng.grid02.getEditController().commitCurrentEdit();
			var data = [];
			if (!assessmentInstructorMng.checkValid01(data)) return;
			
			if (data.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}

			confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/instructorMng/saveInstructorMng.do",
					data : {"dataList": JSON.stringify(data)},
					success : assessmentInstructorMng.saveCallback02
				};
				ajaxRequest(ajaxOption);
			});
		},
		saveCallback02 : function(responseData) {
			var activeRow01 = assessmentInstructorMng.grid01.activeRow;
			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 저장 성공이므로 재조회
				assessmentInstructorMng.selectList02(assessmentInstructorMng.grid02.data.items[activeRow01]);
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
		
		checkValid01 : function(data) {
			var items = assessmentInstructorMng.grid02.data.items;
			for (var i = 0; i < items.length; i++) {
				assessmentInstructorMng.grid02.scrollRowIntoView(items.length - 1);
				assessmentInstructorMng.grid02.setActiveCell(items.length - 1, 0);
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					
					// 담당구분
					if (items[i].damdangGb == null || items[i].damdangGb === "") {
						warningModal.show("확인", "담당구분을 선택하세요.");
						assessmentInstructorMng.grid02.scrollRowIntoView(i);
						assessmentInstructorMng.grid02.setActiveCell(i, 1);
						return false;
					}
					// 교육대대
					if (items[i].sodaeCd == null || items[i].sodaeCd === "") {
						warningModal.show("확인", "교육대대를 입력하세요.");
						assessmentInstructorMng.grid02.scrollRowIntoView(i);
						assessmentInstructorMng.grid02.setActiveCell(i, 2);
						return false;
					}
					// 담당교관
					if (items[i].userNm == null || items[i].userNm === "") {
						warningModal.show("확인", "담당교관을 입력하세요.");
						assessmentInstructorMng.grid02.scrollRowIntoView(i);
						assessmentInstructorMng.grid02.setActiveCell(i, 2);
						return false;
					}
					// 입력한 과목코드가 리스트에 존재하는지 확인
					var count = items.reduce(function(acc, curr) {
					    if (curr["nyeondo"] === items[i].nyeondo &&
					        curr["gwajeongGb"] === items[i].gwajeongGb &&
					        curr["chasu"] === items[i].chasu &&
					        curr["gwamokCd"] === items[i].gwamokCd &&
					    	curr["gwajeNo"] === items[i].gwajeNo &&
					    	curr["sebuGwajeCd"] === items[i].sebuGwajeCd &&
					    	curr["userId"] === items[i].userId &&
					    	curr["sodaeCd"] === items[i].sodaeCd) {
					        return (acc + 1);
					    }
					    return acc;
					}, 0);
					if (count > 1) {
						warningModal.show("확인", "이미 입력된 담당교관입니다.");
						$("#warningModal").find(".confirm").off("click").on("click", function() {
							assessmentInstructorMng.grid02.scrollRowIntoView(i);
							assessmentInstructorMng.grid02.setActiveCell(i, 5);
						});
						return false;
					}
					
					data.push(items[i]);
				}
			}
			
			return true;
		},
		
		//---------------------------------------------------
		// 행 삭제
		//---------------------------------------------------
		rowDelete02 : function() {
			if (assessmentInstructorMng.grid02.data.items.length == 0) {
				warningModal.show("확인", "삭제할 데이터가 없습니다.");
			} else if (assessmentInstructorMng.grid02.activeRow === undefined || assessmentInstructorMng.grid02.activeRow === null) {
				warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
			} else {
				// 변경사항 반영
				assessmentInstructorMng.grid02.getEditController().commitCurrentEdit();
				
				var activeRow = assessmentInstructorMng.grid02.activeRow;
				
				// 신규  Row이면 바로 삭제
				if (assessmentInstructorMng.grid02.data.items[activeRow].stat == "C") {
					assessmentInstructorMng.dataView02.deleteItem(assessmentInstructorMng.grid02.data.items[activeRow].id);
					assessmentInstructorMng.grid02.invalidate();
					return;
				}
				
				confirmModal.show("삭제확인", "[" + assessmentInstructorMng.grid02.data.items[activeRow].userNm + "] 삭제 하시겠습니까?");
				$("#confirmModal").find(".confirm").off("click").on("click", function() {
					var ajaxOption = {
						url : contextRoot + "/assessment/cadet/standard/instructorMng/deleteInstructorMng.do",
						data : assessmentInstructorMng.grid02.data.items[activeRow],
						success : assessmentInstructorMng.deleteCallback01
					};
					ajaxRequest(ajaxOption);
				});
			}
		},
		deleteCallback01 : function(responseData) {
			// 그리드01 현재 Row
			var activeRow01 = assessmentInstructorMng.grid01.activeRow;

			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 삭제 성공이므로 재조회
				assessmentInstructorMng.selectList02(assessmentInstructorMng.grid02.data.items[activeRow01]);
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
		
		//---------------------------------------------------
		// Excel 저장
		//---------------------------------------------------
		excel01 : function() {
			if (assessmentInstructorMng.grid02.data.items.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
			} else {
							
				exportExcelForGrid("대대별 담당교관 목록", assessmentInstructorMng.grid02.getColumns(), assessmentInstructorMng.dataView02.getItems(), assessmentInstructorMng.menuInfo);
			
			}
		},
		
		//---------------------------------------------------
		// 복사
		//---------------------------------------------------
		copy01: async function () {
		    // 모달 열면서 값 세팅
		    copyInstructorMngModal.setParamItem({
		        g_year: $("#assessmentInstructorMng").find("#s_year").val(),
		        g_gwajeongGb: $("#assessmentInstructorMng").find("#s_gwajeongGb").val(),
		        g_hunryeonChasu: $("#assessmentInstructorMng").find("#s_hunryeonChasu").val(),
		        g_hunryeonGb: $("#assessmentInstructorMng").find("#s_hunryeonGb").val(),
		        g_jungdaeGb: $("#assessmentInstructorMng").find("#s_jungdaeGb").val(),
		    });
		
		    await openModalPopup("copyInstructorMngModal");
		    
		    setTimeout(() => {
		        $('#copyInstructorMngModal').modal('show'); // 강제 show
		    }, 100);
		},
}
	
</script>