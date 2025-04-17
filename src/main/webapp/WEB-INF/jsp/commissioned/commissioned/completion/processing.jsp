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

<div class="page-content" id="commissionedProcessing" style="padding: 0.25rem 3px 3px 3px">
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
				</div>
			</div>
		</div>
	</div>
	
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">수료처리</div>
				</div>
				<div class="row align-items-center mt-2">
					<div class="col-sm-auto">
						<input type="date" class="form-control form-control-sm" name="s_date" id="s_date" title="수료일자" />
					</div>
					<div class="col-sm-auto">
						<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>수료처리</button>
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
							<div class="ms-1">수료대상자</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedProcessing-myContainer01">
							<div id="commissionedProcessing-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedProcessing-pagination01" class="tui-pagination"></div>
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
	commissionedProcessing.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#commissionedProcessing').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,item07		 : "N"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedProcessing').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#commissionedProcessing').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedProcessing').find("#s_gwajeongGb").val()
			});
    	}
	});

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법
    
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedProcessing.gyeolgwaList = ${gyeolgwaList};
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedProcessing.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#commissionedProcessing').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedProcessing').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#commissionedProcessing').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedProcessing').find("#s_gwajeongGb").val()
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedProcessing').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedProcessing').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#commissionedProcessing').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedProcessing').find("#s_gwajeongGb").val()
		});
	});

	// 조회
	$('#commissionedProcessing').find("#btnSelect01").on("click", function() {
		commissionedProcessing.selectList01();
	});
	// 저장
	$('#commissionedProcessing').find("#btnSave02").on("click", function() {
		commissionedProcessing.dataSave02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentRegisterChecklist.selectList01();
});

