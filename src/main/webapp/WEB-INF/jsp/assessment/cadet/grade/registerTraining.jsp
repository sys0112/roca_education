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

<div class="page-content gap-2" id="assessmentRegisterTraining"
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
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_userId" id="s_userId" placeholder="사용자아이디" title="사용자아이디">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchUser">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_userNm" id="s_userNm" placeholder="사용자이름" title="사용자이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchGwamok">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" placeholder="과목타이틀" title="과목타이틀" readonly disabled tabindex="-1">
						</div>
					</div>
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
				<div class="col-sm-7">
					<div class="row align-items-center mb-2">
						<div class="col-sm-7 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">과목별 세부과제( 성적입력할 과제를 더블클릭하세요 )</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="assessmentRegisterTraining-myContainer01">
							<div id="assessmentRegisterTraining-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-5">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">등급조회</div>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="assessmentRegisterTraining-myContainer02">
							<div id="assessmentRegisterTraining-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-12">
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row align-items-center" id="detailArea">
						<form class="col-sm-12" name="detailForm" id="detailForm">
							<input type="hidden" name="id" id="id" />
							<input type="hidden" name="stat" id="stat" />
							<!-- SQL 모든 컬럼 존재해야 함 -->
							<input type="hidden" name="nyeondo" id="nyeondo" />
							<input type="hidden" name="gwajeongGb" id="gwajeongGb" />
							<input type="hidden" name="chasu" id="chasu" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								  <tr>
								    <!-- 평가내용 (좌측 세 줄 전체 차지) -->
								    <td class="table-primary" rowspan="3" style="width: 120px;">평가내용</td>
								    <td rowspan="3" colspan="5" style="width: 400px;">
								      <textarea class="form-control form-control-sm" name="pyeonggaNaeyong" id="pyeonggaNaeyong" rows="5"></textarea>
								    </td>
								
								    <!-- 1줄: 과제특성 -->
								    <td class="table-primary">과제특성</td>
								    <td colspan="5" class="text-start">
								      <c:forEach var="item" items="${gwajeTeukseongList}">
								        <input type="checkbox" class="form-check-input" name="gwajeTeukseong" id="gwajeTeukseong${item.code}" value="${item.code}" />
								        <label class="form-check-label" for="gwajeTeukseong${item.code}">${item.name}&nbsp;&nbsp;</label>
								      </c:forEach>
								    </td>
								    
								  </tr>
								  <tr>
								    <!-- 2줄: 가감점사용, 평가배점, 평가방법 -->
								    <td class="table-primary">평가배점</td>
								    <td>
								      <input type="text" class="form-control form-control-sm num-only text-center" name="baejeom" id="baejeom" />
								    </td>
								    <td class="table-primary">평가방법</td>
								    <td>
								      <select class="form-select form-select-sm" name="pyeonggaMethod" id="pyeonggaMethod"></select>
								    </td>
								    <td class="table-primary">가감점사용</td>
								    <td colspan="11" class="text-start">
								      <c:forEach var="item" items="${gamjeomYnList}">
								        <input type="checkbox" class="form-check-input" name="gamjeomYn" id="gamjeomYn${item.code}" value="${item.code}" />
								        <label class="form-check-label" for="gamjeomYn${item.code}">${item.name}&nbsp;&nbsp;</label>
								      </c:forEach>
								    </td>
								  </tr>
								  <tr>
								    <!-- 3줄: 평가구분, 입력방법, 가감점기준 -->
								    <td class="table-primary">평가구분</td>
								    <td>
								      <select class="form-select form-select-sm" name="pyeonggaGb" id="pyeonggaGb"></select>
								    </td>
								    <td class="table-primary">입력방법</td>
								    <td>
								      <select class="form-select form-select-sm" name="inputMethod" id="inputMethod"></select>
								    </td>
								    <td class="table-primary">가감점기준</td>
								    <td>
								      <input type="text" class="form-control form-control-sm num-only text-center" name="gamjeomTypeNm" id="gamjeomTypeNm" />
								    </td>
								    <td colspan="5"></td> <!-- 빈 셀 정렬 맞춤용 -->
								  </tr>
							</table>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_d" id="s_d" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_j" id="s_j" title="중대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_s" id="s_s" title="소대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_b" id="s_b" title="분대 선택"></select>								
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jechulYn" id="s_jechulYn" title="제출여부 선택"></select>								
				</div>
				<div class="d-flex flex-row col-4 flex-fill gap-2">
					<c:forEach var="item" items="${s_yeoloeYnList}">
						<input type="radio" class="form-check-input" name="s_yeoloeYn" id="s_yeoloeYn${item.code}" value="${item.code}" />
						<label class="form-check-label" for="s_yeoloeYn${item.code}">${item.name}&nbsp;&nbsp;</label>
					</c:forEach>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="btn btn-sm btn-outline-primary"
						id="btnSelect02">
						<i class="bx bx-search"></i> 조회
					</button>
				</div>
			</div>
		</div>
	</div>
	
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row align-items-center mb-2">
						<div class="col-sm-auto d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">후보생별 성적입력</div>
						</div>
						<div class="col-sm-auto">
							<select class="form-select form-select-sm" name="s_balue" id="s_balue01" title="등급 선택"></select>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApply01"><i class="bx bx-check-square"></i>일괄적용</button>
						</div>
						<div class="col-sm-auto">
							<select class="form-select form-select-sm" name="s_balue" id="s_balue02" title="가감점 선택"></select>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApply02"><i class="bx bx-check-square"></i>일괄적용</button>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>		
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnPublic02"><i class="bx bx-check-square"></i>공개</button>							
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12" id="assessmentRegisterTraining-myContainer03">
							<div id="assessmentRegisterTraining-myGrid03" class="slick-container alpine-theme"></div>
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
	assessmentRegisterTraining.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분 
	$('#assessmentRegisterTraining').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	//---------------------------------------------------
	// Form select 설정 
	//---------------------------------------------------
	// 평가방법
	$('#assessmentRegisterTraining').find('#pyeonggaMethod').setCommonCodeList({
	     daeCd  	 : 'AA020'
	    ,sayongYn 	 : "Y"
	});
	// 평가구분
	$('#assessmentRegisterTraining').find('#pyeonggaGb').setCommonCodeList({
	     daeCd  	 : 'AA050'
	    ,sayongYn 	 : "Y"
	});
	// 입력방법
	$('#assessmentRegisterTraining').find('#inputMethod').setCommonCodeList({
	     daeCd  	 : 'AA030'
	    ,sayongYn 	 : "Y"
	});
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentRegisterTraining.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 사용자 input 엔터키
	$('#assessmentRegisterTraining').find("#s_userId").on("keydown", function(e) {
		// 사용자검색 실행
		if (e.keyCode == 13) assessmentRegisterTraining.searchUser();
	});
	$('#assessmentRegisterTraining').find("#s_gwamokCd").on("keydown", function(e) {
		// 사용자검색 실행
		if (e.keyCode == 13) assessmentRegisterTraining.searchSubject();
	});
	// 검색조건: 사용자 검색 버튼
	$('#assessmentRegisterTraining').find("#s_btnSearchUser").on("click", function(e) {
		// 사용자검색 실행
		assessmentRegisterTraining.searchUser();
	});
	$('#assessmentRegisterTraining').find("#s_btnSearchGwamok").on("click", function(e) {
		// 사용자검색 실행
		assessmentRegisterTraining.searchSubject();
	});
	$('#assessmentRegisterTraining').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentRegisterTraining').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
		});
	});
	
	// 조회
	$('#assessmentRegisterTraining').find("#btnSelect01").on("click", function() {
		assessmentRegisterTraining.selectList01();
	});
	
});
//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentRegisterTraining = {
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
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		// 그리드 SelectBox 목록 저장할 변수
		//panjeongMethodList : [],
		
		initGridAll : function() {
			assessmentRegisterTraining.initGrid01();
			assessmentRegisterTraining.initGrid02();
			//assessmentRegisterTraining.initGrid03();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (assessmentRegisterTraining.dataView01) assessmentRegisterTraining.dataView01.destroy();
			if (assessmentRegisterTraining.grid01) assessmentRegisterTraining.grid01.destroy();

			assessmentRegisterTraining.columns01 = [
			  	{id: "no"				,name: "No."	,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gwamokNm"			,name: "과목명"	,field: "gwamokNm"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sebuGwajeNmF"		,name: "세부과제"	,field: "sebuGwajeNmF"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "pyeonggaMethodNm"	,name: "평가"		,field: "pyeonggaMethodNm"	,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "baejeom"			,name: "점수"		,field: "baejeom"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid01 = new Slick.Grid("#assessmentRegisterTraining-myGrid01", assessmentRegisterTraining.dataView01, assessmentRegisterTraining.columns01, assessmentRegisterTraining.options01);
			assessmentRegisterTraining.grid01.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTraining.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#assessmentRegisterTraining-myContainer01', // DOM element selector, can be an ID or a class name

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
			assessmentRegisterTraining.grid01.registerPlugin(assessmentRegisterTraining.resizer01);
		  	
			// 총 건수 초기화
		    $('#assessmentRegisterTraining').find('#rowCnt01').text("총 0 건");
		    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid01.updateRowCount();
				assessmentRegisterTraining.grid01.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});
			
			assessmentRegisterTraining.dataView01.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid01.invalidateRows(args.rows);
				assessmentRegisterTraining.grid01.render();
			});
			
			assessmentRegisterTraining.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTraining.dataView01.sort(comparer, args.sortAsc);
			});

			assessmentRegisterTraining.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentRegisterTraining.dataView01.items[args.row].stat = "U";
			});
			
			assessmentRegisterTraining.grid01.onClick.subscribe(function (e, args) {
			});
			
			assessmentRegisterTraining.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTraining.dataView01.getItem(args.rows[0]);
	
			});
		},
		
		initGrid02 : function() {
			if (assessmentRegisterTraining.dataView02) assessmentRegisterTraining.dataView02.destroy();
			if (assessmentRegisterTraining.grid02) assessmentRegisterTraining.grid02.destroy();

			assessmentRegisterTraining.columns02 = [
			  	{id: "rankCd"		,name: "등급"			,field: "rankCd"		,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "rankNm"		,name: "등급명"		,field: "rankNm"		,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "rankNaeyong"	,name: "등급별 평가기준"	,field: "rankNaeyong"	,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			  	{id: "baejeomByul"	,name: "배점비율"		,field: "baejeomByul"	,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid02 = new Slick.Grid("#assessmentRegisterTraining-myGrid02", assessmentRegisterTraining.dataView02, assessmentRegisterTraining.columns02, assessmentRegisterTraining.options02);
			assessmentRegisterTraining.grid02.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTraining.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#assessmentRegisterTraining-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			assessmentRegisterTraining.grid02.registerPlugin(assessmentRegisterTraining.resizer02);
			
			// 총 건수 초기화
		    $('#assessmentRegisterTraining').find('#rowCnt02').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid02.updateRowCount();
				assessmentRegisterTraining.grid02.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTraining').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			assessmentRegisterTraining.dataView02.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid02.invalidateRows(args.rows);
				assessmentRegisterTraining.grid02.render();
			});
			
			assessmentRegisterTraining.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentRegisterTraining.dataView02.sort(comparer, args.sortAsc);
			});

			assessmentRegisterTraining.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentRegisterTraining.dataView02.items[args.row].stat = "U";
			});
			
			assessmentRegisterTraining.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTraining.dataView02.getItem(args.rows[0]);
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			return new Promise((resolve, reject) => {
				// 훈련차수
				if ($('#assessmentRegisterTraining').find('#s_hunryeonChasu').val() == null || $('#assessmentRegisterTraining').find('#s_hunryeonChasu').val() == 0) {
					warningModal.show("확인", "훈련차수를 선택하세요.");
					return;
				}
			
				var ajaxOption = {
						url : contextRoot + "/assessment/cadet/grade/registerTraining/selectSubjectList.do",
						data : {
							s_year			: $('#assessmentRegisterTraining').find("#s_year").val(),
							s_gwajeongGb	: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
							s_hunryeonChasu	: $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
							s_userId		: $('#assessmentRegisterTraining').find("#s_userId").val(),
							adminYn			: "${LoginUserVO.assessmentAdminYn}",
							userId			: "${LoginUserVO.userId}",
						},
						success : assessmentRegisterTraining.selectListCallback01
					};
					ajaxRequest(ajaxOption);
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentRegisterTraining.initGrid01();
			
			assessmentRegisterTraining.data01 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < assessmentRegisterTraining.data01.length; i++){
				assessmentRegisterTraining.data01[i].stat 	= "R";
				assessmentRegisterTraining.data01[i].id 	= "id_" + i;
				assessmentRegisterTraining.data01[i].no 	= i + 1;
				assessmentRegisterTraining.data01[i].sort 	= (assessmentRegisterTraining.data01[i].sort) ? assessmentRegisterTraining.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				assessmentRegisterTraining.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			assessmentRegisterTraining.dataView01.beginUpdate();
			assessmentRegisterTraining.dataView01.setItems(assessmentRegisterTraining.data01);
			assessmentRegisterTraining.dataView01.endUpdate();
			
			assessmentRegisterTraining.grid01.setFocus();
			assessmentRegisterTraining.grid01.invalidate();
			
			// 첫번째 Row 선택
			assessmentRegisterTraining.grid01.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// 사용자 검색
		//---------------------------------------------------
		searchUser : function() {
			// 사용자 입력값 있으면 사용자검색창 조회조건 설정
			if ($('#assessmentRegisterTraining').find('#s_userId').val().trim() != "") {
				$("#searchUserModal").find("#s_userNm").val($('#assessmentRegisterTraining').find('#s_userId').val().trim());
			}
			
			// 사용자검색 모달 열기
			openModalPopup("searchUserModal");
			
			$("#searchUserModal").find(".confirm").off("click").on("click", function() {
				if (!searchUserModal.setReturnItem()) return;
				
				$('#assessmentRegisterTraining').find('#s_userId').val(searchUserModal.returnItem.userId);
				$('#assessmentRegisterTraining').find('#s_userNm').val(searchUserModal.returnItem.userNm);
				
				closeModalPopup("searchUserModal");
			});
		},
		
		//---------------------------------------------------
		// 과목 검색
		//---------------------------------------------------
		searchSubject : function() {
			// 과목 입력값 있으면 과목검색창 조회조건 설정
			if ($('#assessmentRegisterTraining').find('#s_gwamokCd').val().trim() != "") {
				$("#searchSubjectModal").find("#s_gwamokNm").val($('#assessmentRegisterTraining').find('#s_gwamokCd').val().trim());
			}
			
			// 사용자검색 모달 열기
			openModalPopup("searchSubjectModal");
			
			$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
				if (!searchSubjectModal.setReturnItem()) return;
				
				$('#assessmentRegisterTraining').find('#s_gwamokCd').val(searchSubjectModal.returnItem.gwamokCd);
				$('#assessmentRegisterTraining').find('#s_gwamokNm').val(searchSubjectModal.returnItem.gwamokNm);
				
				closeModalPopup("searchSubjectModal");
			});
		},
}
</script>
