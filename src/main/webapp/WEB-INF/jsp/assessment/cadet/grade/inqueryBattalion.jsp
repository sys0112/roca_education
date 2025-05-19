<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentInqueryBattalion" style="padding: 0.25rem 3px 3px 3px">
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
	
	
	<div class="card mb-1">
		  <div class="card-body px-3 py-2">
    <!-- 첫 번째 줄 -->
    <div class="row mb-2 g-2">
      <!-- 훈련년도 -->
      <div class="col-md-auto">
        <label for="s_year" class="form-label mb-1">훈련년도</label>
        <input type="number" class="form-control form-control-sm text-center" id="s_year" name="s_year" value="${SYSDATE.substring(0, 4)}" />
      </div>

      <!-- 과정구분 -->
      <div class="col-md-auto">
        <label for="s_gwajeongGb" class="form-label mb-1">과정구분</label>
        <select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb">
          <option value="" disabled selected hidden>선택</option>
        </select>
      </div>
      
      <!-- 훈련명 -->
      <div class="col-md-auto">
        <label for="s_hunryeonChasu" class="form-label mb-1">훈련명</label>
        <select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu">
          <option value="" disabled selected hidden>선택</option>
        </select>
      </div>

      <!-- 과목코드 -->
      <div class="col-md-auto">
        <label for="s_gwamokCd" class="form-label mb-1">과목코드</label>
        <div class="input-group input-group-sm">
          <input type="text" class="form-control text-center" name="s_gwamokCd" id="s_gwamokCd" />
          <button class="btn btn-outline-secondary" type="button" id="btnSelect03">
            <i class="bx bx-search"></i>
          </button>
          <input type="text" class="form-control form-control-sm text-center" name="s_gwamokNm" id="s_gwamokNm">
        </div>
      </div>


      <!-- 성명/번호 
      <div class="col-md-auto">
        <label for="s_sagwanNo" class="form-label mb-1">성명/번호</label>
        <div class="input-group input-group-sm">
          <input type="text" class="form-control text-center" name="s_sagwanNo" id="s_sagwanNo" />
          <button class="btn btn-outline-secondary" type="button" id="btnSelect04">
            <i class="bx bx-search"></i>
          </button>
          <input type="text" class="form-control form-control-sm text-center" name="s_kname" id="s_kname">
        </div>
      </div>
    </div>-->

    <!-- 두 번째 줄 -->
    <div class="row align-items-end g-2">
      <!-- 중도퇴소자  -->
      <div class="col-md-auto">
        <label class="form-label mb-1">중도퇴소자</label><br />
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="s_toesoYn" id="s_toesoYn_Y" value="Y" />
          <label class="form-check-label" for="s_toesoYn_Y">포함</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="s_toesoYn" id="s_toesoYn_N" value="N" checked />
          <label class="form-check-label" for="s_toesoYn_N">미포함</label>
        </div>
      </div>

	  <input type="hidden" id="s_toesoYn" name="s_toesoYn" value="">
	  
	  
      <!-- 제출여부 -->
      <div class="col-md-auto">
        <label class="form-label mb-1">제출여부</label><br />
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_ALL"  value="" checked />
          <label class="form-check-label" for="s_jechulYn_ALL">전체</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_Y" value="Y" />
          <label class="form-check-label" for="s_jechulYn_Y">제출</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="s_jechulYn" id="s_jechulYn_N" value="N" />
          <label class="form-check-label" for="s_jechulYn_N">미제출</label>
        </div>
      </div>

		<!-- 선택된 값을 저장할 hidden input -->
		<input type="hidden" id="s_jechulYn" name="s_jechulYn" value="">
					
      <!-- 대대 
      <div class="col-md-auto">
        <label for="s_psDaedae" class="form-label mb-1">대대</label>
        <select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="대대">
		</select>
      </div>-->

      <!-- 중대
      <div class="col-md-auto">
        <label for="s_psJungdae" class="form-label mb-1">중대</label>
        <select class="form-select form-select-sm" name="s_psJungdae" id="s_psJungdae" title="중대">
        </select>
      </div> -->

      <!-- 소대 
      <div class="col-md-auto">
        <label for="s_psSodae" class="form-label mb-1">소대</label>
        <select class="form-select form-select-sm" name="s_psSodae" id="s_psSodae" title="소대">
        </select>
      </div>  -->

      <!-- 버튼 -->
      <div class="col-md-auto">
        <div class="d-flex gap-1">
          <button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect01">
            <i class="bx bx-search"></i> 조회
          </button>
          <button type="button" class="btn btn-sm btn-outline-primary" id="btnExcel01">
            <i class="bx bx-spreadsheet"></i> 엑셀
          </button>
        </div>
      </div>
    </div>
  </div>
