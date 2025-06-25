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

<div class="page-content" id="commissionedResultMng" style="padding: 0.25rem 3px 3px 3px">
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
					<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
				</div>
				<!--<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
				</div>-->
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>								
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-5">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">병과별 인원</div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedResultMng-myContainer01">
							<div id="commissionedResultMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-7">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">병과분류 신청 및 배정리스트</div>
						</div>
						<div class="col-sm-auto">
							<select class="form-select form-select-sm" name="s_jechulGb" id="s_jechulGb" title="병과구분 선택"></select>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApply02"><i class="bx bx-check-square"></i>일괄적용</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>																							
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="commissionedResultMng-myContainer02">
							<div id="commissionedResultMng-myGrid02" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedResultMng-pagination01" class="tui-pagination"></div>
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
	commissionedResultMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#commissionedResultMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedResultMng').find('#s_hunryeonChasu').setCommonCodeList({
		    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedResultMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedResultMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
    	}
	});
 	// 훈련구분
    $('#commissionedResultMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#commissionedResultMng').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#commissionedResultMng').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
	// 학군단 셀렉트 박스 설정
    $('#commissionedResultMng').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
       ,code : 'hakgundanCd'
       ,name : 'hakgundanNm'
   ,optionLabel : "전체"
   });
 	// 병과구분 셀렉트 박스 설정
    $('#commissionedResultMng').find('#s_jechulGb').setCommonCodeList({
        daeCd       : 'GC010'
       ,sayongYn    : 'Y'
  	   ,optionLabel : "선택"
	});
	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedResultMng.rstByeonggwaCdList = ${rstByeonggwaCdList};	// 배정병과
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedResultMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#commissionedResultMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedResultMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedResultMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedResultMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedResultMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedResultMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedResultMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedResultMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#commissionedResultMng').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#commissionedResultMng').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#commissionedResultMng').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	

	// 조회
	$('#commissionedResultMng').find("#btnSelect01").on("click", function() {
		commissionedResultMng.selectList01();
	});
	// 일관적용
	$('#commissionedResultMng').find("#btnApply02").on("click", function() {
		commissionedResultMng.rowApply02();
	});
	// 저장
	$('#commissionedResultMng').find("#btnSave02").on("click", function() {
		commissionedResultMng.dataSave02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentRegisterChecklist.selectList01();
});

