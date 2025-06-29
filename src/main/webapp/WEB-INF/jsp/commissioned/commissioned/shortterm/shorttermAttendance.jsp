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

<div class="page-content" id="commissionedShorttermAttendance" style="padding: 0.25rem 3px 3px 3px">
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
		<div class="card-body d-flex flex-row gap-5" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-5">
				<div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-3 d-flex gap-2">
						<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
					</div>
					<div class="col-3 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
						</select>
					</div>
					<div class="d-flex flex-row col-3 gap-2">
						<input type="text" class="form-control form-control-sm" name="s_kname" id="s_kname" placeholder="성명" title="성명">
					</div>
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect01">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
	</div>
	<!-- 일괄적용 탭 -->
	<div class="card mb-1">
		<div class="card-body d-flex flex-row gap-3" style="padding: 8px;">
			<div class="ms-1 d-flex align-items-center" style="white-space: nowrap; min-width: 150px;">출석통지서 정보 일괄적용</div>
			<!--출석일시-->
			<div class="d-flex flex-row col-2">
				<div class="d-flex align-items-center" style="min-width: 60px;">출석일시</div>
				<div class="input-group input-group-sm d-flex flex-a-c">
					<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="i_tonjiseo_chulseok_dt" id="i_tonjiseo_chulseok_dt" title="출석일시">
					<input type="text" class="form-control form-control-sm flatpickr time-num text-center" name="i_tonjiseo_chulseok_time" id="i_tonjiseo_chulseok_time" title="출석시간" placeholder="시간" value="00:00">
				</div>
			</div>
			<!--출석장소-->
			<div class="d-flex flex-row col-2">
				<div class="d-flex align-items-center" style="min-width: 60px;">출석장소</div>
				<input type="text" class="form-control form-control-sm" name="i_tonjiseo_chulseok_jangso" id="i_tonjiseo_chulseok_jangso" placeholder="출석장소" title="출석장소">
			</div>
			<!--복장-->
			<div class="d-flex flex-row col-2">
				<div class="d-flex align-items-center" style="min-width: 40px;">복장</div>
				<input type="text" class="form-control form-control-sm" name="i_tonjiseo_chulseok_bokjang" id="i_tonjiseo_chulseok_bokjang" value="전투복" placeholder="전투복" title="전투복" readonly>
			</div>
			<!--일괄적용 버튼-->
			<div class="d-flex align-items-start">
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApply01"><i class="bx bx-check-square"></i>일괄적용</button>
				</div>
			</div>
		</div>
	</div>
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row justify-content-between mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">학사사관 / 단기간부사관 임관 적부 심의 대상자</div>
						</div>
						<div class="col-sm-auto d-flex align-items-center gap-2">
							<div class="col-sm-auto">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGigan02"><i class="bx bx-check-square"></i>통지서번호부여</button>
							</div> 
							<div class="col-sm-auto">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGigan02"><i class="bx bx-check-square"></i>출석통지서</button>
							</div> 
							<div class="col-sm-auto">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnGigan02"><i class="bx bx-check-square"></i>저장</button>
							</div> 
							<div class="col-sm text-end" style="max-width: 100px;" id="rowCnt01">총 0 건</div>
						</div> 
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedShorttermAttendance-myContainer01">
							<div id="commissionedShorttermAttendance-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedShorttermAttendance-pagination01" class="tui-pagination"></div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>

