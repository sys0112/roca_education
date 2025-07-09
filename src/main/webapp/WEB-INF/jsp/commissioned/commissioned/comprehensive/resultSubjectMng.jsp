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

<div class="page-content" id="commissionedResultSubjectMng" style="padding: 0.25rem 3px 3px 3px">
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
							<select class="form-select form-select-sm" name="s_selGb" id="s_selGb" title="조회구분 선택"></select>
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
						<select class="form-select form-select-sm" name="s_pgHangmokCd" id="s_pgHangmokCd" title="평가과목 선택"></select>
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
							<div class="ms-1">평가과목</div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedResultSubjectMng-myContainer01">
							<div id="commissionedResultSubjectMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1" id="TITLE"></div>
							<div class="col-sm text-end">(더블클릭하세요)</div>
							<div class="ms-1"><span id="GWAMOK_NM">${GWAMOK_NM}</span></div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnJechul02"><i class="bx bx-plus"></i>확정</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCancel02"><i class="bx bx-minus"></i>확정취소</button>
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="commissionedResultSubjectMng-myContainer02">
							<div id="commissionedResultSubjectMng-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">임관종합평가 결과리스트</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDownloadForm"><i class="bx bx-plus"></i>양식다운로드</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnUploadExcel"><i class="bx bx-minus"></i>엑셀업로드</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave03"><i class="bx bx-save"></i>저장</button>		
						</div>
						<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm text-center" name="s_value" id="s_value" placeholder="합격기준 입력" title="합격기준 입력"
	       						step="1" min="1" pattern="\d+" oninput="this.value = this.value.replace(/[^0-9]/g, '')" />
							</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_jechulGb" id="s_jechulGb" title="판정구분 선택"></select>
							</div>
							<div class="col-sm-auto">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnInsert03"><i class="bx bx-search"></i>일괄적용</button>
							</div>	
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm" name="s_name" id="s_name" placeholder="성명" title="성명">
							</div>
							<div class="col-sm-auto">
								<c:forEach var="item" items="${s_hwakjeongYnList}">
									<input type="radio" class="form-check-input" name="s_hwakjeongYn" id="s_hwakjeongYn${item.code}" value="${item.code}" />
									<label class="form-check-label" for="s_hwakjeongYn${item.code}">${item.name}&nbsp;&nbsp;</label>
								</c:forEach>
							</div>
							<div class="col-sm-auto">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect03"><i class="bx bx-search"></i>조회</button>
							</div>	
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="commissionedResultSubjectMng-myContainer03">
							<div id="commissionedResultSubjectMng-myGrid03" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	
	<!-- 양식다운로드용 그리드 -->
	<div id="commissionedResultSubjectMng-downloadFormGrid" class="d-none"></div>
	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".xls,.xlsx," onchange="commissionedResultSubjectMng.uploadExcel();" />				
</div>

<script>

