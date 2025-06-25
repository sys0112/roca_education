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

<div class="page-content" id="commissionedList" style="padding: 0.25rem 3px 3px 3px">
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
							<input type="text" class="form-control form-control-sm" name="s_sagwanNo" id="s_sagwanNo" placeholder="후보생 번호" title="후보생 번호">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchCadet">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_kname" id="s_kname" placeholder="후보생 이름" title="후보생 이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
						<!--<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택">
						</select>-->
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
						<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
						<!--<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>-->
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
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">임관대상자 연명부</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedList-myContainer01">
							<div id="commissionedList-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedList-pagination01" class="tui-pagination"></div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>

<script>
//src="${contextRoot}/assets/js/commissioned/commissioned/commissioned/list.js" type="text/javascript"
$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	commissionedList.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#commissionedList').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedList').find('#s_hunryeonChasu').setCommonCodeList({
		    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedList').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedList').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	// 훈련구분
    $('#commissionedList').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#commissionedList').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#commissionedList').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
	// 권역구분
    $('#commissionedList').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
    	 ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	});
 	// 학군단 셀렉트 박스 설정
    $('#commissionedList').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
       ,code : 'hakgundanCd'
       ,name : 'hakgundanNm'
   ,optionLabel : "전체"
   });
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedList.gwajeongGbList = ${gwajeongGbList};
	commissionedList.gyeolgwaGbList = ${gyeolgwaGbList};
	commissionedList.byeonggwaCdList = ${byeonggwaCdList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedList.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#commissionedList').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) commissionedList.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#commissionedList').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		commissionedList.searchCadet("all");
	});
	// 검색조건: 연도 변경
	$('#commissionedList').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedList').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedList').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedList').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedList').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedList').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedList').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedList').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#commissionedList').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#commissionedList').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#commissionedList').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	
	// 조회
	$('#commissionedList').find("#btnSelect01").on("click", function() {
		commissionedList.selectList01();
	});
	
	// 엑셀
	$('#commissionedList').find("#btnExcel01").on("click", function() {
		commissionedList.excel01();
	});
});
//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var commissionedList = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	pagination01 : null,
	grid01 : null,
	dataView01 : null,
	data01 : {},
	columns01 : [],
	options01 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
	},

	gwajeongGbList : [],
	gyeolgwaGbList : [],
	byeonggwaCdList : [],
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		commissionedList.initGrid01();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (commissionedList.dataView01) commissionedList.dataView01.destroy();
		if (commissionedList.grid01) commissionedList.grid01.destroy();


		commissionedList.columns01 = [
		  	{id: "no"				,name: "No."							,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwajeongGb"		,name: "과정구분"							,field: "gwajeongGb"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,formatter: SelectFormatter	,dataSource: commissionedList.gwajeongGbList},
		  	{id: "sagwanNo"			,name: "후보생번호"						,field: "sagwanNo"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"								,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "cname"			,name: "한자이름"							,field: "cname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "birthDt"			,name: "생년월일"							,field: "birthDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hyeolaekType"		,name: "혈액형"							,field: "hyeolaekType"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgundanNm"		,name: "학군단"							,field: "hakgundanNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gisu"				,name: "기수"								,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyeolgwaGb"		,name: "최종 임관여부"						,field: "gyeolgwaGb"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,formatter: SelectFormatter	,dataSource: commissionedList.gyeolgwaGbList},
		  	{id: "imgwanGyegeup"	,name: "임관계급"							,field: "imgwanGyegeup"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gunbeon"			,name: "군번"								,field: "gunbeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "byeonggwaCd"		,name: "병과분류"							,field: "byeonggwaCd"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,formatter: SelectFormatter	,dataSource: commissionedList.byeonggwaCdList},
		  	{id: "bigo"				,name: "비고"								,field: "bigo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text}
	  	];

		// instantiate SlickGrid and SlickDataView
		commissionedList.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		commissionedList.grid01 = new Slick.Grid("#commissionedList-myGrid01", commissionedList.dataView01, commissionedList.columns01, commissionedList.options01);
		commissionedList.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));

		commissionedList.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#commissionedList-myContainer01', // DOM element selector, can be an ID or a class name
		
		     // optionally define some padding and dimensions
		     rightPadding: 0,    // defaults to 0
		     bottomPadding: 90,  // defaults to 20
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
		commissionedList.grid01.registerPlugin(commissionedList.resizer01);
		
	  	// 페이징 처리
	    commissionedList.pagination01 = new tui.Pagination('#commissionedList-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    commissionedList.dataView01.setPagingOptions({ pageSize: 20 });
	    commissionedList.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			commissionedList.grid01.getEditController().commitCurrentEdit();
			commissionedList.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			commissionedList.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#commissionedList').find('#rowCnt01').text("총 0 건");
	    
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		commissionedList.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			commissionedList.grid01.updateRowCount();
			commissionedList.grid01.render();
			
			// 총 건수 표시
			$('#commissionedList').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			commissionedList.pagination01.reset(args.itemCount);
		});
		
		commissionedList.dataView01.onRowsChanged.subscribe(function (e, args) {
			commissionedList.grid01.invalidateRows(args.rows);
			commissionedList.grid01.render();
		});
		
		commissionedList.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    commissionedList.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			commissionedList.pagination01.movePageTo(1);
		});

		commissionedList.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = commissionedList.pagination01.getCurrentPage();
			var activeRow = commissionedList.grid01.activeRow + (commissionedList.pagination01._options.itemsPerPage * (commissionedList.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") commissionedList.dataView01.items[activeRow].stat = "U";
			
		});
		
	},
	
	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#commissionedList').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#commissionedList").find("#s_sagwanNo").val($('#commissionedList').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#commissionedList').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#commissionedList').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		console.log("selectList");
		var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/commissioned/list/selectImgwanList.do",
				data : {
					s_year			: $('#commissionedList').find("#s_year").val(),
					s_gwajeongGb	: $('#commissionedList').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#commissionedList').find("#s_hunryeonChasu").val(),
					s_jungdaeGb		: $('#commissionedList').find("#s_jungdaeGb").val(),
					//s_gwonyeokGb	: $('#commissionedList').find("#s_gwonyeokGb").val(),
					//s_hakgundanCd	: $('#commissionedList').find("#s_hakgundanCd").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : commissionedList.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		commissionedList.initGrid01();
		
		commissionedList.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < commissionedList.data01.length; i++){
			commissionedList.data01[i].stat 	= "R";
			commissionedList.data01[i].id 	= "id_" + i;
			commissionedList.data01[i].no 	= i + 1;
			commissionedList.data01[i].sort 	= (commissionedList.data01[i].sort) ? commissionedList.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		commissionedList.dataView01.beginUpdate();
		commissionedList.dataView01.setItems(commissionedList.data01);
		commissionedList.dataView01.endUpdate();
		
		commissionedList.grid01.setFocus();
		commissionedList.grid01.invalidate();
		
		// 첫번째 Row 선택
		commissionedList.grid01.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (commissionedList.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
						
			exportExcelForGrid("임관성적 리스트", commissionedList.grid01.getColumns(), commissionedList.dataView01.getItems(), commissionedList.menuInfo);
		
		}
	},
}

</script>