commissionedProcessing = {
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
	gyeolgwaList : [],
	
	initGridAll : function() {
		commissionedProcessing.initGrid01();
	},
	
	initGrid01 : function() {
		if (commissionedProcessing.dataView01) commissionedProcessing.dataView01.destroy();
		if (commissionedProcessing.grid01) commissionedProcessing.grid01.destroy();
		
		commissionedProcessing.columns01 = [
		  	{id: "no"				,name: "No."	,field: "no"				,maxWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "nyeondo"			,name: "연도"		,field: "nyeondo"			,minWidth: 100	,hidden: true},
		  	{id: "gwajeongGb"		,name: "과정구분"	,field: "gwajeongGb"		,minWidth: 100	,hidden: true},
		  	{id: "chasu"			,name: "훈련명"	,field: "chasu"				,minWidth: 100	,hidden: true},
		  	{id: "hakbeon"			,name: "학점"		,field: "hakbeon"			,minWidth: 100	,hidden: true},
		  	{id: "gwajeongNm"		,name: "과정"		,field: "gwajeongNm"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gjsu"				,name: "기수"		,field: "gjsu"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호",field: "sagwanNo"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "knme"				,name: "성명"		,field: "gwajeongNm"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sexNm"			,name: "성별"		,field: "sexNm"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "birthDt"			,name: "생년원일"	,field: "birthDt"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gyeolgwaGb"		,name: "수료결과"	,field: "gyeolgwaGb"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: commissionedProcessing.gyeolgwaList	},
		  	{id: "suryoDt"			,name: "수료일자"	,field: "suryoDt"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "suryoNo"			,name: "수료번호"	,field: "suryoNo"			,minWidth: 60	,hidden: true},
		  	{id: "bigo"				,name: "비고"		,field: "bigo"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];
		
		// instantiate SlickGrid and SlickDataView
		commissionedProcessing.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		commissionedProcessing.grid01 = new Slick.Grid("#commissionedProcessing-myGrid01", commissionedProcessing.dataView01, commissionedProcessing.columns01, commissionedProcessing.options01);
		commissionedProcessing.grid01.setSelectionModel(new Slick.RowSelectionModel());

		commissionedProcessing.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#commissionedProcessing-myContainer01', // DOM element selector, can be an ID or a class name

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
		commissionedProcessing.grid01.registerPlugin(commissionedProcessing.resizer01);
	  	
		// 총 건수 초기화
	    $('#commissionedProcessing').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    //if (commissionedPeopleMng.createHeaderRow01) commissionedPeopleMng.createHeaderRow01();
	    
	    // 페이징 처리
	    commissionedProcessing.pagination01 = new tui.Pagination('#commissionedProcessing-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    commissionedProcessing.dataView01.setPagingOptions({ pageSize: 20 });
	    commissionedProcessing.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			commissionedProcessing.grid01.getEditController().commitCurrentEdit();
			commissionedProcessing.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		commissionedProcessing.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			commissionedProcessing.grid01.updateRowCount();
			commissionedProcessing.grid01.render();
			
			// 총 건수 표시
			$('#commissionedProcessing').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			commissionedProcessing.pagination01.reset(args.itemCount);
		});
		
		commissionedProcessing.dataView01.onRowsChanged.subscribe(function (e, args) {
			commissionedProcessing.grid01.invalidateRows(args.rows);
			commissionedProcessing.grid01.render();
		});
		
		commissionedProcessing.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    commissionedProcessing.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			commissionedProcessing.pagination01.movePageTo(1);
		});

		commissionedProcessing.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = commissionedProcessing.pagination01.getCurrentPage();
			var activeRow = commissionedProcessing.grid01.activeRow + (commissionedProcessing.pagination01._options.itemsPerPage * (commissionedProcessing.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") commissionedProcessing.dataView01.items[args.row].stat = "U";
		});
		
		commissionedProcessing.grid01.onClick.subscribe(function (e, args) {
		});
		
		commissionedProcessing.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = commissionedProcessing.dataView01.getItem(args.rows[0]);
			
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 훈련차수
		if ($('#commissionedProcessing').find('#s_hunryeonChasu').val() == null || $('#commissionedProcessing').find('#s_hunryeonChasu').val() == 0) {
			warningModal.show("확인", "훈련차수를 선택하세요.");
			return;
		}
		var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/completion/processing/selectSuryoList.do",
				data : {
					s_year			: $('#commissionedProcessing').find("#s_year").val(),
					s_gwajeongGb	: $('#commissionedProcessing').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#commissionedProcessing').find("#s_hunryeonChasu").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : commissionedProcessing.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		commissionedProcessing.initGrid01();
		
		commissionedProcessing.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < commissionedProcessing.data01.length; i++){
			commissionedProcessing.data01[i].stat 	= "R";
			commissionedProcessing.data01[i].id 	= "id_" + i;
			commissionedProcessing.data01[i].no 	= i + 1;
			commissionedProcessing.data01[i].sort 	= (commissionedProcessing.data01[i].sort) ? commissionedProcessing.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		commissionedProcessing.dataView01.beginUpdate();
		commissionedProcessing.dataView01.setItems(commissionedProcessing.data01);
		commissionedProcessing.dataView01.endUpdate();
		
		commissionedProcessing.grid01.setFocus();
		commissionedProcessing.grid01.invalidate();
		
		// 첫번째 Row 선택
		commissionedProcessing.grid01.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : async function() {
		if ($('#commissionedProcessing').find('#s_date').val() == null || $('#commissionedProcessing').find('#s_date').val() === "") {
			warningModal.show("확인", "처리일자를 올바르게 입력하여주세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#commissionedProcessing').find('#s_date').focus();
			});
			return;
		}
		try {
	        var result = await $.ajax({
	            url : contextRoot + "/commissioned/commissioned/completion/processing/checkSuryo.do",
	            data : {
	                gwajeongGbNm : $('#commissionedProcessing').find("#s_gwajeongGb option:checked").text(),
	                s_year       : $('#commissionedProcessing').find("#s_year").val(),
	                s_gwajeongGb : $('#commissionedProcessing').find("#s_gwajeongGb").val(),
	                s_hunryeonChasu : $('#commissionedProcessing').find("#s_hunryeonChasu").val(),
	            },
	            type : "post",
	            dataType : "json"
	        });

	        await commissionedProcessing.saveCallback01(result);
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
	                        url : contextRoot + "/commissioned/commissioned/completion/processing/saveSuryo.do",
	                        data : {
	                            gwajeongGbNm : $('#commissionedProcessing').find("#s_gwajeongGb option:checked").text(),
	                            s_year       : $('#commissionedProcessing').find("#s_year").val(),
	                            s_gwajeongGb : $('#commissionedProcessing').find("#s_gwajeongGb").val(),
	                            s_hunryeonChasu : $('#commissionedProcessing').find("#s_hunryeonChasu").val(),
	                            s_date		 : $('#commissionedProcessing').find('#s_date').val()
	                        },
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await commissionedProcessing.saveCallback02(result);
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
	            	commissionedProcessing.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	        console.error("대상자 생성 실패:", error);
	        dangerModal.show("오류", "대상자 생성 중 오류가 발생했습니다.");
	    }
	},
}
</script>