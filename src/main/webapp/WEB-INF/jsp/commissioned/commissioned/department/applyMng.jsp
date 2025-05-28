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

<div class="page-content" id="commissionedApplyMng" style="padding: 0.25rem 3px 3px 3px">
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
						<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<c:forEach var="item" items="${s_jechulYnList}">
							<input type="radio" class="form-check-input" name="s_jechulYn" id="s_jechulYn${item.code}" value="${item.code}" />
							<label class="form-check-label" for="s_jechulYn${item.code}">${item.name}&nbsp;&nbsp;</label>
						</c:forEach>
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
				<div class="col-sm-12">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">병과신청 대상 사관후보생</div>
						</div>
						<div class="col-sm-auto">
							<select class="form-select form-select-sm" name="s_jechulGb" id="s_jechulGb" title="제출구분 선택"></select>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApply02"><i class="bx bx-check-square"></i>일괄적용</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>																						
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedApplyMng-myContainer01">
							<div id="commissionedApplyMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedApplyMng-pagination01" class="tui-pagination"></div>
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
	commissionedApplyMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#commissionedApplyMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	});
	// 학군단 셀렉트 박스 설정
    $('#commissionedApplyMng').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
       ,code : 'hakgundanCd'
       ,name : 'hakgundanNm'
   ,optionLabel : "전체"
   });
 	// 제출구분 셀렉트 박스 설정
	commissionedApplyMng.s_jechulYnList = ${s_jechulYnList};	// 배정병과
	
	const options01 = [
	  { code: '', name: '전체' },
	  { code: 'Y', name: '제출' },
	  { code: 'N', name: '미제출' }
	];
	
	const $select01 = $('#commissionedApplyMng').find('#s_jechulGb');
	$select01.empty();
	
	options01.forEach(opt => {
	  $select01.append(new Option(opt.name, opt.code));
	});
	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedApplyMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#commissionedApplyMng').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) commissionedApplyMng.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#commissionedApplyMng').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		commissionedApplyMng.searchCadet("all");
	});

	// 조회
	$('#commissionedApplyMng').find("#btnSelect01").on("click", function() {
		commissionedApplyMng.selectList01();
	});
	// 일관적용
	$('#commissionedApplyMng').find("#btnApply02").on("click", function() {
		commissionedApplyMng.rowApply02();
	});
	// 저장
	$('#commissionedApplyMng').find("#btnDelete02").on("click", function() {
		commissionedApplyMng.rowDelete02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentRegisterChecklist.selectList01();
});

