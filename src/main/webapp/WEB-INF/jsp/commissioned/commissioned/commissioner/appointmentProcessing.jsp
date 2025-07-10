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

<div class="page-content" id="commissionedAppointmentProcessing" style="padding: 0.25rem 3px 3px 3px">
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
							<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<input type="text" class="form-control form-control-sm" name="s_sagwanNo" id="s_sagwanNo" placeholder="후보생 번호" title="후보생 번호">
						<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchCadet">
							<i class="bx bx-search"></i>
						</button>
						<input type="text" class="form-control form-control-sm" name="s_kname" id="s_kname" placeholder="후보생 이름" title="후보생 이름" readonly disabled tabindex="-1">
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
			<div class="d-flex align-items-start">
				<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>	
			</div>
		</div>
	</div>
	
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">임관 결과처리</div>
				</div>
				<div class="row align-items-center mt-2">
					<div class="col-sm-auto">
						<input type="date" class="form-control form-control-sm" name="s_date" id="s_date" title="처리일자" />
					</div>
					<div class="col-sm-auto">
						<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>임관처리</button>
					</div>
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">임관대상자</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedAppointmentProcessing-myContainer01">
							<div id="commissionedAppointmentProcessing-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedAppointmentProcessing-pagination01" class="tui-pagination"></div>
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
	commissionedAppointmentProcessing.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#commissionedAppointmentProcessing').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedAppointmentProcessing').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedAppointmentProcessing').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedAppointmentProcessing').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
 	// 학군단 셀렉트 박스 설정
    $('#commissionedAppointmentProcessing').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/commissioned/commissioned/commissioner/appointmentProcessing/selectHakgundanList.do"
       ,valueField : 'hakgundanCd'
       ,labelField : 'hakgundanNm'
   	   ,optionLabel : "전체"
   });
	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법 
    
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedAppointmentProcessing.gwonyeokGbList = ${gwonyeokGbList};
	commissionedAppointmentProcessing.gwajeongGbList = ${gwajeongGbList};
	commissionedAppointmentProcessing.byeonggwaCdList = ${byeonggwaCdList};
	commissionedAppointmentProcessing.gyeolgwaGbList = ${gyeolgwaGbList};
	commissionedAppointmentProcessing.jeoeYnList = ${jeoeYnList};
	commissionedAppointmentProcessing.impyeongRstList = ${impyeongRstList};
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedAppointmentProcessing.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#commissionedAppointmentProcessing').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) commissionedAppointmentProcessing.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#commissionedAppointmentProcessing').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		commissionedAppointmentProcessing.searchCadet("all");
	});
	// 검색조건: 연도 변경
	$('#commissionedAppointmentProcessing').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedAppointmentProcessing').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedAppointmentProcessing').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedAppointmentProcessing').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedAppointmentProcessing').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedAppointmentProcessing').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedAppointmentProcessing').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedAppointmentProcessing').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});

	// 조회
	$('#commissionedAppointmentProcessing').find("#btnSelect01").on("click", function() {
		commissionedAppointmentProcessing.selectList01();
	});
	// 저장
	$('#commissionedAppointmentProcessing').find("#btnSave02").on("click", function() {
		commissionedAppointmentProcessing.dataSave02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentRegisterChecklist.selectList01();
});

