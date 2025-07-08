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

<div class="page-content" id="commissionedResultRntcMng" style="padding: 0.25rem 3px 3px 3px">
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
							<select class="form-select form-select-sm" name="s_pyeonggaGb" id="s_pyeonggaGb" title="평가구분 선택"></select>
							<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택"></select>
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="임평차수 선택"></select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<select class="form-select form-select-sm" name="s_gubun" id="s_gubun" title="입력방법 선택"></select>
						<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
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
				<div class="col-sm-4">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1" id="TITLE"></div>
							<div class="col-sm text-end">(더블클릭하세요)</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedResultRntcMng-myContainer01">
							<div id="commissionedResultRntcMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">권역별 평가대상</div>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="commissionedResultRntcMng-myContainer02">
							<div id="commissionedResultRntcMng-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">임관종합평가 결과리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_jechulGb" id="s_jechulGb" title="판정구분 선택"></select>
							</div>
							<div class="col-sm-auto">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnInsert03"><i class="bx bx-search"></i>일괄적용</button>
							</div>	
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="commissionedResultRntcMng-myContainer03">
							<div id="commissionedResultRntcMng-myGrid03" class="slick-container alpine-theme"></div>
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
	commissionedResultRntcMng.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#commissionedResultRntcMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedResultRntcMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedResultRntcMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedResultRntcMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 평가구분
    $('#commissionedResultRntcMng').find('#s_pyeonggaGb').setCommonCodeList({
        daeCd       : 'GC100'
       ,sayongYn    : 'Y'
       ,optionLabel : "평가 선택"
	});
 	// 평가구분
    $('#commissionedResultRntcMng').find('#s_gwonyeokGb').setCommonCodeList({
        daeCd       : 'RA010'
       ,optionLabel : "권역 선택"
   	   ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedResultRntcMng').find('#s_hakgundanCd').setCommonCodeList({
		        url  	     : contextRoot + "/commissioned/commissioned/comprehensive/resultRntcMng/selectHakgundanList.do"
		        ,valueField  : 'hakgundanCd'
		        ,labelField  : 'hakgundanNm'
		        ,s_gwonyeokGb: $('#commissionedResultRntcMng').find("#s_gwonyeokGb").val()
		        ,optionLabel : "학군단 선택"
			});
  		}
	});
	
 	// 임관대상
	const options01 = [
	  { code: '1', name: '권역별' },
	  { code: '2', name: '학군단별' }
	];
	
	const $select01 = $('#commissionedResultRntcMng').find('#s_gubun');
	$select01.empty();
	
	options01.forEach(opt => {
	  $select01.append(new Option(opt.name, opt.code));
	});
	
	
 	// 판정구분
    $('#commissionedResultRntcMng').find('#s_jechulGb').setCommonCodeList({
        daeCd       : 'GC110'
       ,sayongYn    : 'Y'
       ,optionLabel : "판정 선택"
	});
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	//commissionedResultRntcMng.panjeongGbList = ${panjeongGbList};
	commissionedResultRntcMng.hakgundanList = ${hakgundanList};
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedResultRntcMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	$('#commissionedResultRntcMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedResultRntcMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedResultRntcMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedResultRntcMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedResultRntcMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedResultRntcMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedResultRntcMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedResultRntcMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedResultRntcMng').find("#s_gwonyeokGb").on("change", function(e) {
		// 훈련명 select 설정
		$('#commissionedResultRntcMng').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/commissioned/commissioned/comprehensive/resultRntcMng/selectHakgundanList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#commissionedResultRntcMng').find("#s_gwonyeokGb").val()
	        ,optionLabel : "학군단 선택"
		});
	});
	
	
	$('#commissionedResultRntcMng').find('#s_gubun').on("change", function() {
		const selectedOption = $(this).find("option:selected").text(); // name(label)
		const titleText = selectedOption + ' 평가대상';
		$('#commissionedResultRntcMng').find('#TITLE').text(titleText);
		// 컬럼명 다시 설정 및 그리드 재초기화
		commissionedResultRntcMng.initGrid01();
	});

	// 조회
	$('#commissionedResultRntcMng').find("#btnSelect01").on("click", function() {
		commissionedResultRntcMng.selectList01();
	});

	// 양식다운로드
	$('#commissionedResultRntcMng').find("#btnInsert03").on("click", function() {
		commissionedResultRntcMng.rowApply02();
	});
});

