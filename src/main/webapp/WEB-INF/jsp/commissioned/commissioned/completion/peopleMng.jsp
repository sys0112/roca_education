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

<div class="page-content" id="commissionedPeopleMng" style="padding: 0.25rem 3px 3px 3px">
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
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>									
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
						<div class="col-sm-auto">
							<select class="form-select form-select-sm" name="s_gubun" id="s_gubun" title="수료결과 선택"></select>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnApply02"><i class="bx bx-check-square"></i>일괄적용</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCreate02"><i class="bx bx-cogr"></i>대상자생성</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSeongjeok02"><i class="bx bx-cogr"></i>성적집계</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>																							
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedPeopleMng-myContainer01">
							<div id="commissionedPeopleMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedPeopleMng-pagination01" class="tui-pagination"></div>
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
	commissionedPeopleMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------


	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	// 과정구분
    $('#commissionedPeopleMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedPeopleMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedPeopleMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedPeopleMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
    	}
	});
	// 수료결과
    $('#commissionedPeopleMng').find('#s_gubun').setCommonCodeList({
        daeCd       : 'DC060'
       ,sayongYn    : 'Y'
       ,item02		: "Y"
	});

	//---------------------------------------------------
	// Form select 설정
	//---------------------------------------------------
	// 입력방법
   
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	
	commissionedPeopleMng.gyeolgwaList = ${gyeolgwaList};
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedPeopleMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#commissionedPeopleMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedPeopleMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedPeopleMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedPeopleMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedPeopleMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedPeopleMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedPeopleMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedPeopleMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});

	// 조회
	$('#commissionedPeopleMng').find("#btnSelect01").on("click", function() {
		commissionedPeopleMng.selectList01();
	});
	// 엑셀
	$('#commissionedPeopleMng').find("#btnExcel01").on("click", function() {
		commissionedPeopleMng.excel01();
	});
	// 일관적용
	$('#commissionedPeopleMng').find("#btnApply02").on("click", function() {
		commissionedPeopleMng.rowApply02();
	});
	// 대상자 생성
	$('#commissionedPeopleMng').find("#btnCreate02").on("click", function() {
		commissionedPeopleMng.Create02();
	});
	// 성적집계
	$('#commissionedPeopleMng').find("#btnSeongjeok02").on("click", function() {
		commissionedPeopleMng.Seongjeok02();
	});
	// 저장
	$('#commissionedPeopleMng').find("#btnSave02").on("click", function() {
		commissionedPeopleMng.dataSave02();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//assessmentRegisterChecklist.selectList01();
});