commissionedAppointmentProcessing = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	grid01 : null,
	dataView01 : null,
	data01 : {},
	columns01 : [],
	options01 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
	},
	
	// 그리드 SelectBox 목록 저장할 변수
	gwonyeokGbList : [],
	gwajeongGbList : [],
	byeonggwaCdList : [],
	gyeolgwaGbList : [],
	jeoeYnList : [],
	impyeongRstList : [],
	
	initGridAll : function() {
		commissionedAppointmentProcessing.initGrid01();
	},
	
	initGrid01 : function() {
		if (commissionedAppointmentProcessing.dataView01) commissionedAppointmentProcessing.dataView01.destroy();
		if (commissionedAppointmentProcessing.grid01) commissionedAppointmentProcessing.grid01.destroy();
		
		commissionedAppointmentProcessing.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"				,maxWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호"		,field: "sagwanNo"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "knme"				,name: "성명"			,field: "knme"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gwonyeokGb"		,name: "권역"			,field: "gwonyeokGb"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: commissionedAppointmentProcessing.gwonyeokGbList	},
		  	{id: "hakgundanNm"		,name: "소속"			,field: "hakgundanNm"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gwajeongGb"		,name: "과정"			,field: "gwajeongGb"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: commissionedAppointmentProcessing.gwajeongGbList	},
		  	{id: "gjsu"				,name: "기수"			,field: "gjsu"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "byeonggwaCd"		,name: "병과"			,field: "byeonggwaCd"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: commissionedAppointmentProcessing.byeonggwaCdList	},
		  	{id: "gyeolgwaGb"		,name: "임관상태"		,field: "gyeolgwaGb"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: commissionedAppointmentProcessing.gyeolgwaGbList	},
		  	{id: "jeoeYn"			,name: "임관대상"		,field: "jeoeYn"			,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: commissionedAppointmentProcessing.jeoeYnList	},
		  	{id: "impyeongRst"		,name: "임관종합평가"	,field: "impyeongRst"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: commissionedAppointmentProcessing.impyeongRstList	},
		  	{id: "gunbeon"			,name: "군번"			,field: "gunbeon"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gunbeonDt"		,name: "부여일자"		,field: "gunbeonDt"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
	  	];
		
		// instantiate SlickGrid and SlickDataView
		commissionedAppointmentProcessing.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		commissionedAppointmentProcessing.grid01 = new Slick.Grid("#commissionedAppointmentProcessing-myGrid01", commissionedAppointmentProcessing.dataView01, commissionedAppointmentProcessing.columns01, commissionedAppointmentProcessing.options01);
		commissionedAppointmentProcessing.grid01.setSelectionModel(new Slick.RowSelectionModel());

		commissionedAppointmentProcessing.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#commissionedAppointmentProcessing-myContainer01', // DOM element selector, can be an ID or a class name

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
		commissionedAppointmentProcessing.grid01.registerPlugin(commissionedAppointmentProcessing.resizer01);
	  	
		// 총 건수 초기화
	    $('#commissionedAppointmentProcessing').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    //if (commissionedPeopleMng.createHeaderRow01) commissionedPeopleMng.createHeaderRow01();
	    
	    // 페이징 처리
	    commissionedAppointmentProcessing.pagination01 = new tui.Pagination('#commissionedAppointmentProcessing-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    commissionedAppointmentProcessing.dataView01.setPagingOptions({ pageSize: 20 });
	    commissionedAppointmentProcessing.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			commissionedAppointmentProcessing.grid01.getEditController().commitCurrentEdit();
			commissionedAppointmentProcessing.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		commissionedAppointmentProcessing.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			commissionedAppointmentProcessing.grid01.updateRowCount();
			commissionedAppointmentProcessing.grid01.render();
			
			// 총 건수 표시
			$('#commissionedAppointmentProcessing').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			commissionedAppointmentProcessing.pagination01.reset(args.itemCount);
		});
		
		commissionedAppointmentProcessing.dataView01.onRowsChanged.subscribe(function (e, args) {
			commissionedAppointmentProcessing.grid01.invalidateRows(args.rows);
			commissionedAppointmentProcessing.grid01.render();
		});
		
		commissionedAppointmentProcessing.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    commissionedAppointmentProcessing.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			commissionedAppointmentProcessing.pagination01.movePageTo(1);
		});

		commissionedAppointmentProcessing.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = commissionedAppointmentProcessing.pagination01.getCurrentPage();
			var activeRow = commissionedAppointmentProcessing.grid01.activeRow + (commissionedAppointmentProcessing.pagination01._options.itemsPerPage * (commissionedAppointmentProcessing.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") commissionedAppointmentProcessing.dataView01.items[args.row].stat = "U";
		});
		
		commissionedAppointmentProcessing.grid01.onClick.subscribe(function (e, args) {
		});
		
		commissionedAppointmentProcessing.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = commissionedAppointmentProcessing.dataView01.getItem(args.rows[0]);
			
		});
	},
	
	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#commissionedAppointmentProcessing').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#commissionedAppointmentProcessing").find("#s_sagwanNo").val($('#commissionedAppointmentProcessing').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#commissionedAppointmentProcessing').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#commissionedAppointmentProcessing').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 훈련차수
		//if ($('#commissionedAppointmentProcessing').find('#s_hunryeonChasu').val() == null || $('#commissionedAppointmentProcessing').find('#s_hunryeonChasu').val() == 0) {
		//	warningModal.show("확인", "훈련차수를 선택하세요.");
		//	return;
		//}
		var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/commissioner/appointmentProcessing/selectImgwanList.do",
				data : {
					s_year			: $('#commissionedAppointmentProcessing').find("#s_year").val(),
					s_gwajeongGb	: $('#commissionedAppointmentProcessing').find("#s_gwajeongGb").val(),
					s_hakgundanCd	: $('#commissionedAppointmentProcessing').find("#s_hakgundanCd").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : commissionedAppointmentProcessing.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		commissionedAppointmentProcessing.initGrid01();
		
		commissionedAppointmentProcessing.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < commissionedAppointmentProcessing.data01.length; i++){
			commissionedAppointmentProcessing.data01[i].stat 	= "R";
			commissionedAppointmentProcessing.data01[i].id 	= "id_" + i;
			commissionedAppointmentProcessing.data01[i].no 	= i + 1;
			commissionedAppointmentProcessing.data01[i].sort 	= (commissionedAppointmentProcessing.data01[i].sort) ? commissionedAppointmentProcessing.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		commissionedAppointmentProcessing.dataView01.beginUpdate();
		commissionedAppointmentProcessing.dataView01.setItems(commissionedAppointmentProcessing.data01);
		commissionedAppointmentProcessing.dataView01.endUpdate();
		
		commissionedAppointmentProcessing.grid01.setFocus();
		commissionedAppointmentProcessing.grid01.invalidate();
		
		// 첫번째 Row 선택
		commissionedAppointmentProcessing.grid01.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : async function() {
		if ($('#commissionedAppointmentProcessing').find('#s_date').val() == null || $('#commissionedAppointmentProcessing').find('#s_date').val() === "") {
			warningModal.show("확인", "처리일자를 올바르게 입력하여주세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#commissionedAppointmentProcessing').find('#s_date').focus();
			});
			return;
		}
		try {
	        var result = await $.ajax({
	            url : contextRoot + "/commissioned/commissioned/commissioner/appointmentProcessing/checkImgwan.do",
	            data : {
	                gwajeongGbNm : $('#commissionedAppointmentProcessing').find("#s_gwajeongGb option:checked").text(),
	                s_year       : $('#commissionedAppointmentProcessing').find("#s_year").val(),
	                s_gwajeongGb : $('#commissionedAppointmentProcessing').find("#s_gwajeongGb").val()
	            },
	            type : "post",
	            dataType : "json"
	        });

	        await commissionedAppointmentProcessing.saveCallback01(result);
	    } catch (error) {
	        console.error("대상자 생성 실패:", error);
	        dangerModal.show("오류", "대상자 생성 중 오류가 발생했습니다.");
	    }
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "1") {
	        confirmModal.show("확인", responseData.resultMsg);
	        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
	            e.currentTarget.blur();

	            (async function() {
	                try {
	                    var result = await $.ajax({
	                        url : contextRoot + "/commissioned/commissioned/commissioner/appointmentProcessing/saveImgwan.do",
	                        data : {
	                            gwajeongGbNm : $('#commissionedAppointmentProcessing').find("#s_gwajeongGb option:checked").text(),
	                            s_year       : $('#commissionedAppointmentProcessing').find("#s_year").val(),
	                            s_gwajeongGb : $('#commissionedAppointmentProcessing').find("#s_gwajeongGb").val(),
	                            s_date		 : $('#commissionedAppointmentProcessing').find('#s_date').val()
	                        },
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await commissionedAppointmentProcessing.saveCallback02(result);
	                } catch (error) {
	                    console.error("대상자 생성 실패:", error);
	                    dangerModal.show("오류", "대상자 생성 중 오류가 발생했습니다.");
	                }
	            })(); // 즉시실행 async 함수로 감싸줌
	        });
	    } else {
	        dangerModal.show("확인", responseData.resultMsg);
	    }
	},
	
	saveCallback02 : async function(responseData) {
	    try {
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            setTimeout(function() {
	            	commissionedAppointmentProcessing.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	        console.error("대상자 생성 실패:", error);
	        dangerModal.show("오류", "대상자 생성 중 오류가 발생했습니다.");
	    }
	},
	
	//--------------------------------------------------- 
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (commissionedAppointmentProcessing.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
						
			exportExcelForGrid("임관종합평가 결과목록", commissionedAppointmentProcessing.grid01.getColumns(), commissionedAppointmentProcessing.dataView01.getItems(), commissionedAppointmentProcessing.menuInfo);
		
		}
	},
}
</script>