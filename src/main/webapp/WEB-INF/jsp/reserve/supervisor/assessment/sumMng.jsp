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

<div class="page-content" id="reserveSumMng" style="padding: 0.25rem 3px 3px 3px">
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
							<div class="d-flex flex-row col-4 flex-fill gap-2">
								<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="교육과정 선택"></select>
							</div>
							<div class="d-flex flex-row col-4 flex-fill gap-2">
								<select class="form-select form-select-sm" name="s_psBan" id="s_psBan" title="편성반선택"></select>
							</div>
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<input type="text" class="form-control form-control-sm" name="s_name" id="s_name" placeholder="성명" title="성명">
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<input type="text" class="form-control form-control-sm" name="s_sosokNm" id="s_sosokNm" placeholder="소속부대" title="소속부대">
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
				<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnPrint01"><i class="bx bx-spreadsheet"></i>인쇄</button>	
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-12">
					<div class="row align-items-center mb-2">
						<div class="col-sm-4 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">성적합산관리</div>
						</div>
						<div class="col-sm-auto">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
						</div>
						<div class="col-sm-auto">
							<input type="text" class="form-control form-control-sm text-center" name="s_manjeom" id="s_manjeom" placeholder="합격기준 입력" title="합격기준 입력"
       						step="1" min="1" pattern="\d+" oninput="this.value = this.value.replace(/[^0-9]/g, '')" />
						</div>
						<div class="col-sm-auto" style="color: blue">만점</div>
						<div class="col-sm-auto">
							<input type="number" size="4" maxlength="4" class="form-control form-control-sm text-center" name="s_per" id="s_per" title="% 이상" />
						</div>
						<div class="col-sm-auto" style="color: red">% 이상</div>
						<input type="hidden" name="s_jechulGb" id="s_jechulGb" />
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCreate02"><i class="bx bx-check-square"></i>평가집계</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>				
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel02"><i class="bx bx-spreadsheet"></i>엑셀</button>																				
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="reserveSumMng-myContainer01">
							<div id="reserveSumMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="reserveSumMng-pagination01" class="tui-pagination"></div>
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
	reserveSumMng.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#reserveSumMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'MA020'
	    ,sayongYn 	 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#reserveSumMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#reserveSumMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#reserveSumMng').find("#s_gwajeongGb").val()
			});
   		}
	});
	
	// 학군단 셀렉트 박스 설정
    $('#reserveSumMng').find('#s_psBan').setCommonCodeList({
        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
       ,valueField : 'banCd'
       ,labelField : 'banNm'
   	   ,s_year      : $('#reserveSumMng').find("#s_year").val()
       ,s_gwajeongGb: $('#reserveSumMng').find("#s_gwajeongGb").val()
       ,s_chasu: $('#reserveSumMng').find("#s_hunryeonChasu").val()
   	   ,optionLabel : "전체"
   });
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	reserveSumMng.panjeongGbList = ${panjeongGbList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	reserveSumMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키

	// 검색조건: 연도 변경
	$('#reserveSumMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveSumMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#reserveSumMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveSumMng').find("#s_gwajeongGb").val()
	        ,callbackFunc : function() {
		    	// 훈련명 조회
	        	$('#reserveSumMng').find('#s_psBan').setCommonCodeList({
	    	        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
	    	        ,valueField : 'banCd'
    	            ,labelField : 'banNm'
	        	   ,s_year      : $('#reserveSumMng').find("#s_year").val()
	    	       ,s_gwajeongGb: $('#reserveSumMng').find("#s_gwajeongGb").val()
	    	       ,s_chasu: $('#reserveSumMng').find("#s_hunryeonChasu").val()
	    	   	   ,optionLabel : "전체"
	    	   });
	    	}
		});
	    
	});
	
	// 검색조건: 과정구분 변경
	$('#reserveSumMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#reserveSumMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#reserveSumMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#reserveSumMng').find("#s_gwajeongGb").val()
	        ,callbackFunc : function() {
		    	// 훈련명 조회
	        	$('#reserveSumMng').find('#s_psBan').setCommonCodeList({
	    	        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
	    	        ,valueField : 'banCd'
    	            ,labelField : 'banNm'
	        	   ,s_year      : $('#reserveSumMng').find("#s_year").val()
	    	       ,s_gwajeongGb: $('#reserveSumMng').find("#s_gwajeongGb").val()
	    	       ,s_chasu: $('#reserveSumMng').find("#s_hunryeonChasu").val()
	    	   	   ,optionLabel : "전체"
	    	   });
	    	}
		});

	});
	$('#reserveSumMng').find("#s_hunryeonChasu").on("change", function(e) {
		console.log($('#reserveSumMng').find("#s_hunryeonChasu").val());
	    $('#reserveSumMng').find('#s_psBan').setCommonCodeList({
	        url  : contextRoot + "/reserve/supervisor/assessment/sumMng/selectPsBanList.do"
	        ,valueField : 'banCd'
            ,labelField : 'banNm'
    	   ,s_year      : $('#reserveSumMng').find("#s_year").val()
	       ,s_gwajeongGb: $('#reserveSumMng').find("#s_gwajeongGb").val()
	       ,s_chasu: $('#reserveSumMng').find("#s_hunryeonChasu").val()
	   	   ,optionLabel : "전체"
	   });
	});
	
	$('#reserveSumMng').find("#s_per").on("change", function(e) {
		console.log("1111111111111111111");
		const jechulGb = $('#reserveSumMng').find("#s_manjeom").val() * ($('#reserveSumMng').find("#s_per").val() / 100)
		console.log("jechulGb",jechulGb);
		$('#reserveSumMng').find("#s_jechulGb").val(jechulGb);
		console.log("s_jechulGb",$('#reserveSumMng').find("#s_jechulGb").val());
		
	});
	// 조회
	$('#reserveSumMng').find("#btnSelect01").on("click", function() {
		reserveSumMng.selectList01();
	});
	// 엑셀
	$('#reserveSumMng').find("#btnPrint01").on("click", function() {
		reserveSumMng.print01();
	});
	// 대상자 생성
	$('#reserveSumMng').find("#btnCreate02").on("click", function() {
		reserveSumMng.Seongjeok02();
	});
	// 저장
	$('#reserveSumMng').find("#btnSave02").on("click", function() {
		reserveSumMng.dataSave02();
	});
	// 엑셀
	$('#reserveSumMng').find("#btnExcel02").on("click", function() {
		reserveSumMng.excel02();
	});
});
//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var reserveSumMng = {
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
		headerHeight: headerHeight * 2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 true (default: false)
	},
	
	panjeongGbList : [],

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = reserveSumMng.grid01.getHeader();
	    var headerColumnWidthDiff = reserveSumMng.grid01.getHeaderColumnWidthDiff();
	    const columns = reserveSumMng.grid01.getColumns();

		var preHeaderPanelElm = reserveSumMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${reserveSumMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#reserveSumMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#reserveSumMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ reserveSumMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ reserveSumMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ reserveSumMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	crossTabData : function(data) {
	  const resultMap = {};
	  const resultList = [];
	  
	  data.forEach(row => {
	    const key = row.hakbeon;
	    if (!resultMap[key]) {
	      resultMap[key] = {
	    	nyeondo: row.nyeondo,
	    	gwajeongGb: row.gwajeongGb,
	    	chasu: row.chasu,
	        sunwi: row.sunwi,
	        sunwiSort: row.sunwiSort,
	        gunbeon: row.gunbeon,
	        kname: row.kname,
	        sosokBudaeNm: row.sosokBudaeNm,
	        gyegeupNm: row.gyegeupNm,
	        sexCd: row.sexCd,
	        sexCdNm: row.sexCdNm,
	        baejeom: row.baejeom,
	        jeomsu: row.jeomsu,
	        bigo: row.bigo,
	        hakbeon: row.hakbeon,
	        panjeongGb : row.panjeongGb,
	        title: row.title,
	        gyobeonSort: row.gyobeonSort
	      };
	    }
	    const pgHangmokNmKey = "pgHangmokNm_" + row.pgHangmokGb;
	    const pgHangmokJeomsuKey = "pgHangmokJeomsu_" + row.pgHangmokGb;
	    // 핵심: pgHangmokNm => pgHangmokJeomsu
	    if (row.pgHangmokNm) {
	      resultMap[key][pgHangmokNmKey] = row.pgHangmokNm ?? "";
	      resultMap[key][pgHangmokJeomsuKey] = row.pgHangmokJeomsu ?? "";
	    }
	  });

	  for (let key in resultMap) {
	    resultList.push(resultMap[key]);
	  }

	  return resultList;
	},
	crossTabColumns : function(rawData) {
		const dynamicColumns = [];
	    
	    if (!rawData || rawData.length === 0) return dynamicColumns;

	    // 첫 번째 행에서 컬럼 정보를 추출합니다.
	    const firstRow = rawData[0];
	    
	 	// title 값을 미리 추출
		const groupTitle = firstRow.title || "";

	    Object.keys(firstRow).forEach(key => {
	        if (key.startsWith("pgHangmokNm_")) {
	            const index = key.split("_")[1];
	            const headerName = firstRow[key];
	            const fieldName = "pgHangmokJeomsu_" + index;
	            dynamicColumns.push({
	                id: fieldName,
	                name: headerName,
	                field: fieldName,
	                minWidth: 100,
	                cssClass: "text-center",
	                resizable: true,
	                sortable: false,
	                columnGroup: groupTitle, 
	                columnGroupText: groupTitle,
	                headerColspan: true
	            });
	        }
	    });

	    return dynamicColumns;
	},


	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		reserveSumMng.initGrid01();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 panjeongGbList
	//---------------------------------------------------
	initGrid01 : function(rawData) {
		console.log("rawData : " ,rawData);
		if (reserveSumMng.dataView01) reserveSumMng.dataView01.destroy();
		if (reserveSumMng.grid01) reserveSumMng.grid01.destroy();


		reserveSumMng.columns01 = [
		  	{id: "sunwi"			,name: "순위"								,field: "sunwi"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gunbeon"			,name: "군번"								,field: "gunbeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"								,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sosokBudaeNm"		,name: "소속부대"							,field: "sosokBudaeNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyegeupNm"		,name: "계급"								,field: "gyegeupNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sexCdNm"			,name: "성별"								,field: "sexCdNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "baejeom"			,name: "배점"								,field: "baejeom"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jeomsu"			,name: "득점"								,field: "jeomsu"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	...reserveSumMng.crossTabColumns(rawData),
		  	{id: "panjeongGb"		,name: "판정구분"							,field: "panjeongGb"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: reserveSumMng.panjeongGbList},
		  	{id: "bigo"				,name: "비고"								,field: "bigo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text}
	  	];

		// instantiate SlickGrid and SlickDataView
		reserveSumMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		reserveSumMng.grid01 = new Slick.Grid("#reserveSumMng-myGrid01", reserveSumMng.dataView01, reserveSumMng.columns01, reserveSumMng.options01);
		reserveSumMng.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));

		reserveSumMng.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#reserveSumMng-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		reserveSumMng.grid01.registerPlugin(reserveSumMng.resizer01);
		
	  	// 페이징 처리
	    reserveSumMng.pagination01 = new tui.Pagination('#reserveSumMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    reserveSumMng.dataView01.setPagingOptions({ pageSize: 20 });
	    reserveSumMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			reserveSumMng.grid01.getEditController().commitCurrentEdit();
			reserveSumMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			reserveSumMng.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#reserveSumMng').find('#rowCnt01').text("총 0 건");
		
	 	// 헤더 grouping 함수 있는 경우 실행
	    if (reserveSumMng.createHeaderRow01) reserveSumMng.createHeaderRow01();	
	    
		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		reserveSumMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			reserveSumMng.grid01.updateRowCount();
			reserveSumMng.grid01.render();
			
			// 총 건수 표시
			$('#reserveSumMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			reserveSumMng.pagination01.reset(args.itemCount);
		});
		
		reserveSumMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			reserveSumMng.grid01.invalidateRows(args.rows);
			reserveSumMng.grid01.render();
		});
		
		reserveSumMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    reserveSumMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			reserveSumMng.pagination01.movePageTo(1);
		});

		reserveSumMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = reserveSumMng.pagination01.getCurrentPage();
			var activeRow = reserveSumMng.grid01.activeRow + (reserveSumMng.pagination01._options.itemsPerPage * (reserveSumMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") reserveSumMng.dataView01.items[activeRow].stat = "U";
			
		});
		
		// 헤더 grouping 관련 다시 그리기
		reserveSumMng.grid01.onRendered.subscribe(function (e, args) {
			setTimeout(function() {
				reserveSumMng.createHeaderRow01();
			}, 10);
		});
		
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		// 훈련차수
		//if ($('#assessmentInstructorMng').find('#s_hunryeonChasu').val() == null || $('#assessmentInstructorMng').find('#s_hunryeonChasu').val() == 0) {
			//warningModal.show("확인", "훈련차수를 선택하세요.");
			//return;
		//}
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/assessment/sumMng/selectJeomsulList.do",
				data : {
					s_year			: $('#reserveSumMng').find("#s_year").val(),
					s_gwajeongGb	: $('#reserveSumMng').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#reserveSumMng').find("#s_hunryeonChasu").val(),
					s_psBan			: $('#reserveSumMng').find("#s_psBan").val(),
					s_name			: $('#reserveSumMng').find("#s_name").val(),
					s_sosokNm		: $('#reserveSumMng').find("#s_sosokNm").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : reserveSumMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		console.log("resultList : ",resultList);
		// 그리드 초기화
		const manjeom = responseData.BAEJEOM;
		$('#reserveSumMng').find("#s_manjeom").val(manjeom)
		console.log("manjeom : ",manjeom);
		var rawData = reserveSumMng.crossTabData(resultList);
		reserveSumMng.initGrid01(rawData);
		
		reserveSumMng.data01 = rawData;
		
		// stat, id, No. 설정
		for (var i = 0; i < reserveSumMng.data01.length; i++){
			reserveSumMng.data01[i].stat 	= "R";
			reserveSumMng.data01[i].id 	= "id_" + i;
			reserveSumMng.data01[i].no 	= i + 1;
			reserveSumMng.data01[i].sort 	= (reserveSumMng.data01[i].sort) ? reserveSumMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		reserveSumMng.dataView01.beginUpdate();
		reserveSumMng.dataView01.setItems(reserveSumMng.data01);
		reserveSumMng.dataView01.endUpdate();
		
		reserveSumMng.grid01.setFocus();
		reserveSumMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		reserveSumMng.grid01.setActiveCell(0, 0);
		//assessmentInstructorMng.grid01.setSelectedRows([0]);
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		reserveSumMng.grid01.getEditController().commitCurrentEdit();
		var data = [];
		if (!reserveSumMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "최종 판정구분을 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			(async function() {
				try {
                    var result = await $.ajax({
                    	url : contextRoot + "/reserve/supervisor/assessment/sumMng/saveSumMng.do",
                        data : {"dataList": JSON.stringify(data)},
                        type : "post",
                        dataType : "json"
                    });
                    await reserveSumMng.saveCallback01(result);
                } catch (error) {
                    console.error("저장 실패:", error);
                    dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
                }
			})();
		});
	},
	saveCallback01 : async function(responseData) {
		try {
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            	await reserveSumMng.selectList01();
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	    	console.error("저장 실패:", error);
            dangerModal.show("오류", "저장 중 오류가 발생했습니다.");
	    }
	},
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = reserveSumMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			reserveSumMng.grid01.scrollRowIntoView((items.length - (reserveSumMng.pagination01._options.itemsPerPage * (reserveSumMng.pagination01._getLastPage() - 1))) - 1);
			reserveSumMng.grid01.setActiveCell((reserveSumMng.dataView01.items.length - (reserveSumMng.pagination01._options.itemsPerPage * (reserveSumMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / reserveSumMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % reserveSumMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				reserveSumMng.pagination01.movePageTo(activePage);
				
				// 판정구분
				if (!items[i].panjeongGb || items[i].panjeongGb.trim() === "") {
					warningModal.show("확인", "판정구분을 선택하세요.");
					reserveSumMng.grid01.scrollRowIntoView(activeRow);
					reserveSumMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 과목성적집계 
	//--------------------------------------------------- 
	Seongjeok02 : async function() {
		const s_per = $('#reserveSumMng').find("#s_per").val();
		const s_jechulGb = $('#reserveSumMng').find("#s_jechulGb").val();
		if (!s_per || s_per.trim() === "") {
			warningModal.show("확인", "합격 기준 비율을 입력하세요.\n입력된 합격 기준 비율에 따라서 합격/불합격이 판정됩니다.");
			return;
		}
		if (!s_jechulGb || s_jechulGb.trim() === "") {
			warningModal.show("확인", "합격 기준 비율을 입력하세요.\n입력된 합격 기준 비율에 따라서 합격/불합격이 판정됩니다.");
			return;
		}
	    try {
	        var result = await $.ajax({
	            url : contextRoot + "/reserve/supervisor/assessment/sumMng/checkSeongjeok.do",
	            data : {
	                s_year       : $('#reserveSumMng').find("#s_year").val(),
	                s_gwajeongGb : $('#reserveSumMng').find("#s_gwajeongGb").val(),
	                s_hunryeonChasu : $('#reserveSumMng').find("#s_hunryeonChasu").val()
	            },
	            type : "post",
	            dataType : "json"
	        });

	        await reserveSumMng.SeongjeokCallback01(result);
	    } catch (error) {
	        console.error("성적집계 실패:", error);
	        dangerModal.show("오류", "성적집계 중 오류가 발생했습니다.");
	    }
	},

	SeongjeokCallback01 : function(responseData) {
	    var activeRow01 = reserveSumMng.grid01.activeRow;

	    if (responseData.resultCode == "1") {
	        confirmModal.show("확인", responseData.resultMsg);
	        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
	            e.currentTarget.blur();

	            (async function() {
	                try {
	                    var result = await $.ajax({
	                        url : contextRoot + "/reserve/supervisor/assessment/sumMng/totSeongjeok.do",
	                        data : {
	                            s_year       	: $('#reserveSumMng').find("#s_year").val(),
	                            s_gwajeongGb 	: $('#reserveSumMng').find("#s_gwajeongGb").val(),
	                            s_hunryeonChasu : $('#reserveSumMng').find("#s_hunryeonChasu").val(),
	                            s_per 		 	: $('#reserveSumMng').find("#s_per").val(),
	                            s_jechulGb		: $('#reserveSumMng').find("#s_jechulGb").val()
	                        },
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await reserveSumMng.SeongjeokCallback02(result);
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
	            	reserveSumMng.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	        console.error("성적집계 실패:", error);
	        dangerModal.show("오류", "성적집계 중 오류가 발생했습니다.");
	    }
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel02 : function() {
		if (reserveSumMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
						
			exportExcelForGrid("성적합산관리", reserveSumMng.grid01.getColumns(), reserveSumMng.dataView01.getItems(), reserveSumMng.menuInfo);
		
		}
	},
	
	print01: function () {
	    reserveSumMng.grid01.getEditController().commitCurrentEdit();

	    const data = reserveSumMng.grid01.getData().getItems();
	    const columns = reserveSumMng.grid01.getColumns();

	    const newWindow = window.open('', '', 'width=1000,height=800');

	    let html = '';
	    html += '<html><head><title>성적합산관리 출력</title>';
	    html += '<style>';
	    html += 'body { font-family: sans-serif; font-size: 12px; padding: 20px; }';
	    html += 'table { border-collapse: collapse; width: 100%; }';
	    html += 'th, td { border: 1px solid #000; padding: 5px; text-align: center; }';
	    html += 'h3 { margin-bottom: 20px; }';
	    html += '</style></head><body>';
	    html += '<h3>성적합산관리 출력</h3>';
	    html += '<table><thead><tr>';

	    columns.forEach(col => {
	        html += '<th>' + (col.name || '-') + '</th>';
	    });

	    html += '</tr></thead><tbody>';

	    data.forEach(row => {
	        html += '<tr>';
	        columns.forEach(col => {
	            let val = row[col.field];
	            html += '<td>' + (val === null || val === undefined || val === '' ? '-' : val) + '</td>';
	        });
	        html += '</tr>';
	    });

	    html += '</tbody></table></body></html>';

	    newWindow.document.write(html);
	    newWindow.document.close();

	    setTimeout(() => {
	        newWindow.focus();
	        newWindow.print();
	        newWindow.close();
	    }, 500);
	}




}
</script>