var commissionedApplyMng = {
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
	
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,
	
	s_jechulYnList : [],
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		commissionedApplyMng.initGrid01();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (commissionedApplyMng.dataView01) commissionedApplyMng.dataView01.destroy();
		if (commissionedApplyMng.grid01) commissionedApplyMng.grid01.destroy();
		
		// checkboxSelector 생성
		commissionedApplyMng.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		commissionedApplyMng.columns01 = [
			commissionedApplyMng.checkboxSelector01.getColumnDefinition(),
			{id: "no"			,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sagwanNo"		,name: "후보생번호"	,field: "sagwanNo"			,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"		,name: "성명"			,field: "kname"				,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hakgundanNm"	,name: "소속"			,field: "hakgundanNm"		,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgwaNm"		,name: "학과(정공)"	,field: "hakgwaNm"			,minWidth:  100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sexNm"		,name: "성별"			,field: "sexNm"				,minWidth:  100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "birthDt"		,name: "생년월일"		,field: "birthDt"			,minWidth:  100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "btnInput"		,name: "신청서"		,field: "btnInput"			,maxWidth: 	60	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: Slick.Formatters.ButtonSearch},
		  	{id: "inputYn"		,name: "작성"			,field: "inputYn"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false	,formatter: Slick.Formatters.Checkmark,		editor: Slick.Editors.Checkbox},
		  	{id: "jechulYn"		,name: "제출"			,field: "jechulYn"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false	,formatter: Slick.Formatters.Checkmark,		editor: Slick.Editors.Checkbox},
		  	{id: "jimangNm1"	,name: "1희망"		,field: "jimangNm1"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jimangNm2"	,name: "2희망"		,field: "jimangNm2"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jimangNm3"	,name: "3희망"		,field: "jimangNm3"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jimangNm4"	,name: "4희망"		,field: "jimangNm4"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jimangNm5"	,name: "5희망"		,field: "jimangNm5"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jimangNm6"	,name: "6희망"		,field: "jimangNm6"			,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false},
	  	];

		// instantiate SlickGrid and SlickDataView
		commissionedApplyMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		commissionedApplyMng.grid01 = new Slick.Grid("#commissionedApplyMng-myGrid01", commissionedApplyMng.dataView01, commissionedApplyMng.columns01, commissionedApplyMng.options01);
		commissionedApplyMng.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		commissionedApplyMng.grid01.registerPlugin(commissionedApplyMng.checkboxSelector01);

		commissionedApplyMng.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#commissionedApplyMng-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		commissionedApplyMng.grid01.registerPlugin(commissionedApplyMng.resizer01);
		
	  	// 페이징 처리
	    commissionedApplyMng.pagination01 = new tui.Pagination('#commissionedApplyMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    commissionedApplyMng.dataView01.setPagingOptions({ pageSize: 20 });
	    commissionedApplyMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			commissionedApplyMng.grid01.getEditController().commitCurrentEdit();
			commissionedApplyMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			commissionedApplyMng.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#commissionedApplyMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    //if (commissionedApplyMng.createHeaderRow01) commissionedApplyMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		commissionedApplyMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			commissionedApplyMng.grid01.updateRowCount();
			commissionedApplyMng.grid01.render();
			
			// 총 건수 표시
			$('#commissionedApplyMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			commissionedApplyMng.pagination01.reset(args.itemCount);
		});
		
		commissionedApplyMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			commissionedApplyMng.grid01.invalidateRows(args.rows);
			commissionedApplyMng.grid01.render();
		});
		
		commissionedApplyMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    commissionedApplyMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			commissionedApplyMng.pagination01.movePageTo(1);
		});
		
		commissionedApplyMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = commissionedApplyMng.pagination01.getCurrentPage();
			var activeRow = commissionedApplyMng.grid01.activeRow + (commissionedApplyMng.pagination01._options.itemsPerPage * (commissionedApplyMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") commissionedApplyMng.dataView01.items[activeRow].stat = "U";
			
		});
		
		// KeyDown 이벤트 처리
		commissionedApplyMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				commissionedApplyMng.grid01.getEditController().commitCurrentEdit();
				var item = commissionedApplyMng.dataView01.getItem(args.row);
				
				// 과목 검색 실행
				if (args.cell == 7) commissionedApplyMng.searchSubject01(item);
			}
		});
		
		// 클릭 이벤트 처리
		commissionedApplyMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			commissionedApplyMng.grid01.getEditController().commitCurrentEdit();

			var item = commissionedApplyMng.dataView01.getItem(args.row);
	    	    	
			// 신규(C) 아니면 return
			if (item.stat != "C") return;

			// 과목검색 버튼
	    	if (args.cell == 8) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		commissionedApplyMng.searchSubject01(item, "all");
			  	}
	    	}
		});
		
		commissionedApplyMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = commissionedApplyMng.dataView01.getItem(args.rows[0]);
		});
		
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/department/applyMng/selectByeonggwaList.do",
				data : {
					s_year			: $('#commissionedResultMng').find("#s_year").val(),
					s_gwajeongGb	: $('#commissionedResultMng').find("#s_gwajeongGb").val(),
					s_hakgundanCd	: $('#commissionedResultMng').find("#s_hakgundanCd").val(),
					s_jechulYn		: $('#commissionedResultMng').find("#s_jechulYn").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}"
				},
				success : commissionedApplyMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		commissionedApplyMng.initGrid01();
		
		commissionedApplyMng.data01 = resultList;
		// stat, id, No. 설정
		for (var i = 0; i < commissionedApplyMng.data01.length; i++){
			commissionedApplyMng.data01[i].stat 	= "R";
			commissionedApplyMng.data01[i].id 	= "id_" + i;
			commissionedApplyMng.data01[i].no 	= i + 1;
			commissionedApplyMng.data01[i].sort 	= (commissionedApplyMng.data01[i].sort) ? commissionedApplyMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			commissionedApplyMng.data01[i].btnInput="작성";
		}
		commissionedApplyMng.dataView01.beginUpdate();
		commissionedApplyMng.dataView01.setItems(commissionedApplyMng.data01);
		commissionedApplyMng.dataView01.endUpdate();
		
		commissionedApplyMng.grid01.setFocus();
		commissionedApplyMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		commissionedApplyMng.grid01.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#commissionedApplyMng').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#commissionedApplyMng").find("#s_sagwanNo").val($('#commissionedApplyMng').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#commissionedApplyMng').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#commissionedApplyMng').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},
}
</script>