var commissionedResultRntcMng = {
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
			editable: false,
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
		
		// 체크박스 행 선택기 할당 변수
		checkboxSelector01 : null,
		
		panjeongGbList : [],
		
		hakgundanList : [],
		
		initGridAll : function() {
			commissionedResultRntcMng.initGrid01();
			//commissionedResultRntcMng.initGrid02();
			//commissionedResultRntcMng.initGrid03();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function(rawData) {
			rawData = rawData || [];
			let pgHangmokNm = '';
			if (commissionedResultRntcMng.dataView01) commissionedResultRntcMng.dataView01.destroy();
			if (commissionedResultRntcMng.grid01) commissionedResultRntcMng.grid01.destroy();
			if (rawData.length < 0) {
				console.log("1111111111111111111111111111");
				pgHangmokNm = rawData.pgHangmokNm;
			} 
			console.log("pgHangmokNm",pgHangmokNm);
			// s_selGb 값에 따라 컬럼명 설정
			let selGbVal = $('#commissionedResultRntcMng').find('#s_gubun').val();
			let columnName = (selGbVal === '1') ? '권역' : (selGbVal === '2') ? '학군단' : '';
			
			commissionedResultRntcMng.columns01 = [
				{id: "hakgundanNm"		,name: columnName	,field: "hakgundanNm"	,maxWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "daesangInwon"		,name: pgHangmokNm	,field: "daesangInwon"	,minWidth:  120	,cssClass: ""			,resizable: true	,sortable: false}
			];

			// instantiate SlickGrid and SlickDataView
			commissionedResultRntcMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedResultRntcMng.grid01 = new Slick.Grid("#commissionedResultRntcMng-myGrid01", commissionedResultRntcMng.dataView01, commissionedResultRntcMng.columns01, commissionedResultRntcMng.options01);
			commissionedResultRntcMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

			commissionedResultRntcMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#commissionedResultRntcMng-myContainer01', // DOM element selector, can be an ID or a class name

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
			
			commissionedResultRntcMng.grid01.registerPlugin(commissionedResultRntcMng.resizer01);
		  	
			// 총 건수 초기화
		    $('#commissionedResultRntcMng').find('#rowCnt01').text("총 0 건");	 
			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedResultRntcMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedResultRntcMng.grid01.updateRowCount();
				commissionedResultRntcMng.grid01.render();
				// 총 건수 표시
				$('#commissionedResultRntcMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});
			
			commissionedResultRntcMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedResultRntcMng.grid01.invalidateRows(args.rows);
				commissionedResultRntcMng.grid01.render();
			});
			
			commissionedResultRntcMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedResultRntcMng.dataView01.sort(comparer, args.sortAsc);
			});
			

			commissionedResultRntcMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedResultRntcMng.dataView01.items[args.row].stat = "U";
			});
			
			
			
			commissionedResultRntcMng.grid01.onClick.subscribe(function (e, args) {
			});
			
			commissionedResultRntcMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedResultRntcMng.dataView01.getItem(args.rows[0]);
				setTimeout(function() {
					commissionedResultRntcMng.selectList02(item);
				}, 100);
			});
		},
		
		initGrid02 : function(rawData) {
			rawData = rawData || [];
			if (commissionedResultRntcMng.dataView02) commissionedResultRntcMng.dataView02.destroy();
			if (commissionedResultRntcMng.grid02) commissionedResultRntcMng.grid02.destroy();
			
			commissionedResultRntcMng.columns02 = [
				{id: "hakgundanNm"		,name: '학군단'	,field: "hakgundanNm"		,maxWidth:  80	,cssClass: ""				,resizable: true	,sortable: false},
				...commissionedResultRntcMng.crossTabColumns01(rawData)
			];

			// instantiate SlickGrid and SlickDataView
			commissionedResultRntcMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedResultRntcMng.grid02 = new Slick.Grid("#commissionedResultRntcMng-myGrid02", commissionedResultRntcMng.dataView02, commissionedResultRntcMng.columns02, commissionedResultRntcMng.options02);
			commissionedResultRntcMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

			commissionedResultRntcMng.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#commissionedResultRntcMng-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			commissionedResultRntcMng.grid02.registerPlugin(commissionedResultRntcMng.resizer02);
			
			   

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedResultRntcMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedResultRntcMng.grid02.updateRowCount();
				commissionedResultRntcMng.grid02.render();
				
			});
			
			commissionedResultRntcMng.dataView02.onRowsChanged.subscribe(function (e, args) {
				commissionedResultRntcMng.grid02.invalidateRows(args.rows);
				commissionedResultRntcMng.grid02.render();
			});
			
			commissionedResultRntcMng.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedResultRntcMng.dataView02.sort(comparer, args.sortAsc);
			});

			commissionedResultRntcMng.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedResultRntcMng.dataView02.items[args.row].stat = "U";
			});
			
			commissionedResultRntcMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedResultRntcMng.dataView02.getItem(args.rows[0]);
			});
		},
		
		//---------------------------------------------------
		// grid03, dataView03 초기화 
		//---------------------------------------------------
		initGrid03 : function(rawData) {
			rawData = rawData || [];
			if (commissionedResultRntcMng.dataView03) commissionedResultRntcMng.dataView03.destroy();
			if (commissionedResultRntcMng.grid03) commissionedResultRntcMng.grid03.destroy();
	
			// checkboxSelector 생성
			commissionedResultRntcMng.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });
			
			commissionedResultRntcMng.columns03 = [
				commissionedResultRntcMng.checkboxSelector01.getColumnDefinition(),
			  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "sagwanNo"		,name: "후보생번호"	,field: "sagwanNo"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hakgundanCd"	,name: "학군단"	,field: "hakgundanCd"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultRntcMng.hakgundanList},
			  	{id: "kname"		,name: "성명"		,field: "kname"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sexNm"		,name: "성별"		,field: "sexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "age"			,name: "나이"		,field: "age"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "gisu"			,name: "기수"		,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	...commissionedResultRntcMng.crossTabColumns02(rawData)
			];

			// instantiate SlickGrid and SlickDataView
			commissionedResultRntcMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedResultRntcMng.grid03 = new Slick.Grid("#commissionedResultRntcMng-myGrid03", commissionedResultRntcMng.dataView03, commissionedResultRntcMng.columns03, commissionedResultRntcMng.options03);
			commissionedResultRntcMng.grid03.setSelectionModel(new Slick.RowSelectionModel());
			commissionedResultRntcMng.grid03.registerPlugin(commissionedResultRntcMng.checkboxSelector01);
			
			commissionedResultRntcMng.resizer03 = new Slick.Plugins.Resizer({
			 	container: '#commissionedResultRntcMng-myContainer03', // DOM element selector, can be an ID or a class name
			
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
			commissionedResultRntcMng.grid03.registerPlugin(commissionedResultRntcMng.resizer03);
			
			// 총 건수 초기화
		    $('#commissionedResultRntcMng').find('#rowCnt03').text("총 0 건");
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    //if (commissionedResultRntcMng.createHeaderRow01) commissionedResultRntcMng.createHeaderRow01();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedResultRntcMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedResultRntcMng.grid03.updateRowCount();
				commissionedResultRntcMng.grid03.render();
				
				// 총 건수 표시
				$('#commissionedResultRntcMng').find('#rowCnt03').text("총 " + args.itemCount + " 건");
			});
			
			commissionedResultRntcMng.dataView03.onRowsChanged.subscribe(function (e, args) {
				commissionedResultRntcMng.grid03.invalidateRows(args.rows);
				commissionedResultRntcMng.grid03.render();
			});
			
			commissionedResultRntcMng.grid03.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedResultRntcMng.dataView03.sort(comparer, args.sortAsc);
			});

			commissionedResultRntcMng.grid03.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedResultRntcMng.dataView03.items[args.row].stat = "U";
			});
			
			commissionedResultRntcMng.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedResultRntcMng.dataView03.getItem(args.rows[0]);
			});
			
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/resultRntcMng/selectSubjectList.do",
					data : {
						s_year			: $('#commissionedResultRntcMng').find("#s_year").val(),
						s_gwajeongGb	: $('#commissionedResultRntcMng').find("#s_gwajeongGb").val(),
						s_chasu			: $('#commissionedResultRntcMng').find("#s_hunryeonChasu").val(),
						s_gwonyeokGb	: $('#commissionedResultRntcMng').find("#s_gwonyeokGb").val(),
						s_hakgundanCd	: $('#commissionedResultRntcMng').find("#s_hakgundanCd").val(),
						s_gubun			: $('#commissionedResultRntcMng').find("#s_gubun").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : commissionedResultRntcMng.selectListCallback01
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedResultRntcMng.initGrid01(resultList);
			
			commissionedResultRntcMng.data01 = resultList;
			console.log("commissionedResultRntcMng.data01 : ",commissionedResultRntcMng.data01);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedResultRntcMng.data01.length; i++){
				commissionedResultRntcMng.data01[i].stat 	= "R";
				commissionedResultRntcMng.data01[i].id 	= "id_" + i;
				commissionedResultRntcMng.data01[i].no 	= i + 1;
				commissionedResultRntcMng.data01[i].sort 	= (commissionedResultRntcMng.data01[i].sort) ? commissionedResultRntcMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedResultRntcMng.dataView01.beginUpdate();
			commissionedResultRntcMng.dataView01.setItems(commissionedResultRntcMng.data01);
			commissionedResultRntcMng.dataView01.endUpdate();
			
			commissionedResultRntcMng.grid01.setFocus();
			commissionedResultRntcMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedResultRntcMng.grid01.setActiveCell(0, 0);
		},
}
</script>