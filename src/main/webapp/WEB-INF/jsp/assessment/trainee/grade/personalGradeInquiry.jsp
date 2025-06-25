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
<jsp:include page="./popup/objectionTaskManage.jsp" />

<div class="page-content" id="assessmentPersonalGradeInquiry" style="padding: 0.25rem 3px 3px 3px">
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
	  <div class="card-body py-2 px-3">
	    
	    <!-- 상단: 훈련년도 ~ 훈련구분 -->
	    <div class="row align-items-center g-2 mb-2">
	      <div class="col-auto">
	        <input type="number" class="form-control form-control-sm text-center" name="s_year" id="s_year"
	               maxlength="4" value="${SYSDATE.substring(0, 4)}" title="연도 입력" placeholder="훈련년도" />
	      </div>
	
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
	          <option>과정구분</option>
	        </select>
	      </div>
	
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련차수 선택"></select>
	      </div>
	
	      <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
	      </div>
	      
	       <div class="col-auto">
	        <select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="중대 선택"></select>
	      </div>
	      
	      <div class="col-md-auto">
	        <button type="button" class="btn btn-sm btn-outline-primary ms-2" id="btnSelect01">
	          <i class="bx bx-search"></i> 조회
	        </button>
	      </div>
	    </div>
	
	    <!-- 하단: 성명/번호 ~ 체크박스 ~ 조회 버튼 -->
	    <div class="row align-items-center g-2">
	      <div class="col-md-auto">
	        <div class="input-group input-group-sm">
	          <input type="text" class="form-control text-center" name="s_sagwanNo" id="s_sagwanNo" placeholder="성명/번호" />
	          <button class="btn btn-outline-secondary" type="button" id="btnSelect04">
	            <i class="bx bx-search"></i>
	          </button>
	        </div>
	      </div>
	
	      <div class="col-md-auto">
	        <input type="text" class="form-control form-control-sm text-center" name="s_kname" id="s_kname" placeholder="이름" />
	      </div>
	
	      <div class="col-md-auto" hidden>
	        <div class="form-check ms-2">
	          <input class="form-check-input" type="checkbox" value="Y" id="s_no_chk" name="s_no_chk" checked>
	          <label class="form-check-label" for="s_no_chk">성적 미확인 과목만 조회</label>
	        </div>
	      </div>
	
	      
	    </div>
	
	  </div>
	</div>

	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex align-items-center">
				  <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
				  <div class="ms-1">
				    과목별 이수 성적 조회
				    <span style="color: red; font-size: 13px; margin-left: 5px;">
				      (성적을 확인하신 후 '이의제기'를 클릭하세요)
				    </span>
				  </div>
				</div>
				<div class="col-sm-2 text-end ms-auto" id="rowCnt01" style="margin-right: 25px;">총 0 건</div>
			
				<div class="row align-items-center mb-2">
					<div class="col-sm d-flex" id="assessmentPersonalGradeInquiry-myContainer01">
						<div id="assessmentPersonalGradeInquiry-myGrid01" class="slick-container alpine-theme" ></div>
					</div>
				</div>
			</div>
			<!-- 그리드와 동기화할 폼 영역 -->
			<div class="row" hidden>
			  <div class="col-sm-6">
				<div class="row" id="detailArea">
						<div class="row align-items-center">
							<div class="col-sm-auto d-flex mb-2">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">과목별 평가점검표 조회</div>
							</div>
						</div>
						<div class="row" style="padding-right: 0px; padding-bottom: 0px;">
							<form class="col-sm" name="detailForm" id="detailForm" style="padding-right: 0px;">
								<input type="hidden" name="id" id="id" />
								<input type="hidden" name="stat" id="stat" />
								<!-- SQL 모든 컬럼 존재해야 함 -->
								<input type="hidden" name="daeCd" id="daeCd" />
								<input type="hidden" name="soCd" id="soCd" />
								
								<!-- 그리드 수정 가능하여 양방향 동기화되어야 하는 경우 table onClick 이벤트에 그리드 변경사항 반영하는 스크립트 추가해야 함 -->
								<table class="table table-bordered border-secondary-subtle text-center align-middle"
								       onclick="assessmentPersonalGradeInquiry.grid01.getEditController().commitCurrentEdit();">
								  <tr>
								    <td class="table-primary" colspan="1" style="width: 15%;">과제명</td>
								    <td colspan="1" style="width: 35%;">
								      <input class="form-control form-control-sm" name="sebuGwajeNm" id="sebuGwajeNm" readonly 
								             onchange="assessmentPersonalGradeInquiry.formDataToGrid();" />
								    </td>
								    <td class="table-primary" colspan="1" style="width: 15%;">평가배점</td>
								    <td colspan="1" style="width: 35%;">
								      <input class="form-control form-control-sm" name="baejeom" id="baejeom" readonly 
								             onchange="assessmentPersonalGradeInquiry.formDataToGrid();" />
								    </td>
								  </tr>
								
								  <tr>
								    <td class="table-primary" colspan="1">입력방법</td>
								    <td colspan="3">
								      <input class="form-control form-control-sm" name="inputMethodNm" id="inputMethodNm" readonly 
								             onchange="assessmentPersonalGradeInquiry.formDataToGrid();" />
								    </td>
								  </tr>
								
								  <tr>
								    <td class="table-primary" colspan="1">평가기준</td>
								    <td colspan="3">
								      <input class="form-control form-control-sm" name="pyeonggaNaeyong2" id="pyeonggaNaeyong2" readonly 
								             onchange="assessmentPersonalGradeInquiry.formDataToGrid();" />
								    </td>
								  </tr>
								</table>
							</form>
						</div>
					</div>
				</div>
					
					
				<div class="col-sm-6">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가등급 조회</div>
						</div>
					<div class="row align-items-center mb-2">
						<div class="row align-items-center mb-2">
							<div class="col-sm d-flex" id="assessmentPersonalGradeInquiry-myContainer03">
								<div id="assessmentPersonalGradeInquiry-myGrid03" class="slick-container alpine-theme" ></div>
							</div>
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
	assessmentPersonalGradeInquiry.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentPersonalGradeInquiry.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	
	// 과정구분
	$('#assessmentPersonalGradeInquiry').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentPersonalGradeInquiry').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentPersonalGradeInquiry').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentPersonalGradeInquiry').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 훈련구분
    $('#assessmentPersonalGradeInquiry').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	});
	
 	// 중대구분
    $('#assessmentPersonalGradeInquiry').find("#s_hunryeonGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentPersonalGradeInquiry').find('#s_psJungdae').setCommonCodeList({
	    	 daeCd       : 'EE160'
	    	,sayongYn	 : 'Y'
	        ,item01      : $('#assessmentPersonalGradeInquiry').find("#s_hunryeonGb").val()
	        ,optionLabel : "중대 선택"
		});
	});
	

	$('#assessmentPersonalGradeInquiry').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentPersonalGradeInquiry').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentPersonalGradeInquiry').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentPersonalGradeInquiry').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentPersonalGradeInquiry').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentPersonalGradeInquiry').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentPersonalGradeInquiry').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentPersonalGradeInquiry').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	
	// 검색조건: 처리상태
	$('#assessmentPersonalGradeInquiry').find('#s_jeongjeongGb').setCommonCodeList({
	     daeCd  	 : 'AA150'
	    ,sayongYn 	 : "Y"
	    ,optionLabel : "처리상태"
	});
	
	
	// 조회
	$('#assessmentPersonalGradeInquiry').find("#btnSelect01").on("click", function() {
		$('#detailForm')[0].reset();
		assessmentPersonalGradeInquiry.selectList01();
	});
	// 저장
	$('#assessmentPersonalGradeInquiry').find("#btnSave02").on("click", function() {
		assessmentPersonalGradeInquiry.dataSave02();
	});
	
	// 저장
	$('#assessmentPersonalGradeInquiry').find("#btnSelect04").on("click", function() {
		assessmentPersonalGradeInquiry.selectList04();
	});
	
	//---------------------------------------------------
	// 체크박스 불러오기
	//---------------------------------------------------
	 document.getElementById("s_no_chk").addEventListener("change", function () {
	    const isChecked = this.checked;
	    const value = isChecked ? "Y" : "N";
	    console.log("선택된 값:", value);
	  });

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentPersonalGradeInquiry.selectList01();
	
	
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var assessmentPersonalGradeInquiry = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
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
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	options02 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: false,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	

	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		// 해당 데이터의 stat="R" 이면 "U"로 변경
		if ($('#assessmentPersonalGradeInquiry').find('#detailForm').find('#stat').val() == "R") $('#assessmentPersonalGradeInquiry').find('#detailForm').find('#stat').val('U');

		assessmentPersonalGradeInquiry.dataView01.updateItem($('#assessmentPersonalGradeInquiry').find('#detailForm').find('#id').val() , $('#assessmentPersonalGradeInquiry').find('#detailForm').serializeFormData());
		assessmentPersonalGradeInquiry.grid01.render();
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		assessmentPersonalGradeInquiry.initGrid01();
		//assessmentPersonalGradeInquiry.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (assessmentPersonalGradeInquiry.dataView01) assessmentPersonalGradeInquiry.dataView01.destroy();
		if (assessmentPersonalGradeInquiry.grid01) assessmentPersonalGradeInquiry.grid01.destroy();

		  // Define the columns to match the fields in the resultList
	    assessmentPersonalGradeInquiry.columns01 = [
	    	{ id: "no", name: "No", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gwajeNoNm", name: "훈련과제", field: "gwajeNoNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "sebuGwajeNm", name: "세부과제", field: "sebuGwajeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "hwansanJeomsu", name: "점수", field: "hwansanJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "baejeom", name: "평가배점", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "rankHwansan", name: "등급", field: "rankHwansan", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	
	    	{
	    		  id: "actionButtons",
	    		  name: "성적확인",
	    		  field: "actionButtons",
	    		  minWidth: 120,
	    		  cssClass: "text-center",
	    		  resizable: false,
	    		  sortable: false,
	    		  formatter: function (row, cell, value, columnDef, dataContext) {
	    		    return `
			        <button type="button"
			                //class="btn btn-sm btn-primary me-1 action-btn"
			                class="btn btn-sm btn-outline-primary ms-2 action-btn"
			                data-action="APPEAL">이의제기</button>
	    		    `;
	    		  }
	    	},
	    	
	    	//{ id: "sincheongBtn2"	,name: "검색"		,field: "sincheongBtn2"	,minWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false							,formatter: Slick.Formatters.ButtonSearch},
	    	//{ id: "sincheongBtn"	,name: "검색"		,field: "sincheongBtn"	,minWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false								,formatter: Slick.Formatters.ButtonSearch},
	    	//{ id: "sincheongBtn3"	,name: "검색"		,field: "sincheongBtn3"	,minWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false							,formatter: Slick.Formatters.ButtonSearch},
	    	
	    	{ id: "jeongjeongGbNm", name: "정정구분", field: "jeongjeongGbNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "sincheongSayu", name: "이의신청", field: "sincheongSayu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "jeongjeongNaeyong", name: "이의신청결과", field: "jeongjeongNaeyong", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
		];

		// instantiate SlickGrid and SlickDataView
		assessmentPersonalGradeInquiry.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentPersonalGradeInquiry.grid01 = new Slick.Grid("#assessmentPersonalGradeInquiry-myGrid01", assessmentPersonalGradeInquiry.dataView01, assessmentPersonalGradeInquiry.columns01, assessmentPersonalGradeInquiry.options01);
		assessmentPersonalGradeInquiry.grid01.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#assessmentPersonalGradeInquiry').find('#detailArea').height();
		assessmentPersonalGradeInquiry.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentPersonalGradeInquiry-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 23 + detailAreaHeight,  // defaults to 20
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
		assessmentPersonalGradeInquiry.grid01.registerPlugin(assessmentPersonalGradeInquiry.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentPersonalGradeInquiry').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentPersonalGradeInquiry.createHeaderRow01) assessmentPersonalGradeInquiry.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentPersonalGradeInquiry.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentPersonalGradeInquiry.grid01.updateRowCount();
			assessmentPersonalGradeInquiry.grid01.render();
			
			// 총 건수 표시
			$('#assessmentPersonalGradeInquiry').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentPersonalGradeInquiry.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentPersonalGradeInquiry.grid01.invalidateRows(args.rows);
			assessmentPersonalGradeInquiry.grid01.render();
		});
		
		assessmentPersonalGradeInquiry.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentPersonalGradeInquiry.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentPersonalGradeInquiry.grid01.onCellChange.subscribe(function (e, args) {
	    	// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentPersonalGradeInquiry.dataView01.items[args.row].stat = "U";
			
			// 현재 Row의 상세정보 표출
			$('#assessmentPersonalGradeInquiry').find('#detailForm').setDataToForm(args.item);
		});
		
		assessmentPersonalGradeInquiry.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = assessmentPersonalGradeInquiry.dataView01.getItem(args.rows[0]);
	
			// 부서 하위리스트 조회
			setTimeout(function() {
						assessmentPersonalGradeInquiry.selectList02(item);
						}, 100);
			assessmentPersonalGradeInquiry.selectedItem = item;
	    	
			// 현재 Row의 상세정보 표출
			$('#assessmentPersonalGradeInquiry').find('#detailForm').setDataToForm(item);
			
	    	
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		assessmentPersonalGradeInquiry.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = assessmentPersonalGradeInquiry.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "soCd") return false;	// 코드
	    	}
		});
		
		// 이벤트 중복 방지 후 클릭 이벤트 바인딩
		$(document).off("click", ".action-btn");
		$(document).on("click", ".action-btn", function () {
		  const action = $(this).data("action"); // 버튼 종류 확인: OK / APPEAL / CANCEL

		  if (action === "OK") {
		    console.log("이상없음 버튼 클릭됨");
		  } else if (action === "APPEAL") {
		    console.log("이의제기 버튼 클릭됨");
		    var item = assessmentPersonalGradeInquiry.selectedItem;
		    console.log(item, "아이템 클릭12");
		 // jQuery 사용 시
		 	console.log(objectionTaskManageModal, "이의제기 모달모"); // 전체 객체 확인
		    console.log($('#objectionTaskManageModal').length > 0 ? '✅ 모달 있음' : '❌ 모달 없음');
		 
		    // 모달 열기
		    openModalPopup("objectionTaskManageModal");
		    
		    objectionTaskManageModal.setParamItem(item);

		    setTimeout(() => {
		        $('#objectionTaskManageModal').modal('show'); // 강제 show
		    }, 100);
		    

		  } else if (action === "CANCEL") {
		    console.log("성적확인취소 버튼 클릭됨");
		  }
		});
	},

	
	
	initGrid02 : function() {
		if (assessmentPersonalGradeInquiry.dataView02) assessmentPersonalGradeInquiry.dataView02.destroy();
		if (assessmentPersonalGradeInquiry.grid02) assessmentPersonalGradeInquiry.grid02.destroy();

		  // Define the columns to match the fields in the resultList
	    assessmentPersonalGradeInquiry.columns01 = [
	    	{ id: "no", name: "No", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gwajeNoNm", name: "훈련과제", field: "gwajeNoNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "sebuGwajeNm", name: "세부과제", field: "sebuGwajeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "baejeom", name: "평가배점", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "sebuGwajeNm", name: "훈련과제", field: "sebuGwajeNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "befJeomsu", name: "취득점수", field: "befJeomsu", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "userNm", name: "확인자", field: "userNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "jeongjeongGbNm", name: "진행상태", field: "jeongjeongGbNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
		];

		// instantiate SlickGrid and SlickDataView
		assessmentPersonalGradeInquiry.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		assessmentPersonalGradeInquiry.grid01 = new Slick.Grid("#assessmentPersonalGradeInquiry-myGrid01", assessmentPersonalGradeInquiry.dataView01, assessmentPersonalGradeInquiry.columns01, assessmentPersonalGradeInquiry.options01);
		assessmentPersonalGradeInquiry.grid01.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#assessmentPersonalGradeInquiry').find('#detailArea').height();
		assessmentPersonalGradeInquiry.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#assessmentPersonalGradeInquiry-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 23 + detailAreaHeight,  // defaults to 20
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
		assessmentPersonalGradeInquiry.grid01.registerPlugin(assessmentPersonalGradeInquiry.resizer01);
	  	
		// 총 건수 초기화
	    $('#assessmentPersonalGradeInquiry').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (assessmentPersonalGradeInquiry.createHeaderRow01) assessmentPersonalGradeInquiry.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		assessmentPersonalGradeInquiry.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			assessmentPersonalGradeInquiry.grid01.updateRowCount();
			assessmentPersonalGradeInquiry.grid01.render();
			
			// 총 건수 표시
			$('#assessmentPersonalGradeInquiry').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		assessmentPersonalGradeInquiry.dataView01.onRowsChanged.subscribe(function (e, args) {
			assessmentPersonalGradeInquiry.grid01.invalidateRows(args.rows);
			assessmentPersonalGradeInquiry.grid01.render();
		});
		
		assessmentPersonalGradeInquiry.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    assessmentPersonalGradeInquiry.dataView01.sort(comparer, args.sortAsc);
		});

		assessmentPersonalGradeInquiry.grid01.onCellChange.subscribe(function (e, args) {
	    	// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") assessmentPersonalGradeInquiry.dataView01.items[args.row].stat = "U";
			
			// 현재 Row의 상세정보 표출
			$('#assessmentPersonalGradeInquiry').find('#detailForm').setDataToForm(args.item);
		});
		
		assessmentPersonalGradeInquiry.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = assessmentPersonalGradeInquiry.dataView01.getItem(args.rows[0]);
	
			// 부서 하위리스트 조회
			setTimeout(function() {
						assessmentPersonalGradeInquiry.selectList02(item);
						}, 100);
			assessmentPersonalGradeInquiry.selectedItem = item;
	    	
			// 현재 Row의 상세정보 표출
			$('#assessmentPersonalGradeInquiry').find('#detailForm').setDataToForm(item);
			
	    	
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		assessmentPersonalGradeInquiry.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = assessmentPersonalGradeInquiry.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "soCd") return false;	// 코드
	    	}
		});
	},
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		// 훈련차수
		if ($('#assessmentPersonalGradeInquiry').find('#s_sagwanNo').val() == null || $('#assessmentPersonalGradeInquiry').find('#s_sagwanNo').val() == 0) {
			dangerModal.show("확인", "후보생을 반드시 선택하세요.");
			return;
		}
	
		var s_year			= $('#assessmentPersonalGradeInquiry').find("#s_year").val();
		var s_gwajeongGb	= $('#assessmentPersonalGradeInquiry').find("#s_gwajeongGb").val();
		var s_hunryeonChasu	= $('#assessmentPersonalGradeInquiry').find("#s_hunryeonChasu").val();
		
		console.log(s_year, s_gwajeongGb, s_hunryeonChasu);
		
		var ajaxOption = {
				url : contextRoot + "/assessment/trainee/grade/selectPersonalGradeInquiryList.do",
				data : {
					s_year			: $('#assessmentPersonalGradeInquiry').find("#s_year").val(),
					s_gwajeongGb	: $('#assessmentPersonalGradeInquiry').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#assessmentPersonalGradeInquiry').find("#s_hunryeonChasu").val(),
					s_sagwanNo		: $('#assessmentPersonalGradeInquiry').find("#s_sagwanNo").val(),
					s_psJungdae		: $('#assessmentPersonalGradeInquiry').find("#s_psJungdae").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : assessmentPersonalGradeInquiry.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		assessmentPersonalGradeInquiry.initGrid01();
		
		assessmentPersonalGradeInquiry.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < assessmentPersonalGradeInquiry.data01.length; i++){
			assessmentPersonalGradeInquiry.data01[i].stat 	= "R";
			assessmentPersonalGradeInquiry.data01[i].id 	= "id_" + i;
			assessmentPersonalGradeInquiry.data01[i].no 	= i + 1;
			assessmentPersonalGradeInquiry.data01[i].sort 	= (assessmentPersonalGradeInquiry.data01[i].sort) ? assessmentPersonalGradeInquiry.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		assessmentPersonalGradeInquiry.dataView01.beginUpdate();
		assessmentPersonalGradeInquiry.dataView01.setItems(assessmentPersonalGradeInquiry.data01);
		assessmentPersonalGradeInquiry.dataView01.endUpdate();
		
		assessmentPersonalGradeInquiry.grid01.setFocus();
		assessmentPersonalGradeInquiry.grid01.invalidate();
		
		// 첫번째 Row 선택
		assessmentPersonalGradeInquiry.grid01.setActiveCell(0, 1);
	},
	
	
	selectList02 : function(item) {
		console.log(item, "item ///")
		var ajaxOption = {
				url : contextRoot + "/assessment/trainee/grade/selectGradeInquiryList2.do",
				data : item,
				success : assessmentPersonalGradeInquiry.selectListCallback02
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
	
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		
	var item = assessmentPersonalGradeInquiry.selectedItem;
	
	// 처리결과
	if (item == null || item === "") {
			warningModal.show("확인", "저장할 내역이 없습니다.");
		
		return false;
	}
		
		item.jeongjeongGbS = $('input[name="jeongjeongGbS"]:checked').val(); // 처리결과
		item.aftJeomsu1 = $('#aftJeomsu1').val();                             // 정정점수
		item.jeongjeongNaeyong = $('#jeongjeongNaeyong').val();             // 처리내용
		
		
		console.log(item, "667788")
	    if (!item) {
	    	//warningModal.show("확인", "저장할 내역이 없습니다.");
	        return;
	    }
		
		// 변경사항 반영
		assessmentPersonalGradeInquiry.grid01.getEditController().commitCurrentEdit();
		var data = [], dataDetail01 = [], dataDetail02 = [];
		if (!assessmentPersonalGradeInquiry.checkValid01(data)) return;

		//if ((data.length + dataDetail01.length + dataDetail02.length) == 0) {
		//	warningModal.show("확인", "저장할 데이터가 없습니다.");
		//	return;
		//}
		
		
		
		
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
	    
		var ajaxOption = {
				url : contextRoot + "/assessment/trainee/grade/updateGradeInquiry.do",
				data : item ,
				success : assessmentPersonalGradeInquiry.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		var activeRow01 = assessmentPersonalGradeInquiry.grid01.activeRow;
		
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			setTimeout(function() {
				assessmentPersonalGradeInquiry.selectList01(assessmentPersonalGradeInquiry.grid01.data.items[activeRow01]);
			}, 200);
			//setTimeout(function() {
			//	assessmentRegisterTaskInstructor.selectList03(assessmentRegisterTaskInstructor.grid01.data.items[activeRow01]);
			//}, 300);
			
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
		
	},
	

	checkValid01 : function(data) {
		
		var item = assessmentPersonalGradeInquiry.selectedItem;
		
		
		const jeongjeongGbS = $('input[name="jeongjeongGbS"]:checked').val(); // 처리결과
		const aftJeomsu1 = $('#aftJeomsu1').val();                             // 정정점수
		const jeongjeongNaeyong = $('#jeongjeongNaeyong').val();             // 처리내용
		
		console.log(jeongjeongGbS, aftJeomsu1, jeongjeongNaeyong);
		

		
		// 처리결과
		if (jeongjeongGbS == null || jeongjeongGbS === "") {
				warningModal.show("확인", "처리결과를 선택하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentGradeInquiry').find('#detailForm').find('#jeongjeongGbS').focus();
				});
			
			return false;
		}
		
		// 처리결과
		if (jeongjeongGbS === "03" || jeongjeongGbS === "04") {
				warningModal.show("확인", "수정할 수 없습니다.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentGradeInquiry').find('#detailForm').find('#jeongjeongGbS').focus();
				});
			
			return false;
		}
		

		// 처리내용
		if (jeongjeongGbS == "02" || jeongjeongGbS == "01") {

			if (jeongjeongNaeyong == null || jeongjeongNaeyong === "") {
					warningModal.show("확인", "처리내용 입력하세요.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						$('#assessmentGradeInquiry').find('#detailForm').find('#jeongjeongNaeyong').focus();
					});
				
					return false;
			}
			
			if (aftJeomsu1 == "" || aftJeomsu1 === 0) {
				warningModal.show("확인", "(변경) 정정 점수를 입력하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentGradeInquiry').find('#detailForm').find('#aftJeomsu1').focus();
				});
				return false;
			}
			
			
			if (item.orgBaejeom < aftJeomsu1) {
				warningModal.show("해당 세부과제의 배점을 초과할 수 없습니다. 세부과제 배점:", item.orgBaejeom);
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#assessmentGradeInquiry').find('#detailForm').find('#aftJeomsu1').focus();
				});
				return false;
			}
			

		}

		// 그리드01 현재 Row
		//var activeRow01 = assessmentRegisterTaskInstructor.grid01.activeRow;
		//var itemdata = assessmentRegisterTaskInstructor.grid01.data.items[activeRow01];
		//var item = {...itemdata, panjeongMethod : panjeongMethod, gijunBiyul : gijunBiyulStr};
		//data.push(item);
		return true;
	},
	
	
	selectList04 : function() {
		openModalPopup('searchCadetModal');
		$("#searchCadetModal").find(".confirm").on("click", function(e) {
			if (searchCadetModal.setReturnItem()) {
				var returnItem = searchCadetModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentPersonalGradeInquiry').find("#s_sagwanNo").val(returnItem.hakbeon);
				$('#assessmentPersonalGradeInquiry').find("#s_kname").val(returnItem.kname);
				closeModalPopup('searchCadetModal');
			}
		});
	},
	
	

	
	

};
</script>