<script>
$(document).ready(function() {

	var commissionedShorttermAttendance = {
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
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
		},
		//---------------------------------------------------
		// 전체 그리드 초기화 
		//---------------------------------------------------
		initGridAll : function() {
			commissionedShorttermAttendance.initGrid01();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (commissionedShorttermAttendance.dataView01) commissionedShorttermAttendance.dataView01.destroy();
			if (commissionedShorttermAttendance.grid01) commissionedShorttermAttendance.grid01.destroy();


			commissionedShorttermAttendance.columns01 = [
				{id: "_selected_"		,name: ""				,field: "selected"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: Slick.Formatters.Checkmark,		editor: Slick.Editors.Checkbox},
				{id: "seq"		,name: "No."				,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
				{id: "sagwanNo", name: "후보생번호"			,field: "sagwanNo", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
				{id: "kname"			,name: "성명"			,field: "kname"			,minWidth: 80	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "hakgundanNm", name: "소속", field: "hakgundanNm", minWidth: 120, cssClass: "text-center", resizable: true, sortable: false },
				{id: "sexNm", name: "성별", field: "sexNm", minWidth: 80, cssClass: "text-center", resizable: true, sortable: false },
				{id: "birthDt", name: "생년월일", field: "birthDt", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
				{id: "tonjiseoNo", name: "통지서번호", field: "tonjiseoNo", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
				{id: "tonjiseoChulseokDt", name: "일시", field: "tonjiseoChulseokDt", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
				{id: "tonjiseoBokjang", name: "복장", field: "tonjiseoBokjang", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
				{id: "tonjiseoChulseokJangso", name: "장소", field: "tonjiseoChulseokJangso", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false },
				
			];

			// instantiate SlickGrid and SlickDataView
			commissionedShorttermAttendance.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedShorttermAttendance.grid01 = new Slick.Grid("#commissionedShorttermAttendance-myGrid01", commissionedShorttermAttendance.dataView01, commissionedShorttermAttendance.columns01, commissionedShorttermAttendance.options01);
			commissionedShorttermAttendance.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));

			commissionedShorttermAttendance.resizer01 = new Slick.Plugins.Resizer({
				container: '#commissionedShorttermAttendance-myContainer01', // DOM element selector, can be an ID or a class name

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
			commissionedShorttermAttendance.grid01.registerPlugin(commissionedShorttermAttendance.resizer01);

			// 페이징 처리
			commissionedShorttermAttendance.pagination01 = new tui.Pagination('#commissionedShorttermAttendance-pagination01', {
				totalItems: 0,
				itemsPerPage: 20,
				visiblePages: 10,
			});
			commissionedShorttermAttendance.dataView01.setPagingOptions({ pageSize: 20 });
			commissionedShorttermAttendance.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				commissionedShorttermAttendance.grid01.getEditController().commitCurrentEdit();
				commissionedShorttermAttendance.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

				// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
				commissionedShorttermAttendance.grid01.setSelectedRows([]);
			});

			// 총 건수 초기화
			$('#commissionedShorttermAttendance').find('#rowCnt01').text("총 0 건");

			// 헤더 grouping 함수 있는 경우 실행
			// if (commissionedShorttermAttendance.createHeaderRow01) commissionedShorttermAttendance.createHeaderRow01();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedShorttermAttendance.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedShorttermAttendance.grid01.updateRowCount();
				commissionedShorttermAttendance.grid01.render();
				
				// 총 건수 표시
				$('#commissionedShorttermAttendance').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				commissionedShorttermAttendance.pagination01.reset(args.itemCount);
			});

			commissionedShorttermAttendance.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedShorttermAttendance.grid01.invalidateRows(args.rows);
				commissionedShorttermAttendance.grid01.render();
			});

			commissionedShorttermAttendance.grid01.onSort.subscribe(function (e, args) {
				sortCol = args.sortCol.field;
				
				// using native sort with comparer
				commissionedShorttermAttendance.dataView01.sort(comparer, args.sortAsc);
				// 첫 페이지로 이동
				commissionedShorttermAttendance.pagination01.movePageTo(1);
			});

			commissionedShorttermAttendance.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = commissionedShorttermAttendance.pagination01.getCurrentPage();
				var activeRow = commissionedShorttermAttendance.grid01.activeRow + (commissionedShorttermAttendance.pagination01._options.itemsPerPage * (commissionedShorttermAttendance.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") commissionedShorttermAttendance.dataView01.items[activeRow].stat = "U";
				
			});

			// // 헤더 grouping 관련 다시 그리기
			// commissionedShorttermAttendance.grid01.onRendered.subscribe(function (e, args) {
			// 	commissionedShorttermAttendance.createHeaderRow01();
			// });
		},
		//---------------------------------------------------
		// 리스트 조회 
		//---------------------------------------------------
	//---------------------------------------------------
		// 리스트 조회 
		//---------------------------------------------------
		selectList01 : function() {
			$.ajax({
				url : contextRoot + "/commissioned/commissioned/shortterm/shorttermWriteOpinion/selectList.do",
				data : {
					s_year			: $('#commissionedShorttermAttendance').find("#s_year").val(),
					s_gwajeongGb	: $('#commissionedShorttermAttendance').find("#s_gwajeongGb").val(),
					s_hakgundanCd	: $('#commissionedShorttermAttendance').find("#s_hakgundanCd").val(),
					s_sagwanNo		: $('#commissionedShorttermAttendance').find("#s_sagwanNo").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				type : 'POST',
				success : function(responseData){
					console.log("responseData : ",responseData);
					commissionedShorttermAttendance.selectListCallback01(responseData, responseData.resultList);
				}
			});
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedShorttermAttendance.initGrid01();
			
			commissionedShorttermAttendance.data01 = resultList;
			console.log("resultList2 : ",resultList);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedShorttermAttendance.data01.length; i++){
				commissionedShorttermAttendance.data01[i].stat 	= "R";
				commissionedShorttermAttendance.data01[i].id 	= "id_" + i;
				commissionedShorttermAttendance.data01[i].no 	= i + 1;
				commissionedShorttermAttendance.data01[i].sort 	= (commissionedShorttermAttendance.data01[i].sort) ? commissionedShorttermAttendance.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				commissionedShorttermAttendance.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			}
			commissionedShorttermAttendance.dataView01.beginUpdate();
			commissionedShorttermAttendance.dataView01.setItems(commissionedShorttermAttendance.data01);
			commissionedShorttermAttendance.dataView01.endUpdate();
			
			commissionedShorttermAttendance.grid01.setFocus();
			commissionedShorttermAttendance.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedShorttermAttendance.grid01.setActiveCell(0, 0);
		},
	};
	//--------------------------------------------------- 
	// 메뉴정보 설정
	//---------------------------------------------------
	commissionedShorttermAttendance.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    // 날짜 선택기
    flatpickr($('#commissionedShorttermAttendance').find('.date-num'), {dateFormat: "Y-m-d", allowInput: true}); 
    
    // 시간 선택기
    flatpickr($('#commissionedShorttermAttendance').find('.time-num'), {
        enableTime: true,
        noCalendar: true,
        dateFormat: "H:i",
        time_24hr: true,
        minuteIncrement: 1,
        allowInput: true
    });

	//---------------------------------------------------
	// 검색조건 초기값 설정
	//---------------------------------------------------
    $('#commissionedShorttermAttendance').find('#i_tonjiseo_chulseok_dt').val("${SYSDATE}");

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#commissionedShorttermAttendance').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
    	,item07		 : "Y"
    	,like		 : "1%"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedShorttermAttendance.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#commissionedShorttermAttendance').find("#s_year").on("change", function(e) {
		$('#commissionedSchoolInqueryResult').find('#s_gwajeongGb').setCommonCodeList({
	        daeCd  	 : 'DC010'
			,sayongYn 	 : "Y"
			,item02		 : "Y"
			,item07		 : "Y"
			,like		 : "1%"
	        ,s_year      : $('#commissionedShorttermAttendance').find("#s_year").val()
		});
	});
	// 조회
	$('#commissionedShorttermAttendance').find("#btnSelect01").on("click", function() {
		commissionedShorttermAttendance.selectList01();
	});
});
</script>