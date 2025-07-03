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

<div class="page-content" id="commissionedInqueryPeople" style="padding: 0.25rem 3px 3px 3px">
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
							<c:forEach var="item" items="${s_sexCdList}">
								<input type="radio" class="form-check-input" name="s_sexCd" id="s_sexCd${item.code}" value="${item.code}" />
								<label class="form-check-label" for="s_sexCd${item.code}">${item.name}&nbsp;&nbsp;</label>
							</c:forEach>
							<select class="form-select form-select-sm" name="s_daesangYn" id="s_daesangYn" title="대상자구분 선택"></select>
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_chasu" id="s_chasu" title="임평차수 선택"></select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<input type="text" class="form-control form-control-sm" name="s_name" id="s_name" placeholder="성명" title="성명">
						<select class="form-select form-select-sm" name="s_selGb" id="s_selGb" title="조회구분 선택"></select>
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
				<div class="col-sm-4">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1" id="TITLE"></div>
						</div>
						<div class="col-sm text-end">(더블클릭하세요)</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedInqueryPeople-myContainer01">
							<div id="commissionedInqueryPeople-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">임관종합평가 대상자리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="commissionedInqueryPeople-myContainer02">
							<div id="commissionedInqueryPeople-myGrid02" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedInqueryPeople-pagination01" class="tui-pagination"></div>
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
	commissionedInqueryPeople.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#commissionedInqueryPeople').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedInqueryPeople').find('#s_chasu').setCommonCodeList({
		    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedInqueryPeople').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedInqueryPeople').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
    	}
	});
	// 대상자구분
	const options01 = [
	  { code: '', name: '전체' },
	  { code: 'Y', name: '확정' },
	  { code: 'N', name: '미확정' }
	];
	
	const $select01 = $('#commissionedInqueryPeople').find('#s_daesangYn');
	$select01.empty();
	
	options01.forEach(opt => {
	  $select01.append(new Option(opt.name, opt.code));
	});
	// 임관대상
	const options02 = [
	  { code: '1', name: '대대별' },
	  { code: '2', name: '학군단별' }
	];
	
	const $select02 = $('#commissionedInqueryPeople').find('#s_selGb');
	$select02.empty();
	
	options02.forEach(opt => {
	  $select02.append(new Option(opt.name, opt.code));
	});
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedInqueryPeople.s_sexCdList = ${s_sexCdList};
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedInqueryPeople.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------

	// 검색조건: 연도 변경
	$('#commissionedInqueryPeople').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedInqueryPeople').find('#s_chasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedInqueryPeople').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedInqueryPeople').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedInqueryPeople').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedInqueryPeople').find('#s_chasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedInqueryPeople').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedInqueryPeople').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	
	$('#commissionedInqueryPeople').find('#s_selGb').on("change", function() {
		const selectedOption = $(this).find("option:selected").text(); // name(label)
		const titleText = selectedOption + ' 평가대상';
		$('#commissionedInqueryPeople').find('#TITLE').text(titleText);
		// 컬럼명 다시 설정 및 그리드 재초기화
		commissionedInqueryPeople.initGrid01();
	});
	
	// 조회
	$('#commissionedInqueryPeople').find("#btnSelect01").on("click", function() {
		commissionedInqueryPeople.selectList01();
	});
	
	// 엑셀
	$('#commissionedInqueryPeople').find("#btnExcel01").on("click", function() {
		commissionedInqueryPeople.excel01();
	});
	$('#commissionedInqueryPeople').find('#s_selGb').trigger("change");
});

