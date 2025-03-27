<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="page-content" id="assessmentRegisterTaskInstructor" style="padding: 10px 3px 3px 3px">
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
<!-- 				<div class="col-sm-auto"> -->
<!-- 					<input type="text" class="form-control form-control-sm" placeholder="작성부서 입력" name="s_jakseongBuseoCd" id="s_jakseongBuseoCd" title="작성부서명 입력" /> -->
<!-- 				</div> -->
				<div class="col-sm-2">
					<input type="number" size="6" maxlength="6" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
				</div>
			</div>
		</div>
	</div>
	
	
	<div class="row">
  <!-- 평가과목 -->
  <div class="col-sm-6">
    <div class="card mb-1">
      <div class="card-body" style="padding: 8px;">
        <div class="row align-items-center mb-2">
          <div class="col-sm-6 d-flex">
            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
            <div class="ms-1">평가과목</div>
          </div>
        </div>
        <div class="row align-items-center">
          <div class="col-sm d-flex" id="assessmentRegisterTaskInstructor-myContainer01">
            <div id="assessmentRegisterTaskInstructor-myGrid01" class="slick-container alpine-theme"></div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- 평가과목 상세정보 -->
	 <div class="col-sm-6">
	    <div class="card mb-1">
	        <div class="card-body" style="padding: 8px;">
	            <div class="row align-items-center mb-2">
	                <div class="col-sm-6 d-flex">
	                    <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
	                    <div class="ms-1">평가과목 상세정보</div>
	                </div>
	                <div class="col-sm-6 d-flex justify-content-end gap-2">
	                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGwagecopy01" style="white-space: nowrap;"><i class="bx bx-plus"></i> 과제 및 점검표 복사</button>
	                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01" style="white-space: nowrap;"><i class="bx bx-plus"></i> 행추가</button>
	                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01" style="white-space: nowrap;"><i class="bx bx-trash"></i> 행삭제</button>
	                    <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01" style="white-space: nowrap;"><i class="bx bx-save"></i> 저장</button>
	                </div>  
	            </div>
	            <div class="card mb-1">
					  <p style="color: red;">- 판정방법이 합불제일 경우 합격기준 비율, 등급제일 경우 세부 등급기준표를 반드시 입력하여야 합니다. </p>
					  <p>- 합불제 : 평가성적에 따라서 합격, 불합격 여부를 판정</p>
					  <p>- 이수제 : 해당 과목 이수, 미이수 여부만을 판정 (배점이 없는 과목)</p>
					  <p>- 등급제 : 과목별 총 취득점수의 구간에 따라 등급과 환산점수를 부여</p>
				</div>	
				
			    
	            <div class="row align-items-center">
	                 <div class="ms-1"><i class="bx bx-right-arrow"></i>평가 등급 및 기준범위관리</div>
	                 <div class="col-sm d-flex" id="assessmentRegisterTaskInstructor-myContainer03">
	                    <div id="assessmentRegisterTaskInstructor-myGrid03" class="slick-container alpine-theme"></div>
	                </div>
	            </div>
	            
	            <div class="row align-items-center">
    <!-- 제목 및 버튼 그룹 -->
			    <div class="d-flex justify-content-between align-items-center">
			        <span class="ms-1"><i class="bx bx-right-arrow"></i>평가과목별 과제목록</span>
			        <div>
			            <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02" style="white-space: nowrap;">
			                <i class="bx bx-plus"></i> 행추가
			            </button>
			            <button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02" style="white-space: nowrap;">
			                <i class="bx bx-trash"></i> 행삭제
			            </button>
			        </div>
			    </div>
			
			    <!-- 그리드 컨테이너 -->
			    <div class="col-sm d-flex" id="assessmentRegisterTaskInstructor-myContainer02">
			        <div id="assessmentRegisterTaskInstructor-myGrid02" class="slick-container alpine-theme"></div>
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
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentRegisterTaskInstructor').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val()
		});
	});
	// 검색조건: 과정구분 변경
	/* $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentRegisterTaskInstructor').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentRegisterTaskInstructor').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val()
		});
	}); */
	
	$('#assessmentRegisterTaskInstructor').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentRegisterTaskInstructor').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentRegisterTaskInstructor').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val()
			});
   		}
	});  
	
	
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#assessmentRegisterTaskInstructor").find("#btnSelect01").on("click", function() {
		assessmentRegisterTaskInstructor.selectList01();
		assessmentRegisterTaskInstructor.selectList02();
		//assessmentRegisterTaskInstructor.selectList03();
		assessmentRegisterTaskInstructor.selectForm01();
	});
	
	// 추가 1
	$('#assessmentRegisterTaskInstructor').find("#btnAdd01").on("click", function() {
		assessmentRegisterTaskInstructor.rowAdd01();
	});
	
	// 저장 1
	$('#assessmentRegisterTaskInstructor').find("#btnSave01").on("click", function() {
		assessmentRegisterTaskInstructor.dataSave01();
	});
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	assessmentRegisterTaskInstructor.selectList01();
	assessmentRegisterTaskInstructor.selectList02();
	assessmentRegisterTaskInstructor.selectList03();
	assessmentRegisterTaskInstructor.selectForm01();
});