var commissionedPeopleMng = {
		menuInfo : null,
		resizer01 : null,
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
			headerHeight: headerHeight * 2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널)
		},
		// 체크박스 행 선택기 할당 변수
		checkboxSelector01 : null,
		// 그리드 SelectBox 목록 저장할 변수
		gyeolgwaList : [],
		
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = commissionedPeopleMng.grid01.getHeader();
		    var headerColumnWidthDiff = commissionedPeopleMng.grid01.getHeaderColumnWidthDiff();
		    const columns = commissionedPeopleMng.grid01.getColumns();
		    
			var preHeaderPanelElm = commissionedPeopleMng.grid01.getPreHeaderPanel();
		    preHeaderPanelElm.innerHTML = "";
		    preHeaderPanelElm.className = "slick-header-columns";
		    preHeaderPanelElm.style.left = "-1000px";
		    preHeaderPanelElm.style.width = `\${commissionedPeopleMng.grid01.getHeadersWidth()}px`;
		    preHeaderPanelElm.parentElement.classList.add("slick-header");
		    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
		    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
		    
		    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

		    for (var i = 0; i < columns.length; i++) {
		    	m = columns[i];
		    	
		    	if ($("#commissionedPeopleMng").find("#" + m.id + "_colspan")[0]) {
		    		header.removeChild($("#commissionedPeopleMng").find("#" + m.id + "_colspan")[0]);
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
			        	var info = {"id": m.id, "left": $("#"+ commissionedPeopleMng.grid01.getHeaderColumn(m.id).id).position().left};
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
			        	$("#"+ commissionedPeopleMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
			        	$("#"+ commissionedPeopleMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
			        }
			        // 헤더 Merge 처리 끝

			        lastColumnGroup = m.columnGroup;
	    		}
	    	}
		},
		
		initGridAll : function() {
			commissionedPeopleMng.initGrid01();
		},
		
		initGrid01 : function() {
			if (commissionedPeopleMng.dataView01) commissionedPeopleMng.dataView01.destroy();
			if (commissionedPeopleMng.grid01) commissionedPeopleMng.grid01.destroy();
			
			// checkboxSelector 생성
			var checkboxColumn = new Slick.CheckboxSelectColumn({ cssClass: "text-center"});
			var columnDef = checkboxColumn.getColumnDefinition();
			columnDef.columnGroup = "수료정보";
			columnDef.columnGroupText = "수료정보";
			columnDef.headerColspan = true;
			commissionedPeopleMng.checkboxSelector01 = checkboxColumn;
			commissionedPeopleMng.columns01 = [
			  	{id: "no"				,name: "No."	,field: "no"				,maxWidth: 40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gwajeongNm"		,name: "과정"		,field: "gwajeongNm"		,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "gisu"				,name: "기수"		,field: "gisu"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sagwanNo"			,name: "후보생번호",field: "sagwanNo"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "kname"				,name: "성명"		,field: "kname"				,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sexNm"			,name: "성별"		,field: "sexNm"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "birthDt"			,name: "생년원일"	,field: "birthDt"			,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "ipgyoSangtaeNm"	,name: "입교상태"	,field: "ipgyoSangtaeNm"	,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "jeomsu"			,name: "점수"		,field: "jeomsu"			,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "avgJeomsu"		,name: "학급평균"	,field: "avgJeomsu"			,minWidth: 80	,cssClass: ""			,resizable: true	,sortable: false, 
			  		formatter: function(row, cell, value, columnDef, dataContext) {
			  	    if (value == null || value === "") return "";
			  	    return parseFloat(value).toFixed(2);  // 소수점 둘째 자리까지 고정
			  	  }},
			  	{id: "sunwi"			,name: "서열"		,field: "sunwi"				,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "totInwon"			,name: "총원"		,field: "totInwon"			,minWidth: 60	,cssClass: ""			,resizable: true	,sortable: false},
			  	columnDef,
			  	{id: "gyeolgwaGb"		,name: "수료결과"	,field: "gyeolgwaGb"		,minWidth:  100	,cssClass: "text-center",resizable: false	,sortable: false,columnGroup: "수료정보"	,columnGroupText: "수료정보"		,headerColspan: true,editor: SelectEditor,		formatter: SelectFormatter	,dataSource: commissionedPeopleMng.gyeolgwaList},
			  	{id: "bigo"				,name: "비고"		,field: "bigo"			,minWidth:  100	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "수료정보"	,columnGroupText: "수료정보"		,headerColspan: true,editor: Slick.Editors.Text},
			  	{id: "suryoDt"			,name: "수료일자"	,field: "suryoDt"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false,columnGroup: "수료정보"	,columnGroupText: "수료정보"		,headerColspan: true},
			];
			
			// instantiate SlickGrid and SlickDataView
			commissionedPeopleMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedPeopleMng.grid01 = new Slick.Grid("#commissionedPeopleMng-myGrid01", commissionedPeopleMng.dataView01, commissionedPeopleMng.columns01, commissionedPeopleMng.options01);
			commissionedPeopleMng.grid01.setSelectionModel(new Slick.RowSelectionModel());
			commissionedPeopleMng.grid01.registerPlugin(commissionedPeopleMng.checkboxSelector01);

			commissionedPeopleMng.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#commissionedPeopleMng-myContainer01', // DOM element selector, can be an ID or a class name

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
			commissionedPeopleMng.grid01.registerPlugin(commissionedPeopleMng.resizer01);
		    
		    // 페이징 처리
		    commissionedPeopleMng.pagination01 = new tui.Pagination('#commissionedPeopleMng-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    commissionedPeopleMng.dataView01.setPagingOptions({ pageSize: 20 });
		    commissionedPeopleMng.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				commissionedPeopleMng.grid01.getEditController().commitCurrentEdit();
				commissionedPeopleMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
		    
		 	// 총 건수 초기화
		    $('#commissionedPeopleMng').find('#rowCnt01').text("총 0 건");
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    if (commissionedPeopleMng.createHeaderRow01) commissionedPeopleMng.createHeaderRow01();
		    
			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedPeopleMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedPeopleMng.grid01.updateRowCount();
				commissionedPeopleMng.grid01.render();
				
				// 총 건수 표시
				$('#commissionedPeopleMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				commissionedPeopleMng.pagination01.reset(args.itemCount);
			});
			
			commissionedPeopleMng.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedPeopleMng.grid01.invalidateRows(args.rows);
				commissionedPeopleMng.grid01.render();
			});
			
			commissionedPeopleMng.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedPeopleMng.dataView01.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				commissionedPeopleMng.pagination01.movePageTo(1);
			});
			
			commissionedPeopleMng.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = commissionedPeopleMng.pagination01.getCurrentPage();
				var activeRow = commissionedPeopleMng.grid01.activeRow + (commissionedPeopleMng.pagination01._options.itemsPerPage * (commissionedPeopleMng.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") commissionedPeopleMng.dataView01.items[args.row].stat = "U";
			});
			
			// 헤더 grouping 관련 다시 그리기
			commissionedPeopleMng.grid01.onRendered.subscribe(function (e, args) {
				setTimeout(() => {
					commissionedPeopleMng.createHeaderRow01();
				}, 10);
			});
			
			commissionedPeopleMng.grid01.onClick.subscribe(function (e, args) {
			});
			
			commissionedPeopleMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedPeopleMng.dataView01.getItem(args.rows[0]);
			});
			
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			// 훈련차수
			if ($('#commissionedPeopleMng').find('#s_hunryeonChasu').val() == null || $('#commissionedPeopleMng').find('#s_hunryeonChasu').val() == 0) {
				warningModal.show("확인", "훈련차수를 선택하세요.");
				return;
			}
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/completion/peopleMng/selectSuryoList.do",
					data : {
						s_year			: $('#commissionedPeopleMng').find("#s_year").val(),
						s_gwajeongGb	: $('#commissionedPeopleMng').find("#s_gwajeongGb").val(),
						s_hunryeonChasu	: $('#commissionedPeopleMng').find("#s_hunryeonChasu").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : commissionedPeopleMng.selectListCallback01
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedPeopleMng.initGrid01();
			
			commissionedPeopleMng.data01 = resultList;
			// stat, id, No. 설정
			for (var i = 0; i < commissionedPeopleMng.data01.length; i++){
				commissionedPeopleMng.data01[i].stat 	= "R";
				commissionedPeopleMng.data01[i].id 	= "id_" + i;
				commissionedPeopleMng.data01[i].no 	= i + 1;
				commissionedPeopleMng.data01[i].sort 	= (commissionedPeopleMng.data01[i].sort) ? commissionedPeopleMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
				commissionedPeopleMng.data01[i].selectYn = "N";
			}
			commissionedPeopleMng.dataView01.beginUpdate();
			commissionedPeopleMng.dataView01.setItems(commissionedPeopleMng.data01);
			commissionedPeopleMng.dataView01.endUpdate();
			
			commissionedPeopleMng.grid01.setFocus();
			commissionedPeopleMng.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedPeopleMng.grid01.setActiveCell(0, 0);
		},
		
		//--------------------------------------------------- 
		// Excel 저장
		//---------------------------------------------------
		excel01 : function() {
			if (commissionedPeopleMng.grid01.data.items.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
			} else {
							
				exportExcelForGrid("수료대상자 목록", commissionedPeopleMng.grid01.getColumns(), commissionedPeopleMng.dataView01.getItems(), commissionedPeopleMng.menuInfo);
			
			}
		},
		
		//---------------------------------------------------
		// 일괄적용
		//---------------------------------------------------
		rowApply02 : function() {
			// 변경사항 반영
			commissionedPeopleMng.grid01.getEditController().commitCurrentEdit();
			var items = commissionedPeopleMng.grid01.data.items;
			var selctedIdx = commissionedPeopleMng.grid01.getSelectedRows();
			const selectedCount = selctedIdx.length;
			const sGubun = $('#commissionedPeopleMng').find("#s_gubun").val();
			const sGubunNm = $('#commissionedPeopleMng').find("#s_gubun option:checked").text();
			if (commissionedPeopleMng.grid01.data.items.length == 0) {
				warningModal.show("확인", "조회된 자료가 없습니다.");
			} else if (selectedCount <= 0) {
				warningModal.show("확인", "선택된 내역이 없습니다.");
			} else if (!sGubun || sGubun.trim() === ""){
				warningModal.show("확인", "일괄적용하고자 하는 수료구분을 선택하세요.");
			} else {
				const message = "선택된 " + selectedCount + "건을 일괄" + sGubunNm + "처리하시겠습니까?\n(일괄적용 후 반드시 저장하세요)";
				confirmModal.show("확인", message);
		        $("#confirmModal").find(".confirm").off("click").on("click", function() {
		        	for (var i = 0; i < selctedIdx.length; i++) {
						
						const idx = selctedIdx[i];  // 선택된 인덱스 값
						if (idx >= 0 && items[idx]) {
						    items[idx].gyeolgwaGb = sGubun;
						    items[idx].stat = "U"; 
						    commissionedPeopleMng.dataView01.updateItem(items[idx].id, items[idx]);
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
			commissionedPeopleMng.grid01.getEditController().commitCurrentEdit();

			var data = [];
			if (!commissionedPeopleMng.checkValid01(data)) return;
			if (data.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
				return;
			}
			
			confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/completion/peopleMng/savePeopleMng.do",
					data : {"dataList": JSON.stringify(data)},
					success : commissionedPeopleMng.saveCallback01
				};
				ajaxRequest(ajaxOption);
			});
		},
		saveCallback01 : function(responseData) {
			if (responseData.resultCode == "0") {
				alertModal.show("확인", responseData.resultMsg);
				// 저장 성공이므로 재조회
				setTimeout(function() {
	                commissionedPeopleMng.selectList01();
	            }, 100);
			} else {
				dangerModal.show("확인", responseData.resultMsg);
			}
		},
		//---------------------------------------------------
		// 데이터 유효성 체크
		//---------------------------------------------------
		checkValid01 : function(data) {
			var items = commissionedPeopleMng.grid01.data.items;
			for (var i = 0; i < items.length; i++) {
				commissionedPeopleMng.grid01.scrollRowIntoView((items.length - (commissionedPeopleMng.pagination01._options.itemsPerPage * (commissionedPeopleMng.pagination01._getLastPage() - 1))) - 1);
				commissionedPeopleMng.grid01.setActiveCell((commissionedPeopleMng.dataView01.items.length - (commissionedPeopleMng.pagination01._options.itemsPerPage * (commissionedPeopleMng.pagination01._getLastPage() - 1))) - 1, 1);

				var activePage = parseInt(i / commissionedPeopleMng.pagination01._options.itemsPerPage) + 1;
				var activeRow = i % commissionedPeopleMng.pagination01._options.itemsPerPage;
				
				if (items[i].stat == "C" || items[i].stat == "U") {
					
					
					data.push(items[i]);
				}
			}
			
			return true;
		},
		
		//---------------------------------------------------
		// 대상자 생성
		//--------------------------------------------------- 
		Create02 : async function() {
		    try {
		        var result = await $.ajax({
		            url : contextRoot + "/commissioned/commissioned/completion/peopleMng/checkSuryo.do",
		            data : {
		                gwajeongGbNm : $('#commissionedPeopleMng').find("#s_gwajeongGb option:checked").text(),
		                s_year       : $('#commissionedPeopleMng').find("#s_year").val(),
		                s_gwajeongGb : $('#commissionedPeopleMng').find("#s_gwajeongGb").val(),
		                s_hunryeonChasu : $('#commissionedPeopleMng').find("#s_hunryeonChasu").val(),
		                check 			: "Create"
		            },
		            type : "post",
		            dataType : "json"
		        });

		        await commissionedPeopleMng.CreateCallback01(result);
		    } catch (error) {
		        console.error("대상자 생성 실패:", error);
		        dangerModal.show("오류", "대상자 생성 중 오류가 발생했습니다.");
		    }
		},

		CreateCallback01 : function(responseData) {
		    var activeRow01 = commissionedPeopleMng.grid01.activeRow;

		    if (responseData.resultCode == "1") {
		        confirmModal.show("확인", responseData.resultMsg);
		        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
		            e.currentTarget.blur();

		            (async function() {
		                try {
		                    var result = await $.ajax({
		                        url : contextRoot + "/commissioned/commissioned/completion/peopleMng/createSuryo.do",
		                        data : {
		                            gwajeongGbNm : $('#commissionedPeopleMng').find("#s_gwajeongGb option:checked").text(),
		                            s_year       : $('#commissionedPeopleMng').find("#s_year").val(),
		                            s_gwajeongGb : $('#commissionedPeopleMng').find("#s_gwajeongGb").val(),
		                            s_hunryeonChasu : $('#commissionedPeopleMng').find("#s_hunryeonChasu").val(),
		                        },
		                        type : "post",
		                        dataType : "json"
		                    });
		                    await commissionedPeopleMng.CreateCallback02(result);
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

		CreateCallback02 : async function(responseData) {
		    try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            setTimeout(function() {
		                commissionedPeopleMng.selectList01();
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
		// 성적집계
		//--------------------------------------------------- 
		Seongjeok02 : async function() {
		    try {
		        var result = await $.ajax({
		            url : contextRoot + "/commissioned/commissioned/completion/peopleMng/checkSuryo.do",
		            data : {
		                gwajeongGbNm : $('#commissionedPeopleMng').find("#s_gwajeongGb option:checked").text(),
		                s_year       : $('#commissionedPeopleMng').find("#s_year").val(),
		                s_gwajeongGb : $('#commissionedPeopleMng').find("#s_gwajeongGb").val(),
		                s_hunryeonChasu : $('#commissionedPeopleMng').find("#s_hunryeonChasu").val(),
		                check 			: "Seongjeok"
		            },
		            type : "post",
		            dataType : "json"
		        });

		        await commissionedPeopleMng.SeongjeokCallback01(result);
		    } catch (error) {
		        console.error("성적집계 실패:", error);
		        dangerModal.show("오류", "성적집계 중 오류가 발생했습니다.");
		    }
		},

		SeongjeokCallback01 : function(responseData) {
		    var activeRow01 = commissionedPeopleMng.grid01.activeRow;

		    if (responseData.resultCode == "1") {
		        confirmModal.show("확인", responseData.resultMsg);
		        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
		            e.currentTarget.blur();

		            (async function() {
		                try {
		                    var result = await $.ajax({
		                        url : contextRoot + "/commissioned/commissioned/completion/peopleMng/totSeongjeok.do",
		                        data : {
		                            gwajeongGbNm : $('#commissionedPeopleMng').find("#s_gwajeongGb option:checked").text(),
		                            s_year       : $('#commissionedPeopleMng').find("#s_year").val(),
		                            s_gwajeongGb : $('#commissionedPeopleMng').find("#s_gwajeongGb").val(),
		                            s_hunryeonChasu : $('#commissionedPeopleMng').find("#s_hunryeonChasu").val(),
		                        },
		                        type : "post",
		                        dataType : "json"
		                    });
		                    await commissionedPeopleMng.SeongjeokCallback02(result);
		                } catch (error) {
		                    console.error("성적집계 실패:", error);
		                    dangerModal.show("오류", "성적집계 중 오류가 발생했습니다.");
		                }
		            })(); // 즉시실행 async 함수로 감싸줌
		        });
		    } else {
		        dangerModal.show("확인", responseData.resultMsg);
		    }
		},

		SeongjeokCallback02 : async function(responseData) {
		    try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            setTimeout(function() {
		                commissionedPeopleMng.selectList01();
		            }, 100);
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		        console.error("성적집계 실패:", error);
		        dangerModal.show("오류", "성적집계 중 오류가 발생했습니다.");
		    }
		},

}
</script>