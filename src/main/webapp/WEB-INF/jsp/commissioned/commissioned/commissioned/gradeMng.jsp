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

<div class="page-content" id="commissionedGradeMng" style="padding: 0.25rem 3px 3px 3px">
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
						<select class="form-select form-select-sm" name="s_jeoeYn" id="s_jeoeYn" title="임관대상 선택">
						</select>
						<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택">
						</select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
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
			<div class="d-flex align-items-start">
				<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>	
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
							<div class="ms-1">임관성적 리스트</div>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedGradeMng-myContainer01">
							<div id="commissionedGradeMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedGradeMng-pagination01" class="tui-pagination"></div>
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
	commissionedGradeMng.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#commissionedGradeMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
    	,item07		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedGradeMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#commissionedGradeMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedGradeMng').find("#s_gwajeongGb").val()
			});
   		}
	});
	// 임관대상
	const options = [
	  { code: '', name: '전체' },
	  { code: 'Y', name: '미대상' },
	  { code: 'N', name: '대상' }
	];
	
	const $select = $('#commissionedGradeMng').find('#s_jeoeYn');
	$select.empty();
	
	options.forEach(opt => {
	  $select.append(new Option(opt.name, opt.code));
	});
	// 권역구분
    $('#commissionedGradeMng').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
    	 ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	});
 	// 학군단 셀렉트 박스 설정
    $('#commissionedGradeMng').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
       ,code : 'hakgundanCd'
       ,name : 'hakgundanNm'
   ,optionLabel : "전체"
   });
	
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedGradeMng.gwonyeokGbList = ${gwonyeokGbList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedGradeMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#commissionedGradeMng').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) commissionedGradeMng.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#commissionedGradeMng').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		commissionedGradeMng.searchCadet("all");
	});
	// 검색조건: 연도 변경
	$('#commissionedGradeMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedGradeMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#commissionedGradeMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedGradeMng').find("#s_gwajeongGb").val()
		});
	});
	
	// 조회
	$('#commissionedGradeMng').find("#btnSelect01").on("click", function() {
		commissionedGradeMng.selectList01();
	});
	
	// 엑셀
	$('#commissionedGradeMng').find("#btnExcel01").on("click", function() {
		commissionedGradeMng.excel01();
	});
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var commissionedGradeMng = {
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
		headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
	gwonyeokGbList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = commissionedGradeMng.grid01.getHeader();
	    var headerColumnWidthDiff = commissionedGradeMng.grid01.getHeaderColumnWidthDiff();
	    const columns = commissionedGradeMng.grid01.getColumns();

		var preHeaderPanelElm = commissionedGradeMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${commissionedGradeMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#commissionedGradeMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#commissionedGradeMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ commissionedGradeMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ commissionedGradeMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ commissionedGradeMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝		        

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		commissionedGradeMng.initGrid01();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (commissionedGradeMng.dataView01) commissionedGradeMng.dataView01.destroy();
		if (commissionedGradeMng.grid01) commissionedGradeMng.grid01.destroy();


		commissionedGradeMng.columns01 = [
		  	{id: "no"				,name: "No."							,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwonyeokGb"		,name: "권역구분"							,field: "gwonyeokGb"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,formatter: SelectFormatter	,dataSource: commissionedGradeMng.gwonyeokGbList},
		  	{id: "hakgundanNm"		,name: "학군단"							,field: "hakgundanNm"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호"						,field: "sagwanNo"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"								,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gisu"				,name: "기수"								,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "byeonggwaCd"		,name: "병과분류"							,field: "byeonggwaCd"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jeomsu"			,name: "총점"								,field: "jeomsu"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gr3FirGyonae"		,name: "1학기"							,field: "gr3FirGyonae"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "3학년"	,columnGroupText: "3학년"	,headerColspan: true},
		  	{id: "gr3SumIpyeong"	,name: "하계입영"							,field: "gr3SumIpyeong"	,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "3학년"	,columnGroupText: "3학년"	,headerColspan: true},
		  	{id: "gr3SecGwonae"		,name: "2학기"							,field: "gr3SecGwonae"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "3학년"	,columnGroupText: "3학년"	,headerColspan: true},
		  	{id: "gr3WinIpyeong"	,name: "동계입영"							,field: "gr3WinIpyeong"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "3학년"	,columnGroupText: "3학년"	,headerColspan: true},
		  	{id: "gr4FirGyonae"		,name: "1학기"							,field: "gr4FirGyonae"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "4학년"	,columnGroupText: "4학년"	,headerColspan: true},
		  	{id: "gr4SumIpyeong"	,name: "하계입영"							,field: "gr4SumIpyeong"	,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "4학년"	,columnGroupText: "4학년"	,headerColspan: true},
		  	{id: "gr4SecGwonae"		,name: "2학기"							,field: "gr4SecGwonae"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "4학년"	,columnGroupText: "4학년"	,headerColspan: true},
		  	{id: "gr4WinIpyeong"	,name: "동계입영"							,field: "gr4WinIpyeong"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "4학년"	,columnGroupText: "4학년"	,headerColspan: true},
		  	{id: "gunsaJeomsu"		,name: "군사지식/<br>규정평가"					,field: "gunsaJeomsu"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "bigo"				,name: "비고"								,field: "bigo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text}
	  	];

		// instantiate SlickGrid and SlickDataView
		commissionedGradeMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		commissionedGradeMng.grid01 = new Slick.Grid("#commissionedGradeMng-myGrid01", commissionedGradeMng.dataView01, commissionedGradeMng.columns01, commissionedGradeMng.options01);
		commissionedGradeMng.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));

		commissionedGradeMng.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#commissionedGradeMng-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		commissionedGradeMng.grid01.registerPlugin(commissionedGradeMng.resizer01);
		
	  	// 페이징 처리
	    commissionedGradeMng.pagination01 = new tui.Pagination('#commissionedGradeMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    commissionedGradeMng.dataView01.setPagingOptions({ pageSize: 20 });
	    commissionedGradeMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			commissionedGradeMng.grid01.getEditController().commitCurrentEdit();
			commissionedGradeMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			commissionedGradeMng.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#commissionedGradeMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (commissionedGradeMng.createHeaderRow01) commissionedGradeMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		commissionedGradeMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			commissionedGradeMng.grid01.updateRowCount();
			commissionedGradeMng.grid01.render();
			
			// 총 건수 표시
			$('#commissionedGradeMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			commissionedGradeMng.pagination01.reset(args.itemCount);
		});
		
		commissionedGradeMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			commissionedGradeMng.grid01.invalidateRows(args.rows);
			commissionedGradeMng.grid01.render();
		});
		
		commissionedGradeMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    commissionedGradeMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			commissionedGradeMng.pagination01.movePageTo(1);
		});

		commissionedGradeMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = commissionedGradeMng.pagination01.getCurrentPage();
			var activeRow = commissionedGradeMng.grid01.activeRow + (commissionedGradeMng.pagination01._options.itemsPerPage * (commissionedGradeMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") commissionedGradeMng.dataView01.items[activeRow].stat = "U";
			
		});
		
		// 헤더 grouping 관련 다시 그리기
		commissionedGradeMng.grid01.onRendered.subscribe(function (e, args) {
			commissionedGradeMng.createHeaderRow01();
		});

	},
	
	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#commissionedGradeMng').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#commissionedGradeMng").find("#s_sagwanNo").val($('#commissionedGradeMng').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#commissionedGradeMng').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#commissionedGradeMng').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/commissioned/gradeMng/selectImgwanList.do",
				data : {
					s_year			: $('#commissionedGradeMng').find("#s_year").val(),
					s_gwajeongGb	: $('#commissionedGradeMng').find("#s_gwajeongGb").val(),
					s_jeoeYn		: $('#commissionedGradeMng').find("#s_jeoeYn").val(),
					s_gwonyeokGb	: $('#commissionedGradeMng').find("#s_gwonyeokGb").val(),
					s_hakgundanCd	: $('#commissionedGradeMng').find("#s_hakgundanCd").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : commissionedGradeMng.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		commissionedGradeMng.initGrid01();
		
		commissionedGradeMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < commissionedGradeMng.data01.length; i++){
			commissionedGradeMng.data01[i].stat 	= "R";
			commissionedGradeMng.data01[i].id 	= "id_" + i;
			commissionedGradeMng.data01[i].no 	= i + 1;
			commissionedGradeMng.data01[i].sort 	= (commissionedGradeMng.data01[i].sort) ? commissionedGradeMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		commissionedGradeMng.dataView01.beginUpdate();
		commissionedGradeMng.dataView01.setItems(commissionedGradeMng.data01);
		commissionedGradeMng.dataView01.endUpdate();
		
		commissionedGradeMng.grid01.setFocus();
		commissionedGradeMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		commissionedGradeMng.grid01.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (commissionedGradeMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
						
			exportExcelForGrid("임관성적 리스트", commissionedGradeMng.grid01.getColumns(), commissionedGradeMng.dataView01.getItems(), commissionedGradeMng.menuInfo);
		
		}
	},
}
</script>