$(document).ready(function() {
	//---------------------------------------------------
	// 메뉴정보 설정
	//---------------------------------------------------
	commissionedResultSubjectMng.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#commissionedResultSubjectMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedResultSubjectMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedResultSubjectMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedResultSubjectMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 평가구분
    $('#commissionedResultSubjectMng').find('#s_pyeonggaGb').setCommonCodeList({
        daeCd       : 'GC100'
       ,sayongYn    : 'Y'
       ,optionLabel : "평가 선택"
	});
	
 	// 임관대상
	const options01 = [
	  { code: '1', name: '대대별' },
	  { code: '2', name: '학군단별' }
	];
	
	const $select01 = $('#commissionedResultSubjectMng').find('#s_selGb');
	$select01.empty();
	
	options01.forEach(opt => {
	  $select01.append(new Option(opt.name, opt.code));
	});
	
	// 학군단 셀렉트 박스 설정
    $('#commissionedResultSubjectMng').find('#s_pgHangmokCd').setCommonCodeList({
        url  : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/selectHangmokCdList.do"
       ,valueField : 'pgHangmokCd'
       ,labelField : 'pgHangmokNm'
   	   ,s_year      : $('#commissionedResultSubjectMng').find("#s_year").val()
       ,s_gwajeongGb: $('#commissionedResultSubjectMng').find("#s_gwajeongGb").val()
       ,s_chasu: $('#commissionedResultSubjectMng').find("#s_hunryeonChasu").val()
   	   ,optionLabel : "전체"
   });
	
 	// 판정구분
    $('#commissionedResultSubjectMng').find('#s_jechulGb').setCommonCodeList({
        daeCd       : 'GC110'
       ,sayongYn    : 'Y'
       ,optionLabel : "판정 선택"
	});
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedResultSubjectMng.panjeongGbList = ${panjeongGbList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedResultSubjectMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	$('#commissionedResultSubjectMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedResultSubjectMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedResultSubjectMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedResultSubjectMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedResultSubjectMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedResultSubjectMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedResultSubjectMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedResultSubjectMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	
	// 검색조건: 기수 변경
	$('#commissionedResultSubjectMng').find("#s_hunryeonChasu").on("change", function(e) {
		// 훈련명 select 설정
		$('#commissionedResultSubjectMng').find('#s_pgHangmokCd').setCommonCodeList({
	        url  : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/selectHangmokCdList.do"
	       ,valueField : 'pgHangmokCd'
	       ,labelField : 'pgHangmokNm'
	   	   ,s_year      : $('#commissionedResultSubjectMng').find("#s_year").val()
	       ,s_gwajeongGb: $('#commissionedResultSubjectMng').find("#s_gwajeongGb").val()
	       ,s_chasu: $('#commissionedResultSubjectMng').find("#s_hunryeonChasu").val()
	   	   ,optionLabel : "전체"
	   });
	});
	
	$('#commissionedResultSubjectMng').find('#s_selGb').on("change", function() {
		const selectedOption = $(this).find("option:selected").text(); // name(label)
		const titleText = selectedOption + ' 평가대상';
		$('#commissionedResultSubjectMng').find('#TITLE').text(titleText);
		// 컬럼명 다시 설정 및 그리드 재초기화
		commissionedResultSubjectMng.initGrid02();
	});

	// 조회
	$('#commissionedResultSubjectMng').find("#btnSelect01").on("click", function() {
		commissionedResultSubjectMng.selectList01();
	});
	// 조회
	$('#commissionedResultSubjectMng').find("#btnSelect03").on("click", function() {
		commissionedResultSubjectMng.selectList03();
	});
	// 조회
	$('#commissionedResultSubjectMng').find("#btnJechul02").on("click", function() {
		commissionedResultSubjectMng.jechul02();
	});
	// 조회
	$('#commissionedResultSubjectMng').find("#btnCancel02").on("click", function() {
		commissionedResultSubjectMng.cancel02();
	});
	// 양식다운로드
	$('#commissionedResultSubjectMng').find("#btnDownloadForm").on("click", function() {
		commissionedResultSubjectMng.downloadForm();
	});
	// 엑셀 업로드 
	$('#commissionedResultSubjectMng').find("#btnUploadExcel").on("click", function() {
		commissionedResultSubjectMng.uploadFile();
	});
	// 양식다운로드
	$('#commissionedResultSubjectMng').find("#btnInsert03").on("click", function() {
		commissionedResultSubjectMng.rowApply02();
	});
});

var commissionedResultSubjectMng = {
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
		
		initGridAll : function() {
			commissionedResultSubjectMng.initGrid01();
			commissionedResultSubjectMng.initGrid02();
			commissionedResultSubjectMng.initGrid03();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (commissionedResultSubjectMng.dataView01) commissionedResultSubjectMng.dataView01.destroy();
			if (commissionedResultSubjectMng.grid01) commissionedResultSubjectMng.grid01.destroy();
			
			commissionedResultSubjectMng.columns01 = [
				{id: "no"				,name: "No."		,field: "no"			,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "pgHangmokNm"		,name: "과목명"		,field: "pgHangmokNm"	,minWidth:  120	,cssClass: ""				,resizable: true	,sortable: false},
			  	{id: "daesangInwon"		,name: "최초인원"		,field: "daesangInwon"	,minWidth: 80	,cssClass: "text-center"	,resizable: true	,sortable: false},
			];

			// instantiate SlickGrid and SlickDataView
			commissionedResultSubjectMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedResultSubjectMng.grid01 = new Slick.Grid("#commissionedResultSubjectMng-myGrid01", commissionedResultSubjectMng.dataView01, commissionedResultSubjectMng.columns01, commissionedResultSubjectMng.options01);
			commissionedResultSubjectMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

			commissionedResultSubjectMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#commissionedResultSubjectMng-myContainer01', // DOM element selector, can be an ID or a class name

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
			
			commissionedResultSubjectMng.grid01.registerPlugin(commissionedResultSubjectMng.resizer01);
		  	
		    
			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedResultSubjectMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedResultSubjectMng.grid01.updateRowCount();
				commissionedResultSubjectMng.grid01.render();
				
			});
			
			commissionedResultSubjectMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedResultSubjectMng.grid01.invalidateRows(args.rows);
				commissionedResultSubjectMng.grid01.render();
			});
			
			commissionedResultSubjectMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedResultSubjectMng.dataView01.sort(comparer, args.sortAsc);
			});
			

			commissionedResultSubjectMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedResultSubjectMng.dataView01.items[args.row].stat = "U";
			});
			
			
			
			commissionedResultSubjectMng.grid01.onClick.subscribe(function (e, args) {
			});
			
			commissionedResultSubjectMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedResultSubjectMng.dataView01.getItem(args.rows[0]);
				setTimeout(function() {
					commissionedResultSubjectMng.selectList02(item);
				}, 100);
			});
		},
		
		initGrid02 : function() {
			if (commissionedResultSubjectMng.dataView02) commissionedResultSubjectMng.dataView02.destroy();
			if (commissionedResultSubjectMng.grid02) commissionedResultSubjectMng.grid02.destroy();
	
			// s_selGb 값에 따라 컬럼명 설정
			let selGbVal = $('#commissionedResultSubjectMng').find('#s_selGb').val();
			let columnName = (selGbVal === '1') ? '대대' : (selGbVal === '2') ? '학군단' : '';
			
			commissionedResultSubjectMng.columns02 = [
				{id: "daedaeNm"		,name: columnName	,field: "daedaeNm"		,maxWidth:  80	,cssClass: ""				,resizable: true	,sortable: false},
				{id: "daesangInwon"	,name: "평가대상인원"	,field: "daesangInwon"	,minWidth: 60	,cssClass: "text-center"	,resizable: true	,sortable: false},
			  	{id: "hapInwon"		,name: "합격"			,field: "hapInwon"		,minWidth:  60	,cssClass: "text-center"	,resizable: true	,sortable: false},
			  	{id: "bulInwon"		,name: "불합격"		,field: "bulInwon"		,minWidth: 100	,cssClass: ""				,resizable: true	,sortable: false},
			  	{id: "miInwon"		,name: "미평가"		,field: "miInwon"		,minWidth:  60	,cssClass: "text-center"	,resizable: true	,sortable: false},
			  	{id: "nonInwon"		,name: "미입력"		,field: "nonInwon"		,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "pgBiyul"		,name: "평가율(%)"	,field: "pgBiyul"		,minWidth:  60	,cssClass: "text-center"	,resizable: true	,sortable: false},
			  	{id: "psBiyul"		,name: "합격율(%)"	,field: "psBiyul"		,minWidth:  60	,cssClass: ""			,resizable: true	,sortable: false},
			];

			// instantiate SlickGrid and SlickDataView
			commissionedResultSubjectMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedResultSubjectMng.grid02 = new Slick.Grid("#commissionedResultSubjectMng-myGrid02", commissionedResultSubjectMng.dataView02, commissionedResultSubjectMng.columns02, commissionedResultSubjectMng.options02);
			commissionedResultSubjectMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

			commissionedResultSubjectMng.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#commissionedResultSubjectMng-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			commissionedResultSubjectMng.grid02.registerPlugin(commissionedResultSubjectMng.resizer02);
			
			// 총 건수 초기화
		    $('#commissionedResultSubjectMng').find('#rowCnt02').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedResultSubjectMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedResultSubjectMng.grid02.updateRowCount();
				commissionedResultSubjectMng.grid02.render();
				
				// 총 건수 표시
				$('#commissionedResultSubjectMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			commissionedResultSubjectMng.dataView02.onRowsChanged.subscribe(function (e, args) {
				commissionedResultSubjectMng.grid02.invalidateRows(args.rows);
				commissionedResultSubjectMng.grid02.render();
			});
			
			commissionedResultSubjectMng.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedResultSubjectMng.dataView02.sort(comparer, args.sortAsc);
			});

			commissionedResultSubjectMng.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedResultSubjectMng.dataView02.items[args.row].stat = "U";
			});
			
			commissionedResultSubjectMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedResultSubjectMng.dataView02.getItem(args.rows[0]);
			});
		},
		
		//---------------------------------------------------
		// grid03, dataView03 초기화 
		//---------------------------------------------------
		initGrid03 : function() {
			if (commissionedResultSubjectMng.dataView03) commissionedResultSubjectMng.dataView03.destroy();
			if (commissionedResultSubjectMng.grid03) commissionedResultSubjectMng.grid03.destroy();
	
			// checkboxSelector 생성
			commissionedResultSubjectMng.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });
			
			commissionedResultSubjectMng.columns03 = [
			  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gyobeon"		,name: "교번"	,field: "gyobeon"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hakgundanNm"	,name: "학군단"	,field: "hakgundanNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sagwanNo"		,name: "후보생번호"	,field: "sagwanNo"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "kname"		,name: "성명"		,field: "kname"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sexNm"		,name: "성별"		,field: "sexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "age"			,name: "나이"		,field: "age"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "gisu"			,name: "기수"		,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	commissionedResultSubjectMng.checkboxSelector01.getColumnDefinition(),
			  	{id: "jeomsu"		,name: "점수"		,field: "jeomsu"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "panjeongGb"	,name: "판정"		,field: "panjeongGb"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultSubjectMng.panjeongGbList},
			  	{id: "bigo"			,name: "비고"		,field: "bigo"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
			];

			// instantiate SlickGrid and SlickDataView
			commissionedResultSubjectMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedResultSubjectMng.grid03 = new Slick.Grid("#commissionedResultSubjectMng-myGrid03", commissionedResultSubjectMng.dataView03, commissionedResultSubjectMng.columns03, commissionedResultSubjectMng.options03);
			commissionedResultSubjectMng.grid03.setSelectionModel(new Slick.RowSelectionModel());
			commissionedResultSubjectMng.grid03.registerPlugin(commissionedResultSubjectMng.checkboxSelector01);
			
			commissionedResultSubjectMng.resizer03 = new Slick.Plugins.Resizer({
			 	container: '#commissionedResultSubjectMng-myContainer03', // DOM element selector, can be an ID or a class name
			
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
			commissionedResultSubjectMng.grid03.registerPlugin(commissionedResultSubjectMng.resizer03);
			
			// 총 건수 초기화
		    $('#commissionedResultSubjectMng').find('#rowCnt03').text("총 0 건");
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    //if (commissionedResultSubjectMng.createHeaderRow01) commissionedResultSubjectMng.createHeaderRow01();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedResultSubjectMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedResultSubjectMng.grid03.updateRowCount();
				commissionedResultSubjectMng.grid03.render();
				
				// 총 건수 표시
				$('#commissionedResultSubjectMng').find('#rowCnt03').text("총 " + args.itemCount + " 건");
			});
			
			commissionedResultSubjectMng.dataView03.onRowsChanged.subscribe(function (e, args) {
				commissionedResultSubjectMng.grid03.invalidateRows(args.rows);
				commissionedResultSubjectMng.grid03.render();
			});
			
			commissionedResultSubjectMng.grid03.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedResultSubjectMng.dataView03.sort(comparer, args.sortAsc);
			});

			commissionedResultSubjectMng.grid03.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedResultSubjectMng.dataView03.items[args.row].stat = "U";
			});
			
			commissionedResultSubjectMng.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedResultSubjectMng.dataView03.getItem(args.rows[0]);
			});
			
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			console.log("s_pyeonggaGb",$('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val());
			console.log("s_pgHangmokCd",$('#commissionedResultSubjectMng').find("#s_pgHangmokCd").val());
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/selectSubjectList.do",
					data : {
						s_year			: $('#commissionedResultSubjectMng').find("#s_year").val(),
						s_gwajeongGb	: $('#commissionedResultSubjectMng').find("#s_gwajeongGb").val(),
						s_chasu			: $('#commissionedResultSubjectMng').find("#s_hunryeonChasu").val(),
						s_pyeonggaGb	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val(),
						s_pgHangmokCd	: $('#commissionedResultSubjectMng').find("#s_pgHangmokCd").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : commissionedResultSubjectMng.selectListCallback01
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedResultSubjectMng.initGrid01();
			
			commissionedResultSubjectMng.data01 = resultList;
			console.log("commissionedResultSubjectMng.data01 : ",commissionedResultSubjectMng.data01);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedResultSubjectMng.data01.length; i++){
				commissionedResultSubjectMng.data01[i].stat 	= "R";
				commissionedResultSubjectMng.data01[i].id 	= "id_" + i;
				commissionedResultSubjectMng.data01[i].no 	= i + 1;
				commissionedResultSubjectMng.data01[i].sort 	= (commissionedResultSubjectMng.data01[i].sort) ? commissionedResultSubjectMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedResultSubjectMng.dataView01.beginUpdate();
			commissionedResultSubjectMng.dataView01.setItems(commissionedResultSubjectMng.data01);
			commissionedResultSubjectMng.dataView01.endUpdate();
			
			commissionedResultSubjectMng.grid01.setFocus();
			commissionedResultSubjectMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedResultSubjectMng.grid01.setActiveCell(0, 0);
		},
		
		selectList02 : function(item) {
			$('#commissionedResultSubjectMng').find('#GWAMOK_NM').text(item.pgHangmokNm);
			var param = {
					...item,
					s_pyeonggaGb	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val(),
					s_selGb 		: $('#commissionedResultSubjectMng').find('#s_selGb').val()
				};
			
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/selectPyeonggaList.do",
					data : param,
					success : commissionedResultSubjectMng.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedResultSubjectMng.initGrid02();
			
			commissionedResultSubjectMng.data02 = resultList;
			console.log("data02 : ",commissionedResultSubjectMng.data02);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedResultSubjectMng.data02.length; i++){
				commissionedResultSubjectMng.data02[i].stat 	= "R";
				commissionedResultSubjectMng.data02[i].id 		= "id_" + i;
				commissionedResultSubjectMng.data02[i].no 		= i + 1;
				commissionedResultSubjectMng.data02[i].sort 	= (commissionedResultSubjectMng.data02[i].sort) ? commissionedResultSubjectMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedResultSubjectMng.dataView02.beginUpdate();
			commissionedResultSubjectMng.dataView02.setItems(commissionedResultSubjectMng.data02);
			commissionedResultSubjectMng.dataView02.endUpdate();
			
			commissionedResultSubjectMng.grid02.setFocus();
			commissionedResultSubjectMng.grid02.invalidate();
			
			// 첫번째 Row 선택
			commissionedResultSubjectMng.grid02.setActiveCell(0, 0);
		},
		
		selectList03 : function() {
			// 변경사항 반영
			commissionedResultSubjectMng.grid01.getEditController().commitCurrentEdit();
			commissionedResultSubjectMng.grid02.getEditController().commitCurrentEdit();
			if (commissionedResultSubjectMng.grid01.data.items.length == 0 || commissionedResultSubjectMng.grid02.data.items.length == 0) {
				warningModal.show("확인", "데이터가 없습니다.");
				return;
			}
			var activeRow01 = commissionedResultSubjectMng.grid01.activeRow;
			var activeRow02 = commissionedResultSubjectMng.grid02.activeRow;
			
			var item01 = commissionedResultSubjectMng.grid01.data.items[activeRow01];
			var item02 = commissionedResultSubjectMng.grid02.data.items[activeRow02];

			var param = {
					...item01,
					psDaedae	: item02.psDaedae,
					s_pyeonggaGb	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val(),
					s_selGb 		: $('#commissionedResultSubjectMng').find('#s_selGb').val()
				};
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/selectPyeonggaResultList.do",
					data : param,
					success : commissionedResultSubjectMng.selectListCallback03
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback03 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedResultSubjectMng.initGrid03();
			
			commissionedResultSubjectMng.data03 = resultList;
			
			// stat, id, No. 설정
			for (var i = 0; i < commissionedResultSubjectMng.data03.length; i++){
				commissionedResultSubjectMng.data03[i].stat	= "R";
				commissionedResultSubjectMng.data03[i].id 	= "id_" + i;
				commissionedResultSubjectMng.data03[i].no 	= i + 1;
				commissionedResultSubjectMng.data03[i].sort 	= (commissionedResultSubjectMng.data03[i].sort) ? commissionedResultSubjectMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedResultSubjectMng.dataView03.beginUpdate();
			commissionedResultSubjectMng.dataView03.setItems(commissionedResultSubjectMng.data03);
			commissionedResultSubjectMng.dataView03.endUpdate();
			
			commissionedResultSubjectMng.grid03.setFocus();
			commissionedResultSubjectMng.grid03.invalidate();
			
			// 첫번째 Row 선택
			commissionedResultSubjectMng.grid03.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// 확정
		//--------------------------------------------------- 
		jechul02 : async function() {
			// 변경사항 반영
			commissionedResultSubjectMng.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = commissionedResultSubjectMng.grid01.activeRow;
			var item = commissionedResultSubjectMng.grid01.data.items[activeRow01];
		    try {
		        var result = await $.ajax({
		            url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/checkHwakjeongCount.do",
		            data : {
		            	...item,
		            	s_pyeonggaGbNm 	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb option:checked").text(),
		                s_year       	: $('#commissionedResultSubjectMng').find("#s_year").val(),
		                s_gwajeongGb 	: $('#commissionedResultSubjectMng').find("#s_gwajeongGb").val(),
		                s_chasu		 	: $('#commissionedResultSubjectMng').find("#s_hunryeonChasu").val(),
		                s_pyeonggaGb	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val()
		            },
		            type : "post",
		            dataType : "json"
		        });

		        await commissionedResultSubjectMng.jechulCallback01(result);
		    } catch (error) {
		        console.error("확정에 실패:", error);
		        dangerModal.show("오류", "확정 중 오류가 발생했습니다.");
		    }
		},
		jechulCallback01 : function(responseData) {
			var activeRow01 = commissionedResultSubjectMng.grid01.activeRow;
			var item = commissionedResultSubjectMng.grid01.data.items[activeRow01];

		    if (responseData.resultCode == "1") {
		        confirmModal.show("확인", responseData.resultMsg);
		        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
		            e.currentTarget.blur();

		            (async function() {
		                try {
		                    var result = await $.ajax({
		                        url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/updateHwakjeong.do",
		                        data : {
		                        	...item,
		                        	s_pyeonggaGb	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val()
		                        },
		                        type : "post",
		                        dataType : "json"
		                    });
		                    await commissionedResultSubjectMng.jechulCallback02(result);
		                } catch (error) {
		                	console.error("확정에 실패:", error);
		    		        dangerModal.show("오류", "확정 중 오류가 발생했습니다.");
		                }
		            })(); // 즉시실행 async 함수로 감싸줌
		        });
		    } else {
		        dangerModal.show("확인", responseData.resultMsg);
		    }
		},

		jechulCallback02 : async function(responseData) {
			
		    try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            setTimeout(function() {
		            	commissionedResultSubjectMng.selectList01();
		            }, 100);
		         	// 변경사항 반영
					commissionedResultSubjectMng.grid01.getEditController().commitCurrentEdit();
		            var activeRow01 = commissionedResultSubjectMng.grid01.activeRow;
					var item = commissionedResultSubjectMng.grid01.data.items[activeRow01];
					setTimeout(function() {
		            	commissionedResultSubjectMng.selectList02(item);
		            }, 100);
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("확정에 실패:", error);
		        dangerModal.show("오류", "확정 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// 확정 취소
		//--------------------------------------------------- 
		cancel02 : async function() {
			// 변경사항 반영
			commissionedResultSubjectMng.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = commissionedResultSubjectMng.grid01.activeRow;
			var item = commissionedResultSubjectMng.grid01.data.items[activeRow01];
		    try {
		        var result = await $.ajax({
		            url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/checkCancelCount.do",
		            data : {
		            	...item,
		            	s_pyeonggaGbNm 	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb option:checked").text(),
		                s_year       	: $('#commissionedResultSubjectMng').find("#s_year").val(),
		                s_gwajeongGb 	: $('#commissionedResultSubjectMng').find("#s_gwajeongGb").val(),
		                s_chasu		 	: $('#commissionedResultSubjectMng').find("#s_hunryeonChasu").val(),
		                s_pyeonggaGb	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val()
		            },
		            type : "post",
		            dataType : "json"
		        });

		        await commissionedResultSubjectMng.cancelCallback01(result);
		    } catch (error) {
		        console.error("확정에 실패:", error);
		        dangerModal.show("오류", "확정 중 오류가 발생했습니다.");
		    }
		},
		cancelCallback01 : function(responseData) {
			var activeRow01 = commissionedResultSubjectMng.grid01.activeRow;
			var item = commissionedResultSubjectMng.grid01.data.items[activeRow01];

		    if (responseData.resultCode == "1") {
		        confirmModal.show("확인", responseData.resultMsg);
		        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
		            e.currentTarget.blur();

		            (async function() {
		                try {
		                    var result = await $.ajax({
		                        url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/HwakjeongCalcel.do",
		                        data : {
		                        	...item,
		                        	s_pyeonggaGb	: $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val()
		                        },
		                        type : "post",
		                        dataType : "json"
		                    });
		                    await commissionedResultSubjectMng.cancelCallback02(result);
		                } catch (error) {
		                	console.error("확정 취소에 실패:", error);
		    		        dangerModal.show("오류", "확정 취소 중 오류가 발생했습니다.");
		                }
		            })(); // 즉시실행 async 함수로 감싸줌
		        });
		    } else {
		        dangerModal.show("확인", responseData.resultMsg);
		    }
		},

		cancelCallback02 : async function(responseData) {
			
		    try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            setTimeout(function() {
		            	commissionedResultSubjectMng.selectList01();
		            }, 100);
		         	// 변경사항 반영
					commissionedResultSubjectMng.grid01.getEditController().commitCurrentEdit();
		            var activeRow01 = commissionedResultSubjectMng.grid01.activeRow;
					var item = commissionedResultSubjectMng.grid01.data.items[activeRow01];
					setTimeout(function() {
		            	commissionedResultSubjectMng.selectList02(item);
		            }, 100);
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("확정 취소에 실패:", error);
		        dangerModal.show("오류", "확정 취소 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// 양식다운로드
		//---------------------------------------------------
		downloadForm : function() {
			// 양식다운로드용 그리드 관련 변수
			var downloadFormGrid = null;
			var downloadFormDataView = null;
			var downloadFormOptions = [];
			var downloadFormData = {id: "1"};	// 빈 데이터 한 건 추가
			var downloadFormColumns = [
				{id: "no"			,name: "No."					,field: "no"			},
			  	{id: "gyobeon"		,name: "교번"						,field: "gyobeon"		},
			  	{id: "hakgundanNm"	,name: "학군단"					,field: "hakgundanNm"	},
			  	{id: "sagwanNo"		,name: "후보생번호"					,field: "sagwanNo"		},
			  	{id: "kname"		,name: "성명"						,field: "kname"			},
			  	{id: "sexNm"		,name: "성별"						,field: "sexNm"			},
			  	{id: "age"			,name: "나이"						,field: "age"			},
			  	{id: "gisu"			,name: "기수"						,field: "gisu"			},
			  	{id: "jeomsu"		,name: "점수"						,field: "jeomsu"		},
			  	{id: "panjeongGb"	,name: "판정(합:Y,불:N,미:X)"		,field: "panjeongGb"	},
			  	{id: "bigo"			,name: "비고"						,field: "bigo"			}
			];
			
			// 그리드 설정
			downloadFormDataView = new Slick.Data.DataView({ inlineFilters: true });
			downloadFormDataView.addItem(downloadFormData);
			downloadFormGrid = new Slick.Grid("#commissionedResultSubjectMng-downloadFormGrid", downloadFormDataView, downloadFormColumns, downloadFormOptions);
			
			var responseData = {
				resultCode: "0",
				paramData: {
					fileName: "임관종합평가 결과리스트",
					columns: downloadFormGrid.getColumns(),
					datas: downloadFormDataView.getItems(),
				},
			};
			exportExcelForGridCallback(responseData);
		},
		
		//---------------------------------------------------
		// 파일선택버튼 실행
		//---------------------------------------------------
		uploadFile : function() {
			$("#commissionedResultSubjectMng").find("#uploadFile").trigger("click");
		},
		
		//---------------------------------------------------
		// 엑셀업로드
		//---------------------------------------------------
		uploadExcel : function() {
			var activeRow = commissionedResultSubjectMng.grid01.activeRow;		// 그리드01 현재 Row
			var item = commissionedResultSubjectMng.grid01.data.items[activeRow];
			
			var regexp = new RegExp("(.*?)\.(xls|xlsx$)");
			var maxSize = 1048576*10; // 10MB
			
			var formData = new FormData();
			item.s_pyeonggaGb = $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val();
			var jsonData = item;
			var inputFile = $("#commissionedResultSubjectMng").find("#uploadFile");
			var files = inputFile[0].files;
			
			if (files.length == 0) return;
			
			// 확장자, 사이즈 검사
			if(!regexp.test(files[0].name)){
				warningModal.show("확인", "해당 종류의 파일은 업로드할 수 없습니다.");
				return;
			}
			if(files[0].size > maxSize){
				warningModal.show("확인", "파일 용량이 10MB를 초과하였습니다.");
				return;
			}
			
			formData.append("file", files[0]);
			formData.append("jsonData", new Blob([JSON.stringify(jsonData)], {type: "application/json"}));
			
			$.ajax({
				url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/uploadExcel.do",
				processData : false,
				contentType : false,
				data : formData,
				type : 'POST',
				success : function(responseData){
					//----------------------------------------
					// 세션 종료 체크
					//----------------------------------------
					if (responseData.resultCode == '-9999') {
						dangerModal.show("시스템 알림", responseData.resultMsg);
						$("#dangerModal").find(".confirm").off("click").on("click", function() {
							location.href= contextRoot + "/";
						});	
						return;
					}

					// 결과 메시지 처리
					if (responseData.resultCode == "0") {
						alertModal.show("확인", responseData.resultMsg);
						// 저장 성공이므로 대상자 재조회
						//cadetEnrollCourse.selectList03();
					} else {
						dangerModal.show("확인", responseData.resultMsg);
					}
					
					// 파일 초기화
					$("#commissionedResultSubjectMng").find("#uploadFile").val("");
				}
			});
		},
		
		//---------------------------------------------------
		// Data 저장
		//---------------------------------------------------
		dataSave02 : function() {
			// 변경사항 반영
			commissionedResultSubjectMng.grid01.getEditController().commitCurrentEdit();
			commissionedResultSubjectMng.grid03.getEditController().commitCurrentEdit();
			var activeRow = commissionedResultSubjectMng.grid01.activeRow;		// 그리드01 현재 Row
			var item = commissionedResultSubjectMng.grid01.data.items[activeRow];
			var dataDetail = [];
			if (!commissionedResultSubjectMng.checkValid01(dataDetail)) return;
			item.s_pyeonggaGb = $('#commissionedResultSubjectMng').find("#s_pyeonggaGb").val();
			if (dataDetail.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}
			
			confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var param = item;

				param.dataList = JSON.stringify(dataDetail);	// 디테일 데이터
				//param.dataList = JSON.stringify(dataDetail02);	// 디테일 데이터
				//param.dataList = JSON.stringify([...dataDetail01, ...dataDetail02]);
				console.log("dataDetail01 : ",dataDetail01);
				console.log("param : ",param);
				var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/saveGwamok.do",
					data : param,
					success : commissionedResultSubjectMng.saveCallback02
				};
				ajaxRequest(ajaxOption);
			});
		},
		saveCallback02 : function(responseData) {
			var activeRow01 = commissionedResultSubjectMng.grid01.activeRow;
			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 저장 성공이므로 재조회
				setTimeout(function() {
					commissionedResultSubjectMng.selectList03(commissionedResultSubjectMng.grid01.data.items[activeRow01]);
				}, 100);
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
		
		checkValid01 : function(data) {
			var items = commissionedResultSubjectMng.grid03.data.items;
			console.log("items02 : ",items);
			for (var i = 0; i < items.length; i++) {
				commissionedResultSubjectMng.grid03.scrollRowIntoView(items.length - 1);
				commissionedResultSubjectMng.grid03.setActiveCell(items.length - 1, 0);
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					
					// 등급코드 
					if (items[i].panjeongGb.length == 0) {
						warningModal.show("확인", "판정구분을 선택하세요.");
						commissionedResultSubjectMng.grid03.scrollRowIntoView(i);
						commissionedResultSubjectMng.grid03.setActiveCell(i, 10);
						return false;
					}
					data.push(items[i]);
				}
			}
			return true;
		},
		
		//---------------------------------------------------
		// 일괄적용
		//---------------------------------------------------
		rowApply02 : function() {
			// 변경사항 반영
			commissionedResultSubjectMng.grid03.getEditController().commitCurrentEdit();
			var items = commissionedResultSubjectMng.grid03.data.items;
			var selctedIdx = commissionedResultSubjectMng.grid03.getSelectedRows();
			const selectedCount = selctedIdx.length;
			const sjechulGb = $('#commissionedResultSubjectMng').find("#s_jechulGb").val();
			const sjechulGbNm = $('#commissionedResultSubjectMng').find("#s_jechulGb option:checked").text();
			if (commissionedResultSubjectMng.grid03.data.items.length == 0) {
				warningModal.show("확인", "조회된 자료가 없습니다.");
			} else if (selectedCount <= 0) {
				warningModal.show("확인", "선택된 내역이 없습니다.");
			} else if (!sjechulGb || sjechulGb.trim() === ""){
				warningModal.show("확인", "일괄적용하고자 하는 판정구분을 선택하세요.");
			} else {
				const message = "선택된 " + selectedCount + "건을 일괄" + sjechulGbNm + "처리하시겠습니까?\n(일괄적용 후 반드시 저장하세요)";
				confirmModal.show("확인", message);
		        $("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	for (var i = 0; i < selctedIdx.length; i++) {
						
						const idx = selctedIdx[i];  // 선택된 인덱스 값
						if (idx >= 0 && items[idx]) {
						    items[idx].panjeongGb = sjechulGb;
						    items[idx].stat = "U"; 
						    commissionedResultSubjectMng.dataView03.updateItem(items[idx].id, items[idx]);
						}
					}
		        });
			}
			
		},
}
</script>