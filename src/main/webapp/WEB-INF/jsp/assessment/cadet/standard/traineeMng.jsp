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

<div class="page-content" id="assessmentTraineeMng" style="padding: 0.25rem 3px 3px 3px">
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
				</div>  -->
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
				<div class="col-sm-4">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="assessmentTraineeMng-myContainer01">
							<div id="assessmentTraineeMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">과목별 교육생</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch01"><i class="bx bx-batch"></i>일괄생성</button>								
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="assessmentTraineeMng-myContainer02">
							<div id="assessmentTraineeMng-myGrid02" class="slick-container alpine-theme"></div>
						</div>
						<div id="assessmentTraineeMng-pagination01" class="tui-pagination"></div>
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
	assessmentTraineeMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#assessmentTraineeMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#assessmentTraineeMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#assessmentTraineeMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#assessmentTraineeMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	
	// 훈련구분
    $('#assessmentTraineeMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#assessmentTraineeMng').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#assessmentTraineeMng').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
	// 학군단 셀렉트 박스 설정
    //$('#assessmentTraineeMng').find('#s_hakgundanCd').setCommonCodeList({
    //    url  : contextRoot + "/assessment/cadet/standard/traineeMng/selectHakgundanList.do"
    //   ,code : 'hakgundanCd'
    //   ,name : 'hakgundanNm'
   //,optionLabel : "전체"
   //});
    
	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	assessmentTraineeMng.ipgyoSangtaeList = ${ipgyoSangtaeList};	// 입교상태
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	assessmentTraineeMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#assessmentTraineeMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentTraineeMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentTraineeMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentTraineeMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#assessmentTraineeMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#assessmentTraineeMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#assessmentTraineeMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#assessmentTraineeMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	$('#assessmentTraineeMng').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#assessmentTraineeMng').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#assessmentTraineeMng').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	// 조회
	$('#assessmentTraineeMng').find("#btnSelect01").on("click", function() {
		assessmentTraineeMng.selectList01();
	});
	// 일괄생성
	$("#assessmentTraineeMng").find("#btnBatch01").on("click", function() {
		assessmentTraineeMng.Create02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentRegisterChecklist.selectList01();
});