var commissionedResultMng = {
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
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight*2,	// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 true (default: false)
		},
		options02 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			headerHeight: headerHeight,
		},
		
		// 체크박스 행 선택기 할당 변수
		checkboxSelector01 : null,
		
		rstByeonggwaCdList : [],
		
		initGridAll : function() {
			commissionedResultMng.initGrid01();
			commissionedResultMng.initGrid02();
		},
		
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = commissionedResultMng.grid01.getHeader();
		    var headerColumnWidthDiff = commissionedResultMng.grid01.getHeaderColumnWidthDiff();
		    const columns = commissionedResultMng.grid01.getColumns();
	
			var preHeaderPanelElm = commissionedResultMng.grid01.getPreHeaderPanel();
		    preHeaderPanelElm.innerHTML = "";
		    preHeaderPanelElm.className = "slick-header-columns";
		    preHeaderPanelElm.style.left = "-1000px";
		    preHeaderPanelElm.style.width = `\${commissionedResultMng.grid01.getHeadersWidth()}px`;
		    preHeaderPanelElm.parentElement.classList.add("slick-header");
		    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
		    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
		    
		    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];
	
		    for (var i = 0; i < columns.length; i++) {
		    	m = columns[i];
		    	
		    	if ($("#commissionedResultMng").find("#" + m.id + "_colspan")[0]) {
		    		header.removeChild($("#commissionedResultMng").find("#" + m.id + "_colspan")[0]);
		    	}
		    	
	    		if (m) {
	        		if (lastColumnGroup === m.columnGroup && i>0) {
	          			widthTotal += m.width;
	          			headerElm.style.width = `\${widthTotal - headerColumnWidthDiff}px`;
	        		} else {
	            		widthTotal = m.width;
			            headerElm = document.createElement("div");
			            headerElm.className = "slick-group-header-span slick-group-header-cell slick-header-column";
			            headerElm.style.width = `\${m.width - headerColumnWidthDiff}px`;
			            headerElm.dataset.group = m.columnGroup || "";
		
			            const spanElm = document.createElement("span");
			            spanElm.className = "slick-column-name";
			            spanElm.textContent = m.columnGroupText || "";
			            headerElm.appendChild(spanElm);
			            if (spanElm.textContent == "") headerElm.classList.remove("slick-group-header-span");
			            preHeaderPanelElm.appendChild(headerElm);
			        }
			        
	        		// 헤더 Merge 처리 시작
			        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
			        	// 병합 대상 첫번째 컬럼 정보
			        	var info = {"id": m.id, "left": $("#"+ commissionedResultMng.grid01.getHeaderColumn(m.id).id).position().left};
			        	mergeStartInfo.push(info);
			        }
			        
			        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
			        	var mergeCol = headerElm.cloneNode(true);
			        	mergeCol.id = m.id + "_colspan";
			        	//mergeCol.classList.remove("slick-group-header-span");
			        	mergeCol.style.position = "absolute";
			        	//mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
			        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
			        	header.appendChild(mergeCol);
			        }
			        
			        if (m.headerColspan) {
			        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
			        	$("#"+ commissionedResultMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
			        	$("#"+ commissionedResultMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
			        }
			        // 헤더 Merge 처리 끝
	
			        lastColumnGroup = m.columnGroup;
	    		}
	    	}
		},
		initGridAll : function() {
			commissionedResultMng.initGrid01();
			commissionedResultMng.initGrid02();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (commissionedResultMng.dataView01) commissionedResultMng.dataView01.destroy();
			if (commissionedResultMng.grid01) commissionedResultMng.grid01.destroy();

			commissionedResultMng.columns01 = [
			  	{id: "byeonggwaNm"		,name: "구분"	,field: "byeonggwaNm"		,maxWidth:  160	,cssClass: "text-center"			,resizable: true	,sortable: false},
			  	{id: "baejeongInwon"	,name: "배정"		,field: "baejeongInwon"	,minWidth: 40	,cssClass: "text-center"						,resizable: true	,sortable: false, columnGroup: "인원", columnGroupText: "인원",headerColspan: true},
			  	{id: "hopeInwon"	,name: "1희망"		,field: "hopeInwon"	,minWidth: 40	,cssClass: "text-center",resizable: true	,sortable: false, columnGroup: "인원", columnGroupText: "인원",headerColspan: true},
			  	{id: "rstInwon"	,name: "선정"		,field: "rstInwon"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false, columnGroup: "인원", columnGroupText: "인원",headerColspan: true},
			];

			// instantiate SlickGrid and SlickDataView
			commissionedResultMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedResultMng.grid01 = new Slick.Grid("#commissionedResultMng-myGrid01", commissionedResultMng.dataView01, commissionedResultMng.columns01, commissionedResultMng.options01);
			commissionedResultMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

			commissionedResultMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#commissionedResultMng-myContainer01', // DOM element selector, can be an ID or a class name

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
			
			commissionedResultMng.grid01.registerPlugin(commissionedResultMng.resizer01);
		  	
			// 총 건수 초기화
		    $('#commissionedResultMng').find('#rowCnt01').text("총 0 건");
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    if (commissionedResultMng.createHeaderRow01) commissionedResultMng.createHeaderRow01();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedResultMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedResultMng.grid01.updateRowCount();
				commissionedResultMng.grid01.render();
				
				// 총 건수 표시
				$('#commissionedResultMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});
			
			commissionedResultMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedResultMng.grid01.invalidateRows(args.rows);
				commissionedResultMng.grid01.render();
			});
			
			commissionedResultMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedResultMng.dataView01.sort(comparer, args.sortAsc);
			});
			

			commissionedResultMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedResultMng.dataView01.items[args.row].stat = "U";
			});
			
			
			
			commissionedResultMng.grid01.onClick.subscribe(function (e, args) {
			});
			
			commissionedResultMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedResultMng.dataView01.getItem(args.rows[0]);
				
				// 세부과제목록 조회
				setTimeout(function() {
					commissionedResultMng.selectList02(item);
				}, 100);
				
			});
			
			// 헤더 grouping 관련 다시 그리기
			commissionedResultMng.grid01.onRendered.subscribe(function (e, args) {
				setTimeout(function() {
					commissionedResultMng.createHeaderRow01();
				}, 10);
			});
		},
		
		initGrid02 : function() {
			if (commissionedResultMng.dataView02) commissionedResultMng.dataView02.destroy();
			if (commissionedResultMng.grid02) commissionedResultMng.grid02.destroy();
			
			// checkboxSelector 생성
			commissionedResultMng.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

			commissionedResultMng.columns02 = [
			  	{id: "no"			,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "sagwanNo"		,name: "후보생번호"	,field: "sagwanNo"			,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "kname"		,name: "성명"			,field: "kname"				,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "hakgundanNm"	,name: "소속"			,field: "hakgundanNm"		,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "juJeongongNm"	,name: "전공학과명"	,field: "juJeongongNm"		,minWidth:  100	,cssClass: ""			,resizable: true	,sortable: false},
			  	commissionedResultMng.checkboxSelector01.getColumnDefinition(),
			  	{id: "rstByeonggwaCd",name: "배정병과"		,field: "rstByeonggwaCd"	,minWidth:  100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultMng.rstByeonggwaCdList},
			  	{id: "jechulYn"		,name: "제출"			,field: "jechulYn"			,minWidth:  40	,cssClass: ""			,resizable: true	,sortable: false	,formatter: Slick.Formatters.Checkmark,		editor: Slick.Editors.Checkbox},
			  	{id: "jimangCd1"	,name: "1희망"		,field: "jimangCd1"			,minWidth:  140	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultMng.rstByeonggwaCdList},
			  	{id: "jimangCd2"	,name: "2희망"		,field: "jimangCd2"			,minWidth:  140	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultMng.rstByeonggwaCdList},
			  	{id: "jimangCd3"	,name: "3희망"		,field: "jimangCd3"			,minWidth:  140	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultMng.rstByeonggwaCdList},
			  	{id: "jimangCd4"	,name: "4희망"		,field: "jimangCd4"			,minWidth:  140	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultMng.rstByeonggwaCdList},
			  	{id: "jimangCd5"	,name: "5희망"		,field: "jimangCd5"			,minWidth:  140	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultMng.rstByeonggwaCdList},
			  	{id: "jimangCd6"	,name: "6희망"		,field: "jimangCd6"			,minWidth:  140	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedResultMng.rstByeonggwaCdList},
			];

			// instantiate SlickGrid and SlickDataView
			commissionedResultMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedResultMng.grid02 = new Slick.Grid("#commissionedResultMng-myGrid02", commissionedResultMng.dataView02, commissionedResultMng.columns02, commissionedResultMng.options02);
			commissionedResultMng.grid02.setSelectionModel(new Slick.RowSelectionModel());
			commissionedResultMng.grid02.registerPlugin(commissionedResultMng.checkboxSelector01);

			commissionedResultMng.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#commissionedResultMng-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			commissionedResultMng.grid02.registerPlugin(commissionedResultMng.resizer02);
			
			// 페이징 처리
		    commissionedResultMng.pagination01 = new tui.Pagination('#commissionedResultMng-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    commissionedResultMng.dataView02.setPagingOptions({ pageSize: 20 });
		    commissionedResultMng.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				commissionedResultMng.grid02.getEditController().commitCurrentEdit();
				commissionedResultMng.dataView02.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
			
			// 총 건수 초기화
		    $('#commissionedResultMng').find('#rowCnt02').text("총 0 건");	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedResultMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedResultMng.grid02.updateRowCount();
				commissionedResultMng.grid02.render();
				
				// 총 건수 표시
				$('#commissionedResultMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
				commissionedResultMng.pagination01.reset(args.itemCount);
			});
			
			commissionedResultMng.dataView02.onRowsChanged.subscribe(function (e, args) {
				commissionedResultMng.grid02.invalidateRows(args.rows);
				commissionedResultMng.grid02.render();
			});
			
			commissionedResultMng.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedResultMng.dataView02.sort(comparer, args.sortAsc);
				// 첫 페이지로 이동
				commissionedResultMng.pagination01.movePageTo(1);
			});

			commissionedResultMng.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = commissionedResultMng.pagination01.getCurrentPage();
				var activeRow = commissionedResultMng.grid02.activeRow + (commissionedResultMng.pagination01._options.itemsPerPage * (commissionedResultMng.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") commissionedResultMng.dataView02.items[activeRow].stat = "U";
			});
			
			commissionedResultMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedResultMng.dataView02.getItem(args.rows[0]);
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/department/resultMng/selectByeonggwaList.do",
					data : {
						s_year			: $('#commissionedResultMng').find("#s_year").val(),
						s_gwajeongGb	: $('#commissionedResultMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#commissionedResultMng').find("#s_hunryeonChasu").val(),
						s_jungdaeGb		: $('#commissionedResultMng').find("#s_jungdaeGb").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : commissionedResultMng.selectListCallback01
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedResultMng.initGrid01();
			
			commissionedResultMng.data01 = resultList;
			// stat, id, No. 설정
			for (var i = 0; i < commissionedResultMng.data01.length; i++){
				commissionedResultMng.data01[i].stat 	= "R";
				commissionedResultMng.data01[i].id 	= "id_" + i;
				commissionedResultMng.data01[i].no 	= i + 1;
				commissionedResultMng.data01[i].sort 	= (commissionedResultMng.data01[i].sort) ? commissionedResultMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedResultMng.dataView01.beginUpdate();
			commissionedResultMng.dataView01.setItems(commissionedResultMng.data01);
			commissionedResultMng.dataView01.endUpdate();
			
			commissionedResultMng.grid01.setFocus();
			commissionedResultMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedResultMng.grid01.setActiveCell(0, 0);
		},
		
		selectList02 : function(item) {
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/department/resultMng/selectByeonggwaSincheongList.do",
					data : {
						s_year        : $('#commissionedResultMng').find("#s_year").val(),
						s_gwajeongGb  : $('#commissionedResultMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#commissionedResultMng').find("#s_hunryeonChasu").val(),
						s_jungdaeGb		: $('#commissionedResultMng').find("#s_jungdaeGb").val()
						//s_hakgundanCd : $('#commissionedResultMng').find("#s_hakgundanCd").val()
					},
					success : commissionedResultMng.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedResultMng.initGrid02();
			
			commissionedResultMng.data02 = resultList;
			console.log("commissionedResultMng.data02 : ",commissionedResultMng.data02);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedResultMng.data02.length; i++){
				commissionedResultMng.data02[i].stat 	= "R";
				commissionedResultMng.data02[i].id 		= "id_" + i;
				commissionedResultMng.data02[i].no 		= i + 1;
				commissionedResultMng.data02[i].sort 	= (commissionedResultMng.data02[i].sort) ? commissionedResultMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedResultMng.dataView02.beginUpdate();
			commissionedResultMng.dataView02.setItems(commissionedResultMng.data02);
			commissionedResultMng.dataView02.endUpdate();
			
			commissionedResultMng.grid02.setFocus();
			commissionedResultMng.grid02.invalidate();
			
			// 첫번째 Row 선택
			commissionedResultMng.grid02.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// 일괄적용
		//---------------------------------------------------
		rowApply02 : function() {
			// 변경사항 반영
			commissionedResultMng.grid02.getEditController().commitCurrentEdit();
			var items = commissionedResultMng.grid02.data.items;
			var selctedIdx = commissionedResultMng.grid02.getSelectedRows();
			const selectedCount = selctedIdx.length;
			const sjechulGb = $('#commissionedResultMng').find("#s_jechulGb").val();
			const sjechulGbNm = $('#commissionedResultMng').find("#s_jechulGb option:checked").text();
			if (commissionedResultMng.grid02.data.items.length == 0) {
				warningModal.show("확인", "조회된 자료가 없습니다.");
			} else if (selectedCount <= 0) {
				warningModal.show("확인", "선택된 내역이 없습니다.");
			} else if (!sjechulGb || sjechulGb.trim() === ""){
				warningModal.show("확인", "일괄적용하고자 하는 병과구분을 선택하세요.");
			} else {
				const message = "선택된 " + selectedCount + "건을 일괄" + sjechulGbNm + "처리하시겠습니까?\n(일괄적용 후 반드시 저장하세요)";
				confirmModal.show("확인", message);
		        $("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	for (var i = 0; i < selctedIdx.length; i++) {
						
						const idx = selctedIdx[i];  // 선택된 인덱스 값
						if (idx >= 0 && items[idx]) {
						    items[idx].rstByeonggwaCd = sjechulGb;
						    items[idx].stat = "U"; 
						    commissionedResultMng.dataView02.updateItem(items[idx].id, items[idx]);
						}
					}
		        });
			}
			
		},
		
		//---------------------------------------------------
		// Data 저장
		//---------------------------------------------------
		dataSave02 : function() {
			// 변경사항 반영
			commissionedResultMng.grid02.getEditController().commitCurrentEdit();
			
			var data = [];
			if (!commissionedResultMng.checkValid01(data)) return;
			if (data.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}
			console.log("data",data);
			confirmModal.show("저장확인", "병과분류 결과를 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/department/resultMng/saveResultMng.do",
					data : {"dataList": JSON.stringify(data)},
					success : commissionedResultMng.saveCallback01
				};
				ajaxRequest(ajaxOption);
			});
		},
		saveCallback01 : function(responseData) {
			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 저장 성공이므로 재조회
				commissionedResultMng.selectList01();
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
		//---------------------------------------------------
		// 데이터 유효성 체크
		//---------------------------------------------------
		checkValid01 : function(data) {
			var items = commissionedResultMng.grid02.data.items;
			console.log("items : ",items);
			for (var i = 0; i < items.length; i++) {
				commissionedResultMng.grid02.scrollRowIntoView((items.length - (commissionedResultMng.pagination01._options.itemsPerPage * (commissionedResultMng.pagination01._getLastPage() - 1))) - 1);
				commissionedResultMng.grid02.setActiveCell((commissionedResultMng.dataView02.items.length - (commissionedResultMng.pagination01._options.itemsPerPage * (commissionedResultMng.pagination01._getLastPage() - 1))) - 1, 1);

				var activePage = parseInt(i / commissionedResultMng.pagination01._options.itemsPerPage) + 1;
				var activeRow = i % commissionedResultMng.pagination01._options.itemsPerPage;
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					
					
					data.push(items[i]);
				}
			}
			
			return true;
		},
}
</script>