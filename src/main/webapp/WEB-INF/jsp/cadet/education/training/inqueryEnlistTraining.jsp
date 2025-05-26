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

<div class="page-content" id="cadetInqueryEnlistTraining" style="padding: 0.25rem 3px 3px 3px">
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
		<form name="searchForm" id="searchForm">
			<div class="row align-items-center">
				<div class="col-sm-1">
					<input type="number" size="4" maxlength="4" value="${TrainingSchedule.curYear}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="훈련구분 선택"></select>
				</div>
				<div class="col-sm-auto d-flex gap-4" id="searchSub">
					<div>
						<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택"></select>
					</div>
					<div>
						<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
					</div>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>
				</div>
			</div>
		</form>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-7">
					<div class="row align-items-center mb-1">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">훈련일정별 인원 집계</div>
						</div>
						<div class="col-sm-4 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="cadetInqueryEnlistTraining-myContainer01">
							<div id="cadetInqueryEnlistTraining-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-5">
					<div class="row align-items-center mb-1">
						<div class="col-sm-6 d-flex">
							<div class="align-items-center d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">후보생 리스트</div>
							</div>
						</div>
						<div class="col-sm-4 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel02"><i class="bx bx-spreadsheet"></i>엑셀</button>
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm d-flex" id="cadetInqueryEnlistTraining-myContainer02">
							<div id="cadetInqueryEnlistTraining-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>	
	
	<!-- 양식다운로드용 그리드 -->
	<div id="cadetInqueryEnlistTraining-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="cadetInqueryEnlistTraining.uploadExcel();" />		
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
	cadetInqueryEnlistTraining.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// flatpickr 설정
	//---------------------------------------------------
    flatpickr($('#cadetInqueryEnlistTraining').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#cadetInqueryEnlistTraining').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
	    ,callbackFunc : function() {
	    	// 훈련기간인 경우
	    	if ("${trainingSchedule.curYn}" == "Y") $('#cadetInqueryEnlistTraining').find('#s_gwajeongGb').val("${trainingSchedule.curGwajeong}");
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetInqueryEnlistTraining').find('#s_gwajeongGb').val("111");
	    		$('#cadetInqueryEnlistTraining').find('#s_gwajeongGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 훈련구분
    $('#cadetInqueryEnlistTraining').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "훈련구분 선택"
	    ,callbackFunc : function() {
	    	// '10', '20' 제거
	    	$('#cadetInqueryEnlistTraining').find('#s_hunryeonGb option[value=10]').remove();
	    	$('#cadetInqueryEnlistTraining').find('#s_hunryeonGb option[value=20]').remove();
	    }
	});
	// 권역구분
    $('#cadetInqueryEnlistTraining').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
	    ,optionLabel : "권역 선택"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetInqueryEnlistTraining').find('#s_gwonyeokGb').val("");
	    		$('#cadetInqueryEnlistTraining').find('#s_gwonyeokGb').attr("disabled", true);	// 비활성화
	    	}
	    }
	});
	// 학군단
    $('#cadetInqueryEnlistTraining').find('#s_hakgundanCd').setCommonCodeList({
        url  	     : contextRoot + "/common/selectRntcList.do"
        ,valueField  : 'hakgundanCd'
        ,labelField  : 'hakgundanNm'
        ,s_gwonyeokGb: $('#cadetInqueryEnlistTraining').find("#s_gwonyeokGb").val()
	    ,optionLabel : "학군단 선택"
	    ,callbackFunc : function() {
	    	// 학군단 훈육관인 경우
	    	if ("${LoginUserVO.rntcYn}" == "Y") {
	    		$('#cadetInqueryEnlistTraining').find('#s_hakgundanCd').val("${LoginUserVO.buseoCd.substring(2)}");
	    		$('#cadetInqueryEnlistTraining').find('#s_hakgundanCd').attr("disabled", true);	// 비활성화
	    	}
	    }
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	cadetInqueryEnlistTraining.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 과정구분 변경
	$('#cadetInqueryEnlistTraining').find('#s_gwajeongGb').on("change", function(e) {
		// 전체 그리드 초기화
		cadetInqueryEnlistTraining.initGridAll();
		
		// 학군사관(111) 여부에 따라 서브 조회조건 Visible 처리
		if ($('#cadetInqueryEnlistTraining').find('#s_gwajeongGb').val() == "111") {
			$('#cadetInqueryEnlistTraining').find('#searchSub').removeClass("d-none");
		} else {
			$('#cadetInqueryEnlistTraining').find('#searchSub').addClass("d-none");
			$('#cadetInqueryEnlistTraining').find('#s_hakgundanCd').val("");
		}
	});
	// 검색조건: 권역구분 변경
	$('#cadetInqueryEnlistTraining').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#cadetInqueryEnlistTraining').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/common/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#cadetInqueryEnlistTraining').find("#s_gwonyeokGb").val()
		    ,optionLabel : "학군단 선택"
		});
	});
	// 검색조건: 학군단 변경
	$('#cadetInqueryEnlistTraining').find('#s_hakgundanCd').on("change", function(e) {
		// 전체 그리드 초기화
		cadetInqueryEnlistTraining.initGridAll();
	});

	// 조회
	$('#cadetInqueryEnlistTraining').find("#btnSelect01").on("click", function() {
		// 전체 그리드 초기화
		cadetInqueryEnlistTraining.initGridAll();

		cadetInqueryEnlistTraining.selectList01();
	});
	// 엑셀01
	$("#cadetInqueryEnlistTraining").find("#btnExcel01").on("click", function() {
		cadetInqueryEnlistTraining.excel01();
	});
	// 엑셀02
	$("#cadetInqueryEnlistTraining").find("#btnExcel02").on("click", function() {
		cadetInqueryEnlistTraining.excel02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//cadetInqueryEnlistTraining.selectList01();
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var cadetInqueryEnlistTraining = {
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
		// 합계 보여줄 Footer
		createFooterRow: true,
		showFooterRow: true,
		footerRowHeight: headerHeight,	
	},
	options02 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	dsIpgyoYnList : [
		{"code": "Y", "name": "입교"},
		{"code": "N", "name": "미입교"},
	],
	bigoList : [
		{"code": "", "name": ""},
		{"code": "1", "name": "임관유예자"},
		{"code": "2", "name": "유급자"},
		{"code": "3", "name": "4-2휴학자"},
	],
	// Grouping Provider
	groupItemMetadataProvider01 : null,

	//---------------------------------------------------
	// 소계 Formatter
	//---------------------------------------------------
	sumTotalsFormatter01 : function(totals, columnDef, grid) {
		var val = totals.sum && totals.sum[columnDef.field];
		
		if (columnDef.field == "hakgundanNmSub") return "<center>소  계</center>"
		if (val != null) {
		    return "" + ((Math.round(parseFloat(val)*100)/100));
		}
		return "";
	},

	//---------------------------------------------------
	// FooterRow 합계 행 설정
	//---------------------------------------------------
	updateTotalFooter01 : function() {
		var data = cadetInqueryEnlistTraining.dataView01.items;
	    var allInwon = 0, inInwon = 0, noInwon = 0, dupInwon = 0;
	    var i = data.length;
	    while (i--) {
	    	allInwon += (parseInt(data[i].allInwon));
	    	inInwon += (parseInt(data[i].inInwon));
	    	noInwon += (parseInt(data[i].noInwon));
	    	dupInwon += (parseInt(data[i].dupInwon));
	    }
	    $(cadetInqueryEnlistTraining.grid01.getFooterRowColumn("no")).html(`&nbsp;`);
	    $(cadetInqueryEnlistTraining.grid01.getFooterRowColumn("hunryeonNm")).html(`<div class="text-center ms-1">합  계</div>`);
	    $(cadetInqueryEnlistTraining.grid01.getFooterRowColumn("hakgundanNmSub")).html(`&nbsp;`);
	    $(cadetInqueryEnlistTraining.grid01.getFooterRowColumn("ratIn")).html(`&nbsp;`);
	    $(cadetInqueryEnlistTraining.grid01.getFooterRowColumn("allInwon")).html(`<div class="text-center ms-1">\${allInwon}</div>`);
	    $(cadetInqueryEnlistTraining.grid01.getFooterRowColumn("inInwon")).html(`<div class="text-center ms-1">\${inInwon}</div>`);
	    $(cadetInqueryEnlistTraining.grid01.getFooterRowColumn("noInwon")).html(`<div class="text-center ms-1">\${noInwon}</div>`);
	    $(cadetInqueryEnlistTraining.grid01.getFooterRowColumn("dupInwon")).html(`<div class="text-center text-danger ms-1">\${dupInwon}</div>`);
	},


	//---------------------------------------------------
	// 훈련별 Grouping
	//---------------------------------------------------
	groupByHunryeon01 : function() {
		cadetInqueryEnlistTraining.dataView01.setGrouping({
		    getter: "hunryeonNm",
		    //formatter: function (g) {
		    //  //return "훈련:  " + g.value + "  <span style='color:green'>(" + g.count + " items)</span>";
		    //},
		    aggregators: [
		      new Slick.Data.Aggregators.Sum("allInwon"),
		      new Slick.Data.Aggregators.Sum("inInwon"),
		      new Slick.Data.Aggregators.Sum("noInwon"),
		      new Slick.Data.Aggregators.Sum("dupInwon"),
		    ],
		    aggregateCollapsed: false,
		    lazyTotalsCalculation: true,
		});
		cadetInqueryEnlistTraining.grid01.invalidate();
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		cadetInqueryEnlistTraining.initGrid01();
		cadetInqueryEnlistTraining.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (cadetInqueryEnlistTraining.dataView01) cadetInqueryEnlistTraining.dataView01.destroy();
		if (cadetInqueryEnlistTraining.grid01) cadetInqueryEnlistTraining.grid01.destroy();
		
		// Grouping Provider
		cadetInqueryEnlistTraining.groupItemMetadataProvider01 = new Slick.Data.GroupItemMetadataProvider({
			groupFocusable: false,
		});

		cadetInqueryEnlistTraining.columns01 = [
		  	{id: "no"					,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center"			,resizable: false	,sortable: false},
		  	{id: "hunryeonNm"			,name: "훈련명"		,field: "hunryeonNm"	,minWidth: 250	,cssClass: ""						,resizable: true	,sortable: false},
		  	{id: "hakgundanNmSub"		,name: "학군단"		,field: "hakgundanNmSub",minWidth: 200	,cssClass: ""						,resizable: true	,sortable: false	,groupTotalsFormatter: cadetInqueryEnlistTraining.sumTotalsFormatter01},
		  	{id: "ratIn"				,name: "입교비율"		,field: "ratIn"			,minWidth: 100	,cssClass: "text-center"			,resizable: true	,sortable: false},
		  	{id: "allInwon"				,name: "등록인원"		,field: "allInwon"		,minWidth:  60	,cssClass: "text-center"			,resizable: true	,sortable: false	,groupTotalsFormatter: cadetInqueryEnlistTraining.sumTotalsFormatter01},
		  	{id: "inInwon"				,name: "입교인원"		,field: "inInwon"		,minWidth:  60	,cssClass: "text-center"			,resizable: true	,sortable: false	,groupTotalsFormatter: cadetInqueryEnlistTraining.sumTotalsFormatter01},
		  	{id: "noInwon"				,name: "미입교인원"	,field: "noInwon"		,minWidth:  60	,cssClass: "text-center"			,resizable: true	,sortable: false	,groupTotalsFormatter: cadetInqueryEnlistTraining.sumTotalsFormatter01},
		  	{id: "dupInwon"				,name: "중복인원"		,field: "dupInwon"		,minWidth:  60	,cssClass: "text-center text-danger",resizable: true	,sortable: false	,groupTotalsFormatter: cadetInqueryEnlistTraining.sumTotalsFormatter01},
		];

		// instantiate SlickGrid and SlickDataView
		cadetInqueryEnlistTraining.dataView01 = new Slick.Data.DataView({
			groupItemMetadataProvider: cadetInqueryEnlistTraining.groupItemMetadataProvider01,
			inlineFilters: true,
		});
		cadetInqueryEnlistTraining.grid01 = new Slick.Grid("#cadetInqueryEnlistTraining-myGrid01", cadetInqueryEnlistTraining.dataView01, cadetInqueryEnlistTraining.columns01, cadetInqueryEnlistTraining.options01);
		cadetInqueryEnlistTraining.grid01.setSelectionModel(new Slick.RowSelectionModel());
		cadetInqueryEnlistTraining.grid01.registerPlugin(cadetInqueryEnlistTraining.groupItemMetadataProvider01);

		cadetInqueryEnlistTraining.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#cadetInqueryEnlistTraining-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 124,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        //maxHeight: 124,
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		cadetInqueryEnlistTraining.grid01.registerPlugin(cadetInqueryEnlistTraining.resizer01);
	  	
		// 총 건수 초기화
	    $('#cadetInqueryEnlistTraining').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetInqueryEnlistTraining.createHeaderRow01) cadetInqueryEnlistTraining.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetInqueryEnlistTraining.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetInqueryEnlistTraining.grid01.updateRowCount();
			cadetInqueryEnlistTraining.grid01.render();
			
			// 총 건수 표시
			$('#cadetInqueryEnlistTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		cadetInqueryEnlistTraining.dataView01.onRowsChanged.subscribe(function (e, args) {
			cadetInqueryEnlistTraining.grid01.invalidateRows(args.rows);
			cadetInqueryEnlistTraining.grid01.render();
		});
		
		cadetInqueryEnlistTraining.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetInqueryEnlistTraining.dataView01.sort(comparer, args.sortAsc);
		});

		cadetInqueryEnlistTraining.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetInqueryEnlistTraining.dataView01.items[args.row].stat = "U";
		});

		cadetInqueryEnlistTraining.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = cadetInqueryEnlistTraining.dataView01.getItem(args.rows[0]);

			// 후보생별 훈련일정 조회
			setTimeout(function() {
				cadetInqueryEnlistTraining.selectList02(item);
			}, 100);
		});

		// 더블클릭 이벤트 처리
		cadetInqueryEnlistTraining.grid01.onDblClick.subscribe(function (e, args) {
			var item = cadetInqueryEnlistTraining.dataView01.getItem(args.row);
		});

		// 클릭 이벤트 처리
		cadetInqueryEnlistTraining.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetInqueryEnlistTraining.grid01.getEditController().commitCurrentEdit();
			var item = cadetInqueryEnlistTraining.dataView01.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (cadetInqueryEnlistTraining.dataView02) cadetInqueryEnlistTraining.dataView02.destroy();
		if (cadetInqueryEnlistTraining.grid02) cadetInqueryEnlistTraining.grid02.destroy();

		cadetInqueryEnlistTraining.columns02 = [
		  	{id: "no"			,name: "No."										,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "ipgyoYn"		,name: "<center>입교<br>처리</center>"					,field: "ipgyoYn"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sagwanNo"		,name: "후보생번호"									,field: "sagwanNo"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"		,name: "성명"											,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gisu"			,name: "<center>현재<br>기수</center>"					,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "seonbalGisu"	,name: "<center>선발<br>기수</center>"					,field: "seonbalGisu"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "haknyeon"		,name: "학년"											,field: "haknyeon"		,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sexNm"		,name: "성별"											,field: "sexNm"			,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "birthDt"		,name: "생년월일"										,field: "birthDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "dsIpgyoYn"	,name: "입교여부"										,field: "dsIpgyoYn"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: cadetInqueryEnlistTraining.dsIpgyoYnList},
		  	{id: "dsSayu"		,name: "미입교사유"									,field: "dsSayu"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gwamokIsuYn"	,name: "<center>과목<br>미이수자</center>"				,field: "gwamokIsuYn"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"			,name: "<center>기타사항<br>(임관유예,유급,휴학)</center>"	,field: "bigo"			,minWidth: 140	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor		,formatter: SelectFormatter	,dataSource: cadetInqueryEnlistTraining.bigoList},
		];

		// instantiate SlickGrid and SlickDataView
		cadetInqueryEnlistTraining.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		cadetInqueryEnlistTraining.grid02 = new Slick.Grid("#cadetInqueryEnlistTraining-myGrid02", cadetInqueryEnlistTraining.dataView02, cadetInqueryEnlistTraining.columns02, cadetInqueryEnlistTraining.options02);
		cadetInqueryEnlistTraining.grid02.setSelectionModel(new Slick.RowSelectionModel());

		cadetInqueryEnlistTraining.resizer02 = new Slick.Plugins.Resizer({
		 	container: '#cadetInqueryEnlistTraining-myContainer02', // DOM element selector, can be an ID or a class name
		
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
		cadetInqueryEnlistTraining.grid02.registerPlugin(cadetInqueryEnlistTraining.resizer02);
		
		// 총 건수 초기화
	    $('#cadetInqueryEnlistTraining').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (cadetInqueryEnlistTraining.createHeaderRow02) cadetInqueryEnlistTraining.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		cadetInqueryEnlistTraining.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			cadetInqueryEnlistTraining.grid02.updateRowCount();
			cadetInqueryEnlistTraining.grid02.render();
			
			// 총 건수 표시
			$('#cadetInqueryEnlistTraining').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		cadetInqueryEnlistTraining.dataView02.onRowsChanged.subscribe(function (e, args) {
			cadetInqueryEnlistTraining.grid02.invalidateRows(args.rows);
			cadetInqueryEnlistTraining.grid02.render();
		});
		
		cadetInqueryEnlistTraining.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    cadetInqueryEnlistTraining.dataView02.sort(comparer, args.sortAsc);
		});

		cadetInqueryEnlistTraining.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") cadetInqueryEnlistTraining.dataView02.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		cadetInqueryEnlistTraining.grid02.onRendered.subscribe(function (e, args) {
		});

		// KeyDown 이벤트 처리
		cadetInqueryEnlistTraining.grid02.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		cadetInqueryEnlistTraining.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			cadetInqueryEnlistTraining.grid02.getEditController().commitCurrentEdit();			
			var item = cadetInqueryEnlistTraining.dataView02.getItem(args.row);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('#cadetInqueryEnlistTraining').find('#searchForm').serializeFormData();
		
		// disabled input 수동 설정
		item.s_gwajeongGb = $('#cadetInqueryEnlistTraining').find('#s_gwajeongGb').val();
		item.s_gwonyeokGb = $('#cadetInqueryEnlistTraining').find('#s_gwonyeokGb').val();
		item.s_hakgundanCd = $('#cadetInqueryEnlistTraining').find('#s_hakgundanCd').val();
		
		// 검색조건: 훈련구분 확인
		if ($("#cadetInqueryEnlistTraining").find("#s_hunryeonGb").val() == "") {
			warningModal.show("확인", "훈련구분을 반드시 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#cadetInqueryEnlistTraining').find('#s_hunryeonGb').focus();
			});
			return;
		}
		
		var ajaxOption = {
			url : contextRoot + "/cadet/education/training/inqueryEnlistTraining/selectTotalList.do",
			data : item,
			success : cadetInqueryEnlistTraining.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		cadetInqueryEnlistTraining.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetInqueryEnlistTraining.data01.length; i++){
			cadetInqueryEnlistTraining.data01[i].stat 	= "R";
			cadetInqueryEnlistTraining.data01[i].id 	= "id_" + i;
			cadetInqueryEnlistTraining.data01[i].no 	= i + 1;
			cadetInqueryEnlistTraining.data01[i].sort 	= (cadetInqueryEnlistTraining.data01[i].sort) ? cadetInqueryEnlistTraining.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetInqueryEnlistTraining.dataView01.beginUpdate();
		cadetInqueryEnlistTraining.dataView01.setItems(cadetInqueryEnlistTraining.data01);
		cadetInqueryEnlistTraining.dataView01.endUpdate();
		
		cadetInqueryEnlistTraining.grid01.setFocus();
		cadetInqueryEnlistTraining.grid01.invalidate();
		
		// 훈련별 Grouping
		cadetInqueryEnlistTraining.groupByHunryeon01();

		// FooterRow 합계 행 설정
		cadetInqueryEnlistTraining.updateTotalFooter01();

		// 두번째 Row 선택
		cadetInqueryEnlistTraining.grid01.setActiveCell(1, 0);
	},

	selectList02 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/cadet/education/training/inqueryEnlistTraining/selectTrainingList.do",
				data : item,
				success : cadetInqueryEnlistTraining.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		cadetInqueryEnlistTraining.initGrid02();

		cadetInqueryEnlistTraining.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < cadetInqueryEnlistTraining.data02.length; i++){
			cadetInqueryEnlistTraining.data02[i].stat = "R";
			cadetInqueryEnlistTraining.data02[i].id   = "id_" + i;
			cadetInqueryEnlistTraining.data02[i].no   = i + 1;
			cadetInqueryEnlistTraining.data02[i].sort = (cadetInqueryEnlistTraining.data02[i].sort) ? cadetInqueryEnlistTraining.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		cadetInqueryEnlistTraining.dataView02.beginUpdate();
		cadetInqueryEnlistTraining.dataView02.setItems(cadetInqueryEnlistTraining.data02);
		cadetInqueryEnlistTraining.dataView02.endUpdate();
		
		cadetInqueryEnlistTraining.grid02.setFocus();
		cadetInqueryEnlistTraining.grid02.invalidate();
	},

	//---------------------------------------------------
	// Excel01 저장
	//---------------------------------------------------
	excel01 : function() {
		if (cadetInqueryEnlistTraining.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("훈련일정별인원집계", cadetInqueryEnlistTraining.grid01.getColumns(), cadetInqueryEnlistTraining.dataView01.getItems(), cadetInqueryEnlistTraining.menuInfo);
		}
	},

	//---------------------------------------------------
	// Excel02 저장
	//---------------------------------------------------
	excel02 : function() {
		if (cadetInqueryEnlistTraining.grid02.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("후보생리스트", cadetInqueryEnlistTraining.grid02.getColumns(), cadetInqueryEnlistTraining.dataView02.getItems(), cadetInqueryEnlistTraining.menuInfo);
		}
	},
};
</script>