//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentRegisterTaskInstructor = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	resizer03 : null,
	pagination01 : null,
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
		//createPreHeaderPanel: true,	// 헤더 grouping 사용하는 경우 true (default: false)
	    //showPreHeaderPanel: true,		// 단일행 헤더 grouping 사용인 경우 false, 2개행 헤더인 경우 true (default: false)
	    //preHeaderPanelHeight: 30,		// 2개행 헤더 사용하는 경우 상단 행 높이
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
	initGrid01: function() {
    if (assessmentRegisterTaskInstructor.dataView01) assessmentRegisterTaskInstructor.dataView01.destroy();
    if (assessmentRegisterTaskInstructor.grid01) assessmentRegisterTaskInstructor.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentRegisterTaskInstructor.columns01 = [
    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false, editor: Slick.Editors.Text },
    	{ id: "gwamokGbNm", name: "과목구분", field: "gwamokGbNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
    	{ id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false, editor: Slick.Editors.Text },
	];

    // Instantiate SlickGrid and SlickDataView
    assessmentRegisterTaskInstructor.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentRegisterTaskInstructor.grid01 = new Slick.Grid("#assessmentRegisterTaskInstructor-myGrid01", assessmentRegisterTaskInstructor.dataView01, assessmentRegisterTaskInstructor.columns01, assessmentRegisterTaskInstructor.options01);
    assessmentRegisterTaskInstructor.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentRegisterTaskInstructor.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentRegisterTaskInstructor-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentRegisterTaskInstructor.grid01.registerPlugin(assessmentRegisterTaskInstructor.resizer01);
 // grid01의 행 클릭 이벤트 핸들러 추가
    	assessmentRegisterTaskInstructor.grid01.onClick.subscribe(function(e, args) {
	        console.log("✔ 행 클릭 이벤트 발생!");
	        var activeRow = args.row;
	        console.log("클릭된 행 번호:", activeRow);
	        console.log("선택된 행 데이터:", assessmentRegisterTaskInstructor.grid01.getDataItem(activeRow));
	
	        // 행 클릭 시 selectList02 함수 호출
	        assessmentRegisterTaskInstructor.selectList02(activeRow);
	        assessmentRegisterTaskInstructor.selectList03(activeRow);
	    });
	},
	
	
	
	initGrid02: function() {
	    if (assessmentRegisterTaskInstructor.dataView02) assessmentRegisterTaskInstructor.dataView02.destroy();
	    if (assessmentRegisterTaskInstructor.grid02) assessmentRegisterTaskInstructor.grid02.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentRegisterTaskInstructor.columns02 = [
	    	{ id: "no", name: "No", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "gwajeCd", name: "과제코드", field: "gwajeCd", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gwajeNo", name: "과제번호", field: "gwajeNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gwajeNm", name: "과제명", field: "gwajeNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "baejeom", name: "배점", field: "baejeom", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "bigo", name: "비고", field: "bigo", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
		];

	    // Instantiate SlickGrid and SlickDataView
	    assessmentRegisterTaskInstructor.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
	    assessmentRegisterTaskInstructor.grid02 = new Slick.Grid("#assessmentRegisterTaskInstructor-myGrid02", assessmentRegisterTaskInstructor.dataView02, assessmentRegisterTaskInstructor.columns02, assessmentRegisterTaskInstructor.options02);
	    assessmentRegisterTaskInstructor.grid02.setSelectionModel(new Slick.RowSelectionModel());

	    // Resizer plugin for grid resizing
	    assessmentRegisterTaskInstructor.resizer02 = new Slick.Plugins.Resizer({
	        container: '#assessmentRegisterTaskInstructor-myContainer02',
	        rightPadding: 0,
	        bottomPadding: 90,
	        minHeight: 180,
	        minWidth: 300
	    });
	    assessmentRegisterTaskInstructor.grid02.registerPlugin(assessmentRegisterTaskInstructor.resizer02);
		},
	
	
	initGrid03: function() {
	    if (assessmentRegisterTaskInstructor.dataView03) assessmentRegisterTaskInstructor.dataView03.destroy();
	    if (assessmentRegisterTaskInstructor.grid03) assessmentRegisterTaskInstructor.grid03.destroy();

	    // Define the columns to match the fields in the resultList
	    assessmentRegisterTaskInstructor.columns03 = [
	    	{ id: "no", name: "No.", field: "no", minWidth: 60, cssClass: "text-center", resizable: false, sortable: false },
	    	{ id: "rankCd", name: "등급코드", field: "rankCd", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "rankNm", name: "등급명", field: "rankNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gijunUp", name: "이상", field: "gijunUp", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "gijunDown", name: "이하", field: "gijunDown", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "baejeomBiyul", name: "환산점수비율(%)", field: "baejeomBiyul", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	    	{ id: "rankNaeyong", name: "등급별 평가기준", field: "rankNaeyong", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
		];

	    // Instantiate SlickGrid and SlickDataView
	    assessmentRegisterTaskInstructor.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
	    assessmentRegisterTaskInstructor.grid03 = new Slick.Grid("#assessmentRegisterTaskInstructor-myGrid03", assessmentRegisterTaskInstructor.dataView03, assessmentRegisterTaskInstructor.columns03, assessmentRegisterTaskInstructor.options03);
	    assessmentRegisterTaskInstructor.grid03.setSelectionModel(new Slick.RowSelectionModel());

	    // Resizer plugin for grid resizing
	    assessmentRegisterTaskInstructor.resizer03 = new Slick.Plugins.Resizer({
	        container: '#assessmentRegisterTaskInstructor-myContainer03',
	        rightPadding: 0,
	        bottomPadding: 90,
	        minHeight: 180,
	        minWidth: 300
	    });
	    assessmentRegisterTaskInstructor.grid03.registerPlugin(assessmentRegisterTaskInstructor.resizer03);
		},
	
		
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/standard/selectRegisterTaskInstructorList.do",
	        data : { 
	        	chasu: $('#assessmentRegisterTaskInstructor').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentRegisterTaskInstructor').find("#s_year").val(),
	        	gwajeonggb: $('#assessmentRegisterTaskInstructor').find("#s_gwajeongGb").val(),
	        },
	        success : assessmentRegisterTaskInstructor.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectRegisterTaskInstructorList1:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectRegisterTaskInstructorList1:", resultList);    // 결과 리스트 확인
       
	    assessmentRegisterTaskInstructor.data01 = resultList;

	    for (var i = 0; i < assessmentRegisterTaskInstructor.data01.length; i++) {

	    	assessmentRegisterTaskInstructor.data01[i].stat = "R";
	    	assessmentRegisterTaskInstructor.data01[i].id = "id_" + i;
	    	assessmentRegisterTaskInstructor.data01[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectRegisterTaskInstructorList1:", assessmentRegisterTaskInstructor.data01); // Check the final mapped data
	    
	    assessmentRegisterTaskInstructor.dataView01.beginUpdate();
	    assessmentRegisterTaskInstructor.dataView01.setItems(assessmentRegisterTaskInstructor.data01);
	    assessmentRegisterTaskInstructor.dataView01.endUpdate();
	    
	    assessmentRegisterTaskInstructor.grid01.setFocus();
	    assessmentRegisterTaskInstructor.grid01.invalidate();
	},
	
	
	
	selectList02 : function(activeRow) {
		
	    var ajaxOption2 = {
	        url : contextRoot + "/assessment/assessment/standard/selectRegisterTaskInstructorList2.do",
	        data : { 
	        	row_NYEONDO: assessmentRegisterTaskInstructor.grid01.data.items[activeRow].nyeondo,
	        	row_GWAJEONG_GB: assessmentRegisterTaskInstructor.grid01.data.items[activeRow].gwajeongGb,
			    row_CHASU: assessmentRegisterTaskInstructor.grid01.data.items[activeRow].chasu,
			    row_GWAMOK_CD: assessmentRegisterTaskInstructor.grid01.data.items[activeRow].gwamokCd
	        	
	        },
	        success : assessmentRegisterTaskInstructor.selectListCallback02
	    };
	    ajaxRequest(ajaxOption2);
	},
	
	
	selectListCallback02 : function(responseData, resultList) {
		
	    console.log("응답 데이터_selectRegisterTaskInstructorList3:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectRegisterTaskInstructorList3:", resultList);    // 결과 리스트 확인
       
	    assessmentRegisterTaskInstructor.data02 = resultList;

	    for (var i = 0; i < assessmentRegisterTaskInstructor.data02.length; i++) {

	    	assessmentRegisterTaskInstructor.data02[i].stat = "R";
	    	assessmentRegisterTaskInstructor.data02[i].id = "id_" + i;
	    	assessmentRegisterTaskInstructor.data02[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectRegisterTaskInstructorList2:", assessmentRegisterTaskInstructor.data02); // Check the final mapped data
	    
	    assessmentRegisterTaskInstructor.dataView02.beginUpdate();
	    assessmentRegisterTaskInstructor.dataView02.setItems(assessmentRegisterTaskInstructor.data02);
	    assessmentRegisterTaskInstructor.dataView02.endUpdate();
	    
	    assessmentRegisterTaskInstructor.grid02.setFocus();
	    assessmentRegisterTaskInstructor.grid02.invalidate();
	},
	
	
	
	selectList03 : function(activeRow) {
		console.log("selectList03 호출됨");
		
	    var ajaxOption3 = {
	        url : contextRoot + "/assessment/assessment/standard/selectRegisterTaskInstructorList3.do",
	        data : { 
	        	row_NYEONDO: assessmentRegisterTaskInstructor.grid01.data.items[activeRow].nyeondo,
	        	row_GWAJEONG_GB: assessmentRegisterTaskInstructor.grid01.data.items[activeRow].gwajeongGb,
			    row_CHASU: assessmentRegisterTaskInstructor.grid01.data.items[activeRow].chasu,
			    row_GWAMOK_CD: assessmentRegisterTaskInstructor.grid01.data.items[activeRow].gwamokCd 	
	        },
	        success : assessmentRegisterTaskInstructor.selectListCallback03
	    };
	    ajaxRequest(ajaxOption3);
	},
	
	selectListCallback03 : function(responseData, resultList) {
		console.log("selectListCallback03 호출됨");
		
	    console.log("응답 데이터_selectRegisterTaskInstructorList3:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectRegisterTaskInstructorList3:", resultList);    // 결과 리스트 확인
       
	    assessmentRegisterTaskInstructor.data03 = resultList;

	    for (var i = 0; i < assessmentRegisterTaskInstructor.data03.length; i++) {

	    	assessmentRegisterTaskInstructor.data03[i].stat = "R";
	    	assessmentRegisterTaskInstructor.data03[i].id = "id_" + i;
	    	assessmentRegisterTaskInstructor.data03[i].no = i + 1; // Set the "No." field for display
	        
	       
	    }

	    console.log("Mapped selectRegisterTaskInstructorList3:", assessmentRegisterTaskInstructor.data03); // Check the final mapped data
	    
	    assessmentRegisterTaskInstructor.dataView03.beginUpdate();
	    assessmentRegisterTaskInstructor.dataView03.setItems(assessmentRegisterTaskInstructor.data03);
	    assessmentRegisterTaskInstructor.dataView03.endUpdate();
	    
	    assessmentRegisterTaskInstructor.grid03.setFocus();
	    assessmentRegisterTaskInstructor.grid03.invalidate();
	},
	
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 코드 최대값 찾기
		var soCd = "";
		var items = assessmentRegisterTaskInstructor.dataView01.items;
		items.forEach((p, index) => {
		    console.log(`Item ${index}:`, p);
		    console.log(`Type of p.no:`, typeof p.no);
		});
		
		var codeData = items.map(function(p) {
		    return String(p.no).substring(2);  // ✅ 숫자를 문자열로 변환 후 substring() 사용
		});
		//var codeData = items.map(function(p) {
		//	return p.no.substring(2);
		//});
		var maxVal = Math.max.apply(null, codeData);
		
		//if (maxVal < 990) soCd = $('#assessmentRegisterTaskInstructor').find("#s_eopmuGb").val() + String(maxVal + 10).padStart(3, "0");
		
		var item = {
				stat	: "C",
				id		: "id_" + (new Date()).getTime(),
				//no	: no,
				no: maxVal + 10, // ✅ 새로운 no 값 설정
				};
		assessmentRegisterTaskInstructor.dataView01.beginUpdate();
		assessmentRegisterTaskInstructor.dataView01.addItem(item);
		assessmentRegisterTaskInstructor.dataView01.endUpdate();

		assessmentRegisterTaskInstructor.grid01.setFocus();
		assessmentRegisterTaskInstructor.grid01.invalidate();
		
		// 마지막 Row로 이동
		/* supervisorCommonCodeMng.grid01.scrollRowIntoView(supervisorCommonCodeMng.dataView01.items.length - 1);
		if (soCd == ""){
			supervisorCommonCodeMng.grid01.setActiveCell(supervisorCommonCodeMng.dataView01.items.length - 1, 0);
		} else {
			supervisorCommonCodeMng.grid01.setActiveCell(supervisorCommonCodeMng.dataView01.items.length - 1, 1);
		} */
		
		// detailForm에 값 표출
		// $('#supervisorCommonCodeMng').find('#detailForm').setDataToForm(supervisorCommonCodeMng.dataView01.items[supervisorCommonCodeMng.dataView01.items.length - 1]);
	},
	
	
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		assessmentRegisterTaskInstructor.grid01.getEditController().commitCurrentEdit();

		var data = [];
		//if (!assessmentRegisterTaskInstructor.checkValid01(data)) return;
		
		 // grid01에서 수정된 데이터를 data 배열에 추가
	    assessmentRegisterTaskInstructor.grid01.getData().getItems().forEach(function(item) {  // getItems() 사용
	        // 여기서 각 항목을 검사하여 저장할 수 있는 데이터를 필터링하여 추가
	        if (item.stat === "C") { // 예시로 stat이 "C"인 항목만 저장
	            var rowData = {
	                gwamokGbNm: item.gwamokGbNm,  // gwamokGbNm
	                gwamokNm: item.gwamokNm,      // gwamokNm
	                id: item.id,                  // id
	                no: item.no,                  // no
	                stat: item.stat               // stat
	            };
	            data.push(rowData);  // data 배열에 추가
	        }
	        console.log("data 값은 : ", data);
	    });
		
		 
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "평가과목 변경내역을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption_save1 = {
				url : contextRoot + "/assessment/assessment/standard/saveCode.do",
				data : {"dataList": JSON.stringify(data)},
				success : assessmentRegisterTaskInstructor.saveCallback_save01
			};
			ajaxRequest(ajaxOption_save1);
		});
	},
	saveCallback_save01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			assessmentRegisterTaskInstructor.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	
	


}
</script>