var assessmentTraineeMng = {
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
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		},
		
		ipgyoSangtaeList : [],
		
		
		
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = assessmentTraineeMng.grid01.getHeader();
		    var headerColumnWidthDiff = assessmentTraineeMng.grid01.getHeaderColumnWidthDiff();
		    const columns = assessmentTraineeMng.grid01.getColumns();
	
			var preHeaderPanelElm = assessmentTraineeMng.grid01.getPreHeaderPanel();
		    preHeaderPanelElm.innerHTML = "";
		    preHeaderPanelElm.className = "slick-header-columns";
		    preHeaderPanelElm.style.left = "-1000px";
		    preHeaderPanelElm.style.width = `\${assessmentTraineeMng.grid01.getHeadersWidth()}px`;
		    preHeaderPanelElm.parentElement.classList.add("slick-header");
		    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
		    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
		    
		    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];
	
		    for (var i = 0; i < columns.length; i++) {
		    	m = columns[i];
		    	
		    	if ($("#assessmentTraineeMng").find("#" + m.id + "_colspan")[0]) {
		    		header.removeChild($("#assessmentTraineeMng").find("#" + m.id + "_colspan")[0]);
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
			        	var info = {"id": m.id, "left": $("#"+ assessmentTraineeMng.grid01.getHeaderColumn(m.id).id).position().left};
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
			        	$("#"+ assessmentTraineeMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
			        	$("#"+ assessmentTraineeMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
			        }
			        // 헤더 Merge 처리 끝
	
			        lastColumnGroup = m.columnGroup;
	    		}
	    	}
		},
		initGridAll : function() {
			assessmentTraineeMng.initGrid01();
			assessmentTraineeMng.initGrid02();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (assessmentTraineeMng.dataView01) assessmentTraineeMng.dataView01.destroy();
			if (assessmentTraineeMng.grid01) assessmentTraineeMng.grid01.destroy();

			assessmentTraineeMng.columns01 = [
			  	{id: "no"		,name: "No."	,field: "no"		,maxWidth:  40	,cssClass: "text-center"			,resizable: false	,sortable: false},
			  	{id: "gwamokNm"	,name: "과목"		,field: "gwamokNm"	,minWidth: 150	,cssClass: ""						,resizable: true	,sortable: false},
			  	{id: "tInwon"	,name: "전체"		,field: "tInwon"	,minWidth: 60	,cssClass: "text-center",resizable: true	,sortable: false, columnGroup: "인원", columnGroupText: "인원",headerColspan: true},
			  	{id: "sInwon"	,name: "교육"		,field: "sInwon"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false, columnGroup: "인원", columnGroupText: "인원",headerColspan: true},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentTraineeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentTraineeMng.grid01 = new Slick.Grid("#assessmentTraineeMng-myGrid01", assessmentTraineeMng.dataView01, assessmentTraineeMng.columns01, assessmentTraineeMng.options01);
			assessmentTraineeMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

			assessmentTraineeMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#assessmentTraineeMng-myContainer01', // DOM element selector, can be an ID or a class name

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
			
			assessmentTraineeMng.grid01.registerPlugin(assessmentTraineeMng.resizer01);
		  	
			// 총 건수 초기화
		    $('#assessmentTraineeMng').find('#rowCnt01').text("총 0 건");
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    if (assessmentTraineeMng.createHeaderRow01) assessmentTraineeMng.createHeaderRow01();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentTraineeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentTraineeMng.grid01.updateRowCount();
				assessmentTraineeMng.grid01.render();
				
				// 총 건수 표시
				$('#assessmentTraineeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});
			
			assessmentTraineeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				assessmentTraineeMng.grid01.invalidateRows(args.rows);
				assessmentTraineeMng.grid01.render();
			});
			
			assessmentTraineeMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentTraineeMng.dataView01.sort(comparer, args.sortAsc);
			});
			

			assessmentTraineeMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentTraineeMng.dataView01.items[args.row].stat = "U";
			});
			
			
			
			assessmentTraineeMng.grid01.onClick.subscribe(function (e, args) {
			});
			
			assessmentTraineeMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentTraineeMng.dataView01.getItem(args.rows[0]);
				
		    	// 세부과제목록 조회
				setTimeout(function() {
					assessmentTraineeMng.selectList02(item);
				}, 100);
			});
			
			// 헤더 grouping 관련 다시 그리기
			assessmentTraineeMng.grid01.onRendered.subscribe(function (e, args) {
				setTimeout(function() {
					assessmentTraineeMng.createHeaderRow01();
				}, 10);
			});
		},
		
		initGrid02 : function() {
			if (assessmentTraineeMng.dataView02) assessmentTraineeMng.dataView02.destroy();
			if (assessmentTraineeMng.grid02) assessmentTraineeMng.grid02.destroy();

			assessmentTraineeMng.columns02 = [
				{id: "no"				,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "nyeondo"			,name: "연도"			,field: "nyeondo"			,minWidth: 100	,hidden: true},
			  	{id: "gwajeongGb"		,name: "과정구분"		,field: "gwajeongGb"		,minWidth: 100	,hidden: true},
			  	{id: "chasu"			,name: "훈련명"		,field: "chasu"				,minWidth: 100	,hidden: true},
			  	{id: "hakbeon"			,name: "학번"			,field: "hakbeon"			,minWidth: 60	,hidden: true},
			  	{id: "gwamokCd"			,name: "과목코드"		,field: "gwamokCd"			,minWidth: 60	,hidden: true},
			  	{id: "gwajeCd"			,name: "과제코드"		,field: "gwajeCd"			,minWidth: 100	,hidden: true},
			  	{id: "sebuGwajeCd"		,name: "세부과제코드"	,field: "sebuGwajeCd"		,minWidth: 100	,hidden: true},
			  	{id: "sagwanNo"			,name: "후보생번호"	,field: "sagwanNo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "kname"			,name: "성명"			,field: "kname"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hakgundanNm"		,name: "소속"			,field: "hakgundanNm"		,minWidth: 400	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "gisu"				,name: "기수"			,field: "gisu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hwansanJeomsu"	,name: "최종점수"		,field: "hwansanJeomsu"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,							formatter: Slick.Formatters.Checkmark,		editor: Slick.Editors.Checkbox },
			  	{id: "hwakjeongYn"		,name: "확정"			,field: "hwakjeongYn"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
			  	{id: "ipgyoSangtae"		,name: "입교상태"		,field: "ipgyoSangtae"		,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: assessmentTraineeMng.ipgyoSangtaeList	},	
			];

			// instantiate SlickGrid and SlickDataView
			assessmentTraineeMng.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentTraineeMng.grid02 = new Slick.Grid("#assessmentTraineeMng-myGrid02", assessmentTraineeMng.dataView02, assessmentTraineeMng.columns02, assessmentTraineeMng.options02);
			assessmentTraineeMng.grid02.setSelectionModel(new Slick.RowSelectionModel());

			var detailAreaHeight = $('#assessmentTraineeMng').find('#detailArea').height();
			assessmentTraineeMng.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#assessmentTraineeMng-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			assessmentTraineeMng.grid02.registerPlugin(assessmentTraineeMng.resizer02);
			
			
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    //if (assessmentRegisterChecklist.createHeaderRow02) assessmentRegisterChecklist.createHeaderRow02();	    
			// 페이징 처리
		    assessmentTraineeMng.pagination01 = new tui.Pagination('#assessmentTraineeMng-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    assessmentTraineeMng.dataView02.setPagingOptions({ pageSize: 20 });
		    assessmentTraineeMng.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				assessmentTraineeMng.grid02.getEditController().commitCurrentEdit();
				assessmentTraineeMng.dataView02.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
			// 총 건수 초기화
		    $('#assessmentTraineeMng').find('#rowCnt02').text("총 0 건");
			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentTraineeMng.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentTraineeMng.grid02.updateRowCount();
				assessmentTraineeMng.grid02.render();
				
				// 총 건수 표시
				$('#assessmentTraineeMng').find('#rowCnt02').text("총 " + args.itemCount + " 건");
				assessmentTraineeMng.pagination01.reset(args.itemCount);
			});
			
			assessmentTraineeMng.dataView02.onRowsChanged.subscribe(function (e, args) {
				assessmentTraineeMng.grid02.invalidateRows(args.rows);
				assessmentTraineeMng.grid02.render();
			});
			
			assessmentTraineeMng.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    assessmentTraineeMng.dataView02.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				assessmentTraineeMng.pagination01.movePageTo(1);
			});

			assessmentTraineeMng.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = assessmentTraineeMng.pagination01.getCurrentPage();
				var activeRow = assessmentTraineeMng.grid02.activeRow + (assessmentTraineeMng.pagination01._options.itemsPerPage * (assessmentTraineeMng.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") assessmentTraineeMng.dataView02.items[activeRow].stat = "U";
			});
			
			assessmentTraineeMng.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentTraineeMng.dataView02.getItem(args.rows[0]);
				
				
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/traineeMng/selectSubjectList.do",
					data : {
						s_year			: $('#assessmentTraineeMng').find("#s_year").val(),
						s_gwajeongGb	: $('#assessmentTraineeMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#assessmentTraineeMng').find("#s_hunryeonChasu").val(),
						s_hakgundanCd	: $('#assessmentTraineeMng').find("#s_hakgundanCd").val(),
						s_jungdaeGb		: $('#assessmentTraineeMng').find("#s_jungdaeGb").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : assessmentTraineeMng.selectListCallback01
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentTraineeMng.initGrid01();
			
			assessmentTraineeMng.data01 = resultList;
			// stat, id, No. 설정
			for (var i = 0; i < assessmentTraineeMng.data01.length; i++){
				assessmentTraineeMng.data01[i].stat 	= "R";
				assessmentTraineeMng.data01[i].id 	= "id_" + i;
				assessmentTraineeMng.data01[i].no 	= i + 1;
				assessmentTraineeMng.data01[i].sort 	= (assessmentTraineeMng.data01[i].sort) ? assessmentTraineeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentTraineeMng.dataView01.beginUpdate();
			assessmentTraineeMng.dataView01.setItems(assessmentTraineeMng.data01);
			assessmentTraineeMng.dataView01.endUpdate();
			
			assessmentTraineeMng.grid01.setFocus();
			assessmentTraineeMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			assessmentTraineeMng.grid01.setActiveCell(0, 0);
		},
		
		selectList02 : function(item) {
			var param = {
					...item,
					s_year        	: $('#assessmentTraineeMng').find("#s_year").val(),
					s_gwajeongGb  	: $('#assessmentTraineeMng').find("#s_gwajeongGb").val(),
					s_hunryeonChasu : $('#assessmentTraineeMng').find("#s_hunryeonChasu").val(),
					s_hakgundanCd 	: $('#assessmentTraineeMng').find("#s_hakgundanCd").val(),
					s_jungdaeGb		: $('#assessmentTraineeMng').find("#s_jungdaeGb").val()
				};
			
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/traineeMng/selectSugangList.do",
					data : param,
					success : assessmentTraineeMng.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			assessmentTraineeMng.initGrid02();
			
			assessmentTraineeMng.data02 = resultList;
			console.log("data02 : ",assessmentTraineeMng.data02);
			// stat, id, No. 설정
			for (var i = 0; i < assessmentTraineeMng.data02.length; i++){
				assessmentTraineeMng.data02[i].stat 	= "R";
				assessmentTraineeMng.data02[i].id 		= "id_" + i;
				assessmentTraineeMng.data02[i].no 		= i + 1;
				assessmentTraineeMng.data02[i].sort 	= (assessmentTraineeMng.data02[i].sort) ? assessmentTraineeMng.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			assessmentTraineeMng.dataView02.beginUpdate();
			assessmentTraineeMng.dataView02.setItems(assessmentTraineeMng.data02);
			assessmentTraineeMng.dataView02.endUpdate();
			
			assessmentTraineeMng.grid02.setFocus();
			assessmentTraineeMng.grid02.invalidate();
			
			// 첫번째 Row 선택
			assessmentTraineeMng.grid02.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// 일괄 생성
		//--------------------------------------------------- 
		Create02 : function() {
			var ajaxOption = {
					url : contextRoot + "/assessment/cadet/standard/traineeMng/createSugang.do",
					data : {
						s_year			: $('#assessmentTraineeMng').find("#s_year").val(),
						s_gwajeongGb	: $('#assessmentTraineeMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#assessmentTraineeMng').find("#s_hunryeonChasu").val(),
						s_jungdaeGb		: $('#assessmentTraineeMng').find("#s_jungdaeGb").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : assessmentTraineeMng.Create02Callback
				};
				ajaxRequest(ajaxOption);
		},
		Create02Callback : function(responseData) {
			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 저장 성공이므로 재조회
				assessmentTraineeMng.selectList01();
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
}
</script>