</div>
	
	
  <div class="col-12">
    <div class="card mb-1">
      <div class="card-body" style="padding: 8px;">
        <div class="row align-items-center mb-2">
          <div class="col-12 d-flex">
            <div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
            <div class="ms-1">대대별 성적조회</div>
            <div class="col-sm text-end" id="rowCnt01">총 0 건</div>
          </div>
        </div>
        <div class="row align-items-center">
          <div class="col-sm d-flex" id="assessmentInqueryBattalion-myContainer01">
            <div id="assessmentInqueryBattalion-myGrid01" class="slick-container alpine-theme"></div>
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
	assessmentInqueryBattalion.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentInqueryBattalion.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	
	// 검색조건: 연도 변경
	 $('#assessmentInqueryBattalion').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInqueryBattalion').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInqueryBattalion').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
		});
	});  
	
	 $('#assessmentInqueryBattalion').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
			 $('#assessmentInqueryBattalion').find('#s_psDaedae').setNdaeCodeList({
				 daedae_gb     : '01'
			    ,s_year 	   : $('#assessmentInqueryBattalion').find("#s_year").val()
			    ,s_gwajeongGb  : $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
			    ,s_chasu       : $('#assessmentInqueryBattalion').find("#s_hunryeonChasu").val()
			    ,optionLabel   : "전체"	
			});  
	 });  
	 
	 $('#assessmentInqueryBattalion').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
			 $('#assessmentInqueryBattalion').find('#s_psJungdae').setNdaeCodeList({
				 daedae_gb     : '02'
			    ,s_year 	   : $('#assessmentInqueryBattalion').find("#s_year").val()
			    ,s_gwajeongGb  : $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
			    ,s_chasu       : $('#assessmentInqueryBattalion').find("#s_hunryeonChasu").val()
			    ,s_psDaedae    : $('#assessmentInqueryBattalion').find("#s_psDaedae").val() 	
			    ,optionLabel   : "전체"
			}); 
	 });  
	 
	 $('#assessmentInqueryBattalion').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
			 $('#assessmentInqueryBattalion').find('#s_psSodae').setNdaeCodeList({
				 daedae_gb     : '03'
			    ,s_year 	   : $('#assessmentInqueryBattalion').find("#s_year").val()
			    ,s_gwajeongGb  : $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
			    ,s_chasu       : $('#assessmentInqueryBattalion').find("#s_hunryeonChasu").val()
			    ,s_psJungdae   : $('#assessmentInqueryBattalion').find("#s_psJungdae").val() 	
			    ,optionLabel   : "전체"
			}); 
	 });  
	 
	// 검색조건: 과정구분 변경
	 $('#assessmentInqueryBattalion').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentInqueryBattalion').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#assessmentInqueryBattalion').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
		});
	}); 
	
	$('#assessmentInqueryBattalion').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	     ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentInqueryBattalion').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#assessmentInqueryBattalion').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
			});
   		} 
	});  
	
	$('#assessmentInqueryBattalion').find("#s_gwajeongGb").on("change", function(e) {
		$('#assessmentInqueryBattalion').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentInqueryBattalion').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentInqueryBattalion').find("#s_hunryeonChasu").val()
		   
		});  
	});	
	
	$('#assessmentInqueryBattalion').find("#s_hunryeonChasu").on("change", function(e) {
		$('#assessmentInqueryBattalion').find('#s_psDaedae').setNdaeCodeList({
			 daedae_gb     : '01'
		    ,s_year 	   : $('#assessmentInqueryBattalion').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentInqueryBattalion').find("#s_hunryeonChasu").val()
		    ,optionLabel   : "전체"	
		   
		});  
	});	
	
	$('#assessmentInqueryBattalion').find("#s_psDaedae").on("change", function(e) {
		$('#assessmentInqueryBattalion').find('#s_psJungdae').setNdaeCodeList({
			 daedae_gb     : '02'
		    ,s_year 	   : $('#assessmentInqueryBattalion').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentInqueryBattalion').find("#s_hunryeonChasu").val()
		    ,s_psDaedae    : $('#assessmentInqueryBattalion').find("#s_psDaedae").val() 	
		    ,optionLabel   : "전체"
		}); 
	});	
	
	$('#assessmentInqueryBattalion').find("#s_psJungdae").on("change", function(e) {
		$('#assessmentInqueryBattalion').find('#s_psSodae').setNdaeCodeList({
			 daedae_gb     : '03'
		    ,s_year 	   : $('#assessmentInqueryBattalion').find("#s_year").val()
		    ,s_gwajeongGb  : $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val()
		    ,s_chasu       : $('#assessmentInqueryBattalion').find("#s_hunryeonChasu").val()
		    ,s_psJungdae    : $('#assessmentInqueryBattalion').find("#s_psJungdae").val() 	
		    ,optionLabel   : "전체"
		}); 
	});	
	
	
	$(document).ready(function() {
	    $('input[name="s_jechulYn"]').on("change", function() {
	        let selectedValue = $("input[name='s_jechulYn']:checked").val();
	        $("#s_jechulYn").val(selectedValue); // hidden input 값 업데이트
	        console.log("선택된 값:", selectedValue);
	    });
	});
	
	
	$(document).ready(function() {
	    $('input[name="s_toesoYn"]').on("change", function() {
	        let selectedValue = $("input[name='s_toesoYn']:checked").val();
	        $("#s_toesoYn").val(selectedValue); // hidden input 값 업데이트
	        console.log("선택된 값:", selectedValue);
	    });
	});
	
	// 조회
	$("#assessmentInqueryBattalion").find("#btnSelect01").on("click", function() {
		assessmentInqueryBattalion.selectList01();
	});
	
	$('#assessmentInqueryBattalion').find("#btnSelect03").on("click", function() {
		assessmentInqueryBattalion.selectList03();
	});
	
	$('#assessmentInqueryBattalion').find("#btnSelect04").on("click", function() {
		assessmentInqueryBattalion.selectList04();
	});
	
	// 엑셀
	$('#assessmentInqueryBattalion').find("#btnExcel01").on("click", function() {
		assessmentInqueryBattalion.excel01();
	});
	
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentInquerySubject.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var assessmentInqueryBattalion = {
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
	},
	
	
	//---------------------------------------------------
	// grid01, grid02, dataView01 초기화 
	//---------------------------------------------------
	initGrid01: function() {
    if (assessmentInqueryBattalion.dataView01) assessmentInqueryBattalion.dataView01.destroy();
    if (assessmentInqueryBattalion.grid01) assessmentInqueryBattalion.grid01.destroy();

    // Define the columns to match the fields in the resultList
    assessmentInqueryBattalion.columns01 = [
    	{ id: "gyobeon", name: "교번", field: "gyobeon", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "kname", name: "성명", field: "kname", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "sagwanNo", name: "후보생번호", field: "sagwanNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "hakgundanNm", name: "학군단", field: "hakgundanNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
    	{ id: "toesoYnNm", name: "중도퇴소", field: "toesoYnNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
	];
    
     // gwajeNo 값을 배열로 가정
    const gwajeNos = assessmentInqueryBattalion.gwajeNos || [];

 	const testz = ['af', 'af' ,'gf'];
    
    console.log("🔍 gwajeNos 값 확인:", gwajeNos);
    

    
    // 각 gwajeNo를 컬럼으로 변환해서 추가
    const gwajeColumns = gwajeNos.map(no => ({
        id: no,
        name: no,
        field: no,
        minWidth: 120,
        cssClass: "text-center",
        resizable: true,
        sortable: false,
        editor: Slick.Editors.Text
    }));
    
    

    // 기존 컬럼 + 동적 gwaje 컬럼들 결합
    assessmentInqueryBattalion.columns01 = [
        ...assessmentInqueryBattalion.columns01,
        ...gwajeColumns,
    ];
		 

    
    

    
    // Instantiate SlickGrid and SlickDataView
    assessmentInqueryBattalion.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
    assessmentInqueryBattalion.grid01 = new Slick.Grid("#assessmentInqueryBattalion-myGrid01", assessmentInqueryBattalion.dataView01, assessmentInqueryBattalion.columns01, assessmentInqueryBattalion.options01);
    assessmentInqueryBattalion.grid01.setSelectionModel(new Slick.RowSelectionModel());

    // Resizer plugin for grid resizing
    assessmentInqueryBattalion.resizer01 = new Slick.Plugins.Resizer({
        container: '#assessmentInqueryBattalion-myContainer01',
        rightPadding: 0,
        bottomPadding: 90,
        minHeight: 180,
        minWidth: 300
    });
    assessmentInqueryBattalion.grid01.registerPlugin(assessmentInqueryBattalion.resizer01);
 // 총 건수 초기화
    $('#assessmentInqueryBattalion').find('#rowCnt01').text("총 0 건");
 	
  	//---------------------------------------------------
	// 그리드 이벤트 처리
	//---------------------------------------------------
		assessmentInqueryBattalion.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
		assessmentInqueryBattalion.grid01.updateRowCount();
		assessmentInqueryBattalion.grid01.render();
		
		// 총 건수 표시
		$('#assessmentInqueryBattalion').find('#rowCnt01').text("총 " + args.itemCount + " 건");
	});
	},
	
	
	
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		
		var chasuVal = $('#assessmentInqueryBattalion').find("select[name=s_hunryeonChasu]").val();
		if (!chasuVal || chasuVal.trim() === "") {
			warningModal.show("확인", "훈련 차수를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function () {
				$('#assessmentInqueryBattalion').find("select[name=s_hunryeonChasu]").focus();
			});
			return;
		}
		
	    var ajaxOption = {
	        url : contextRoot + "/assessment/assessment/grade/selectInqueryBattalionList.do",
	        data : { 
	        	chasu: $('#assessmentInqueryBattalion').find("#s_hunryeonChasu").val(),
	        	year: $('#assessmentInqueryBattalion').find("#s_year").val(),
	        	gwamokCd: $('#assessmentInqueryBattalion').find("#s_gwamokCd").val(),
	        	gwajeonggb: $('#assessmentInqueryBattalion').find("#s_gwajeongGb").val(),
	        	s_psDaedae: $('#assessmentInqueryBattalion').find("#s_psDaedae").val(),
	        	s_psJungdae: $('#assessmentInqueryBattalion').find("#s_psJungdae").val(),
	        	s_psSodae: $('#assessmentInqueryBattalion').find("#s_psSodae").val(),
	        	s_jechulYn: $('#assessmentInqueryBattalion').find("#s_jechulYn").val(),
	        	s_toesoYn: $('#assessmentInqueryBattalion').find("#s_toesoYn").val(),
	        },
	        success : assessmentInqueryBattalion.selectListCallback01
	    };
	    ajaxRequest(ajaxOption);
	},
	
	selectListCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터_selectInqueryBattalionList1:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트_selectInqueryBattalionList1:", resultList);    // 결과 리스트 확인
       
	    assessmentInqueryBattalion.data01 = resultList;
	    
	    // ? 중복 제거 로직 추가 (kname 기준)
	    const seenNames = new Set();
	    assessmentInqueryBattalion.data01 = assessmentInqueryBattalion.data01.filter(item => {
	        if (seenNames.has(item.kname)) {
	            return false;
	        } else {
	            seenNames.add(item.kname);
	            return true;
	        }
	    });
	  
	  	const dataList = Array.isArray(resultList) ? resultList : [];

		const gwajeSet = new Set();
		
		for (const row of dataList) {
		    if (row.gwajeNo) {
		        row.gwajeNo.split(",").map(s => s.trim()).forEach(item => gwajeSet.add(item));
		    }
		}
		
		assessmentInqueryBattalion.gwajeNos = Array.from(gwajeSet);  // 👈 이렇게 전역 객체에 저장
		console.log("gwajeNos:", assessmentInqueryBattalion.gwajeNos);
		
		
		const groupedData = {};
	    dataList.forEach(row => {
	        const name = row.kname;
	        if (!groupedData[name]) {
	            groupedData[name] = {};
	        }

	        if (row.gwajeNo) {
	            const gwajes = row.gwajeNo.split(",").map(s => s.trim());
	            gwajes.forEach((gwaje, i) => {
	                groupedData[name][gwaje] = row.hwansanJeomsu; // 환산점수
	            });
	        }
	    });
	    
	    
	    const groupedScore = {};

	    dataList.forEach(row => {
	        const name = row.kname;
	        const subject = row.gwamokNm;
	        const score = parseFloat(row.hwansanJeomsu); // 숫자로 변환

	        if (!isNaN(score)) {
	            if (!groupedScore[name]) {
	                groupedScore[name] = {};
	            }
	            if (!groupedScore[name][subject]) {
	                groupedScore[name][subject] = 0;
	            }
	            groupedScore[name][subject] += score;
	        }
	    });

	    console.log("이름별 환산점수의 합 매핑:",groupedScore);
	    
	    
	    assessmentInqueryBattalion.groupedData = groupedData;
	    
	    console.log("이름별 환산점수 매핑:", groupedData);
	    
	    
	 // 최종 그리드용 데이터 구성
	    const gwajeNos = assessmentInqueryBattalion.gwajeNos || [];
	 
	    const gridData = Object.entries(groupedData).map(([kname, scoreMap]) => {
	        const row = { kname };
	        gwajeNos.forEach(gwaje => {
	            row[gwaje] = scoreMap[gwaje] || ""; // 없으면 빈칸
	        });
	        return row;
	    });

	    assessmentInqueryBattalion.gridData = gridData;
	    
	    console.log("최종 그리드용 매핑:", gridData);
	    
		
		// ✅ 여기서 initGrid01 실행
	    assessmentInqueryBattalion.initGrid01();
	    

	    for (var i = 0; i < assessmentInqueryBattalion.data01.length; i++) {
	    	
	    	const dataItem = assessmentInqueryBattalion.data01[i];
	        
	        // 현재 항목의 kname과 일치하는 gridData 객체 찾기
	        const matchedGrid = gridData.find(g => g.kname === dataItem.kname);
	        
	        if (matchedGrid) {
	            // 컬럼 name 들과 매칭되는 값들을 dataItem에 넣어줌
	            for (const col of assessmentInqueryBattalion.columns01) {
	                const fieldName = col.name;
	                if (matchedGrid.hasOwnProperty(fieldName)) {
	                    dataItem[fieldName] = matchedGrid[fieldName];
	                }
	            }
	        }
	        
	        console.log("112:");

	    	assessmentInqueryBattalion.data01[i].stat = "R";
	    	assessmentInqueryBattalion.data01[i].id = "id_" + i;
	    	assessmentInqueryBattalion.data01[i].no = i + 1; // Set the "No." field for display
	        
	    }
	    
	    assessmentInqueryBattalion.dataView01.beginUpdate();
	    //assessmentInqueryBattalion.dataView01.setItems(data);
	    assessmentInqueryBattalion.dataView01.setItems(assessmentInqueryBattalion.data01);
	    assessmentInqueryBattalion.dataView01.endUpdate();
	    
	    assessmentInqueryBattalion.grid01.setFocus();
	    assessmentInqueryBattalion.grid01.invalidate();
	},
	
	
	
	
	selectList03 : function() {
		openModalPopup('searchSubjectModal');
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentInqueryBattalion').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#assessmentInqueryBattalion').find("#s_gwamokNm").val(returnItem.gwamokNm);
				closeModalPopup('searchSubjectModal');
			}
		});
	},
	
	
	selectList04 : function() {
		openModalPopup('searchCadetModal');
		$("#searchCadetModal").find(".confirm").on("click", function(e) {
			if (searchCadetModal.setReturnItem()) {
				var returnItem = searchCadetModal.returnItem;
				
				// 과목 코드와 과목명 설정
				$('#assessmentInqueryBattalion').find("#s_sagwanNo").val(returnItem.sagwanNo);
				$('#assessmentInqueryBattalion').find("#s_kname").val(returnItem.kname);
				closeModalPopup('searchCadetModal');
			}
		});
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (assessmentInqueryBattalion.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("평가점검표", assessmentInqueryBattalion.grid01.getColumns(), assessmentInqueryBattalion.dataView01.getItems(), assessmentInqueryBattalion.menuInfo);
		}
	},
	
};



</script>	