var commissionedInqueryPeople = {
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
		},
		options02 : {
			editable: true,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 true (default: false)
		},
		
		s_sexCdList : [],
		
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = commissionedInqueryPeople.grid02.getHeader();
		    var headerColumnWidthDiff = commissionedInqueryPeople.grid02.getHeaderColumnWidthDiff();
		    const columns = commissionedInqueryPeople.grid02.getColumns();
	
			var preHeaderPanelElm = commissionedInqueryPeople.grid02.getPreHeaderPanel();
		    preHeaderPanelElm.innerHTML = "";
		    preHeaderPanelElm.className = "slick-header-columns";
		    preHeaderPanelElm.style.left = "-1000px";
		    preHeaderPanelElm.style.width = `\${commissionedInqueryPeople.grid02.getHeadersWidth()}px`;
		    preHeaderPanelElm.parentElement.classList.add("slick-header");
		    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
		    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
		    
		    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];
	
		    for (var i = 0; i < columns.length; i++) {
		    	m = columns[i];
		    	
		    	if ($("#commissionedInqueryPeople").find("#" + m.id + "_colspan")[0]) {
		    		header.removeChild($("#commissionedInqueryPeople").find("#" + m.id + "_colspan")[0]);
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
			        	var info = {"id": m.id, "left": $("#"+ commissionedInqueryPeople.grid02.getHeaderColumn(m.id).id).position().left};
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
			        	$("#"+ commissionedInqueryPeople.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
			        	$("#"+ commissionedInqueryPeople.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
			        }
			        // 헤더 Merge 처리 끝
	
			        lastColumnGroup = m.columnGroup;
	    		}
	    	}
		},
		
		crossTabColumns: function(rawData) {
			const columnMap = new Map();
			
			rawData.forEach(item => {
				const colId = item.pgHangmokCd;
				const colName = item.pgHangmokNm;
				const listTitle = item.listTitle;
				// 이미 정의된 컬럼이면 중복 제거
				if (!columnMap.has(colId)) {
					columnMap.set(colId, {
						id: colId,
						name: colName,
						field: colId,  // 컬럼명과 동일하게 필드명 지정
						minWidth: 100,
						cssClass: "text-center",
						resizable: true,
						sortable: false,
						columnGroup: listTitle,
						columnGroupText: listTitle,
						headerColspan: true
					});
				}
			});

			// PG_HANGMOK_CD 기준 정렬
			return Array.from(columnMap.entries())
			            .sort(([a], [b]) => a.localeCompare(b))
			            .map(([, col]) => col);
		},
		
		transformDataWithCrossTab: function(rawData) {
			const grouped = {};

			// 먼저 HAKBEON 기준으로 그룹화
			rawData.forEach((item) => {
				const key = item.hakbeon;
				if (!grouped[key]) {
					grouped[key] = {
						no: 0,
						hakbeon: item.hakbeon,
						sagwanNo: item.sagwanNo,
						kname: item.kname,
						gisu: item.gisu,
						hakgundanNm: item.hakgundanNm,
						birthDt: item.birthDt,
						sexNm: item.sexNm,
						daedaeNm: item.daedaeNm
					};
				}

				// 각 항목 항목별 값 할당
				if (item.pgHangmokCd) {
					grouped[key][item.pgHangmokCd] = item.daesangYn;
				}
			});

			// 결과 배열로 변환하면서 번호 부여
			return Object.values(grouped).map((row, idx) => {
				row.no = idx + 1;
				return row;
			});
		},

		initGridAll : function() {
			commissionedInqueryPeople.initGrid01();
			commissionedInqueryPeople.initGrid02();
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function() {
			if (commissionedInqueryPeople.dataView01) commissionedInqueryPeople.dataView01.destroy();
			if (commissionedInqueryPeople.grid01) commissionedInqueryPeople.grid01.destroy();
			
			// s_selGb 값에 따라 컬럼명 설정
			let selGbVal = $('#commissionedInqueryPeople').find('#s_selGb').val();
			let columnName = (selGbVal === '1') ? '대대' : (selGbVal === '2') ? '학군단' : '';
			
			commissionedInqueryPeople.columns01 = [
			  	{id: "daedaeNm"		,name: columnName	,field: "daedaeNm"		,maxWidth:  80	,cssClass: ""				,resizable: true	,sortable: false},
			  	{id: "daesangInwon"	,name: "대상인원"		,field: "daesangInwon"	,minWidth: 60	,cssClass: "text-center"	,resizable: true	,sortable: false},
			];

			// instantiate SlickGrid and SlickDataView
			commissionedInqueryPeople.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedInqueryPeople.grid01 = new Slick.Grid("#commissionedInqueryPeople-myGrid01", commissionedInqueryPeople.dataView01, commissionedInqueryPeople.columns01, commissionedInqueryPeople.options01);
			commissionedInqueryPeople.grid01.setSelectionModel(new Slick.RowSelectionModel());

			commissionedInqueryPeople.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#commissionedInqueryPeople-myContainer01', // DOM element selector, can be an ID or a class name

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
			
			commissionedInqueryPeople.grid01.registerPlugin(commissionedInqueryPeople.resizer01);
		  	
		    
			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedInqueryPeople.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedInqueryPeople.grid01.updateRowCount();
				commissionedInqueryPeople.grid01.render();
				
			});
			
			commissionedInqueryPeople.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedInqueryPeople.grid01.invalidateRows(args.rows);
				commissionedInqueryPeople.grid01.render();
			});
			
			commissionedInqueryPeople.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedInqueryPeople.dataView01.sort(comparer, args.sortAsc);
			});
			

			commissionedInqueryPeople.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedInqueryPeople.dataView01.items[args.row].stat = "U";
			});
			
			
			
			commissionedInqueryPeople.grid01.onClick.subscribe(function (e, args) {
			});
			
			commissionedInqueryPeople.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedInqueryPeople.dataView01.getItem(args.rows[0]);
				
		    	// 세부과제목록 조회
				setTimeout(function() {
					commissionedInqueryPeople.selectList02(item);
					
				}, 300);
			});
		},
		
		initGrid02 : function(rawData) {
			rawData = rawData || [];
			if (commissionedInqueryPeople.dataView02) commissionedInqueryPeople.dataView02.destroy();
			if (commissionedInqueryPeople.grid02) commissionedInqueryPeople.grid02.destroy();

			commissionedInqueryPeople.columns02 = [
				{id: "no"				,name: "No."		,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
				{id: "sagwanNo"			,name: "후보생번호"	,field: "sagwanNo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "kname"			,name: "성명"			,field: "kname"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "gisu"				,name: "기수"			,field: "gisu"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hakgundanNm"		,name: "학군단"		,field: "hakgundanNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "birthDt"			,name: "생년월일"		,field: "birthDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sexNm"			,name: "성별"			,field: "sexNm"				,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "daedaeNm"			,name: "교육대"		,field: "daedaeNm"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	...commissionedInqueryPeople.crossTabColumns(rawData)
			];

			// instantiate SlickGrid and SlickDataView
			commissionedInqueryPeople.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedInqueryPeople.grid02 = new Slick.Grid("#commissionedInqueryPeople-myGrid02", commissionedInqueryPeople.dataView02, commissionedInqueryPeople.columns02, commissionedInqueryPeople.options02);
			commissionedInqueryPeople.grid02.setSelectionModel(new Slick.RowSelectionModel());

			commissionedInqueryPeople.resizer02 = new Slick.Plugins.Resizer({
			 	container: '#commissionedInqueryPeople-myContainer02', // DOM element selector, can be an ID or a class name
			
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
			commissionedInqueryPeople.grid02.registerPlugin(commissionedInqueryPeople.resizer02);
			
			
		    
		    // 헤더 grouping 함수 있는 경우 실행
		    if (commissionedInqueryPeople.createHeaderRow01) commissionedInqueryPeople.createHeaderRow01();	    
			// 페이징 처리
		    commissionedInqueryPeople.pagination01 = new tui.Pagination('#commissionedInqueryPeople-pagination01', {
		        totalItems: 0,
		        itemsPerPage: 20,
		        visiblePages: 10
		    });
		    commissionedInqueryPeople.dataView02.setPagingOptions({ pageSize: 20 });
		    commissionedInqueryPeople.pagination01.on('beforeMove', function(eventData) {
				// 변경사항 반영
				commissionedInqueryPeople.grid02.getEditController().commitCurrentEdit();
				commissionedInqueryPeople.dataView02.setPagingOptions({ pageNum: eventData.page - 1 });
		    });
			// 총 건수 초기화
		    $('#commissionedInqueryPeople').find('#rowCnt02').text("총 0 건");
			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedInqueryPeople.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedInqueryPeople.grid02.updateRowCount();
				commissionedInqueryPeople.grid02.render();
				
				// 총 건수 표시
				$('#commissionedInqueryPeople').find('#rowCnt02').text("총 " + args.itemCount + " 건");
				commissionedInqueryPeople.pagination01.reset(args.itemCount);
			});
			
			commissionedInqueryPeople.dataView02.onRowsChanged.subscribe(function (e, args) {
				commissionedInqueryPeople.grid02.invalidateRows(args.rows);
				commissionedInqueryPeople.grid02.render();
			});
			
			commissionedInqueryPeople.grid02.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedInqueryPeople.dataView02.sort(comparer, args.sortAsc);
			 	// 첫 페이지로 이동
				commissionedInqueryPeople.pagination01.movePageTo(1);
			});

			commissionedInqueryPeople.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				var activePage = commissionedInqueryPeople.pagination01.getCurrentPage();
				var activeRow = commissionedInqueryPeople.grid02.activeRow + (commissionedInqueryPeople.pagination01._options.itemsPerPage * (commissionedInqueryPeople.pagination01.getCurrentPage() - 1));
				if (args.item.stat == "R") commissionedInqueryPeople.dataView02.items[activeRow].stat = "U";
			});
			
			commissionedInqueryPeople.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedInqueryPeople.dataView02.getItem(args.rows[0]);
				
				
			});
			// 헤더 grouping 관련 다시 그리기
			commissionedInqueryPeople.grid02.onRendered.subscribe(function (e, args) {
				setTimeout(function() {
					commissionedInqueryPeople.createHeaderRow01();
				}, 10);
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/inqueryPeople/selectSubjectList.do",
					data : {
						s_year			: $('#commissionedInqueryPeople').find("#s_year").val(),
						s_gwajeongGb	: $('#commissionedInqueryPeople').find("#s_gwajeongGb").val(),
						s_chasu			: $('#commissionedInqueryPeople').find("#s_chasu").val(),
						s_sexCd			: $('#commissionedInqueryPeople').find("#s_sexCd").val(),
						s_name			: $('#commissionedInqueryPeople').find("#s_name").val(),
						s_daesangYn		: $('#commissionedInqueryPeople').find("#s_daesangYn").val(),
						s_selGb			: $('#commissionedInqueryPeople').find("#s_selGb").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : commissionedInqueryPeople.selectListCallback01
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			commissionedInqueryPeople.initGrid01();
			
			commissionedInqueryPeople.data01 = resultList;
			console.log("commissionedInqueryPeople.data01 : ",commissionedInqueryPeople.data01);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedInqueryPeople.data01.length; i++){
				commissionedInqueryPeople.data01[i].stat 	= "R";
				commissionedInqueryPeople.data01[i].id 	= "id_" + i;
				commissionedInqueryPeople.data01[i].no 	= i + 1;
				commissionedInqueryPeople.data01[i].sort 	= (commissionedInqueryPeople.data01[i].sort) ? commissionedInqueryPeople.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedInqueryPeople.dataView01.beginUpdate();
			commissionedInqueryPeople.dataView01.setItems(commissionedInqueryPeople.data01);
			commissionedInqueryPeople.dataView01.endUpdate();
			
			commissionedInqueryPeople.grid01.setFocus();
			commissionedInqueryPeople.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedInqueryPeople.grid01.setActiveCell(0, 0);
		},
		
		selectList02 : function(item) {
			
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/inqueryPeople/selectSubjectDetailList.do",
					data : {
						...item,
						s_year			: $('#commissionedInqueryPeople').find("#s_year").val(),
						s_gwajeongGb	: $('#commissionedInqueryPeople').find("#s_gwajeongGb").val(),
						s_chasu			: $('#commissionedInqueryPeople').find("#s_chasu").val(),
						s_sexCd			: $('#commissionedInqueryPeople').find("#s_sexCd").val(),
						s_name			: $('#commissionedInqueryPeople').find("#s_name").val(),
						s_daesangYn		: $('#commissionedInqueryPeople').find("#s_daesangYn").val(),
						s_selGb			: $('#commissionedInqueryPeople').find("#s_selGb").val()
					},
					success : commissionedInqueryPeople.selectListCallback02
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback02 : function(responseData, resultList) {
			// 그리드 초기화
			
			var rawData = commissionedInqueryPeople.transformDataWithCrossTab(resultList);
			commissionedInqueryPeople.initGrid02(resultList);
			
			commissionedInqueryPeople.data02 = rawData;
			console.log("commissionedInqueryPeople.data02 : ",commissionedInqueryPeople.data02);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedInqueryPeople.data02.length; i++){
				commissionedInqueryPeople.data02[i].stat 	= "R";
				commissionedInqueryPeople.data02[i].id 		= "id_" + i;
				commissionedInqueryPeople.data02[i].no 		= i + 1;
				commissionedInqueryPeople.data02[i].sort 	= (commissionedInqueryPeople.data02[i].sort) ? commissionedInqueryPeople.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedInqueryPeople.dataView02.beginUpdate();
			commissionedInqueryPeople.dataView02.setItems(commissionedInqueryPeople.data02);
			commissionedInqueryPeople.dataView02.endUpdate();
			
			commissionedInqueryPeople.grid02.setFocus();
			commissionedInqueryPeople.grid02.invalidate();
			
			// 첫번째 Row 선택
			commissionedInqueryPeople.grid02.setActiveCell(0, 0);
		},
		//---------------------------------------------------
		// Excel 저장
		//---------------------------------------------------
		excel01 : function() {
			if (commissionedInqueryPeople.grid02.data.items.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
			} else {
							
				exportExcelForGrid("평가과목별 과제목록", commissionedInqueryPeople.grid02.getColumns(), commissionedInqueryPeople.dataView02.getItems(), commissionedInqueryPeople.menuInfo);
			
			}
		},
}
</script>