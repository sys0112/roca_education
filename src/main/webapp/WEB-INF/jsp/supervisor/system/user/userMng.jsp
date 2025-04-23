<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!-- 비밀번호 변경 모달 -->
<jsp:include page="./popup/changePasswordPopup.jsp" />

<div class="page-content" id="supervisorUserMng" style="padding: 0.25rem 3px 3px 3px">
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
			<div class="row align-items-center mb-1">
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_userGb" id="s_userGb" title="사용자구분 선택" onChange="supervisorUserMng.initGridAll();"></select>
				</div>
				<div class="col-sm-1">
					<input type="text" class="form-control form-control-sm" placeholder="사용자명 입력..." name="s_userNm" id="s_userNm" title="사용자명 입력" onChange="supervisorUserMng.initGridAll();" />
				</div>
				<div class="col-sm-auto">
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm text-center" placeholder="소속 입력..." name="s_buseoCd" id="s_buseoCd" title="소속 입력" onChange="supervisorUserMng.initGridAll();" />
						<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchBuseo" id="s_btnSearchBuseo">검색</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_buseoNm" id="s_buseoNm" disabled />
					</div>
				</div>
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_jaejikGb" id="s_jaejikGb" title="재직상태 선택" onChange="supervisorUserMng.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>									
				</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm-1 d-flex align-items-center">
					<input type="text" class="form-control form-control-sm text-center only-num" placeholder="미접속일" name="s_diffDt" id="s_diffDt" title="미접속일수 입력" onChange="supervisorUserMng.initGridAll();" style="width: 80px;" /> 이상
				</div>
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_gyegeupCd" id="s_gyegeupCd" title="계급 선택" onChange="supervisorUserMng.initGridAll();"></select>
				</div>
				<div class="col-sm-auto">
					<div class="input-group input-group-sm d-flex">
						<input type="text" class="form-control form-control-sm text-center" placeholder="직책 입력..." name="s_jikchaekCd" id="s_jikchaekCd" title="직책 입력" onChange="supervisorUserMng.initGridAll();" />
						<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="s_btnSearchJikchaek" id="s_btnSearchJikchaek">검색</button>
						<input type="text" class="form-control form-control-sm text-center" name="s_jikchaekNm" id="s_jikchaekNm" disabled />
					</div>
				</div>
				<div class="col-sm-1">
					<select class="form-select form-select-sm" name="s_mijeopsok" id="s_mijeopsok" title="접속유무 선택" onChange="supervisorUserMng.initGridAll();">
						<option value="">전체</option>
						<option value="N">미접속자</option>
						<option value="Y">접속자</option>
					</select>
				</div>
				<div class="col-sm-auto d-flex align-items-center gap-3">
					<span>권한취소 : 전출로인한 권한취소</span>
					<span>차단해제 : 휴면계정 해제</span>
				</div>
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">사용자 리스트</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-book-add"></i>신규</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDeleteUserSign"><i class="bx bx-eraser"></i>사인삭제</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnRevoke">권한취소</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnClear">차단해제</button>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="supervisorUserMng-myContainer01">
					<div id="supervisorUserMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="supervisorUserMng-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>		

	<!-- 파일 선택 실행용-->
	<input type="file" name="uploadFile" id="uploadFile" class="d-none" accept=".png,.jpg,.jpeg,.gif,.bmp" onchange="supervisorUserMng.searchFile(this);" />		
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
	supervisorUserMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// 검색조건 selectBox 설정
	//---------------------------------------------------
	// 사용자구분
    $('#supervisorUserMng').find('#s_userGb').setCommonCodeList({
	     daeCd       : 'CS130'
	    ,optionLabel : "사용자구분 선택"
	});
	// 재직상태
    $('#supervisorUserMng').find('#s_jaejikGb').setCommonCodeList({
	     daeCd       : 'CS080'
	    ,optionLabel : "재직상태 선택"
	});
	// 계급
    $('#supervisorUserMng').find('#s_gyegeupCd').setCommonCodeList({
	     daeCd       : 'CS020'
	    ,optionLabel : "계급 선택"
	});

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	supervisorUserMng.userGbList 	= ${userGbList};
	supervisorUserMng.sexCdList 	= ${sexCdList};
	supervisorUserMng.jaejikGbList 	= ${jaejikGbList};
	supervisorUserMng.gyegeupCdList	= ${gyegeupCdList};

	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	supervisorUserMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 소속 input 엔터키
	$('#supervisorUserMng').find("#s_buseoCd").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) supervisorUserMng.searchOrganization();
	});
	// 검색조건: 소속 검색 버튼
	$('#supervisorUserMng').find("#s_btnSearchBuseo").on("click", function(e) {
		// 소속 검색 실행
		supervisorUserMng.searchOrganization();
	});
	// 검색조건: 직책 input 엔터키
	$('#supervisorUserMng').find("#s_jikchaekCd").on("keydown", function(e) {
		// 직책 검색 실행
		if (e.keyCode == 13) supervisorUserMng.searchDuty();
	});
	// 검색조건: 직책 검색 버튼
	$('#supervisorUserMng').find("#s_btnSearchJikchaek").on("click", function(e) {
		// 직책 검색 실행
		supervisorUserMng.searchDuty();
	});

	// 조회
	$("#supervisorUserMng").find("#btnSelect01").on("click", function() {
		supervisorUserMng.selectList01();
	});
	// 엑셀
	$("#supervisorUserMng").find("#btnExcel01").on("click", function() {
		supervisorUserMng.excel01();
	});
	// 신규
	$("#supervisorUserMng").find("#btnAdd01").on("click", function() {
		supervisorUserMng.rowAdd01();
	});
	// 저장
	$("#supervisorUserMng").find("#btnSave01").on("click", function() {
		supervisorUserMng.dataSave01();
	});
	// 삭제
	$("#supervisorUserMng").find("#btnDelete01").on("click", function() {
		supervisorUserMng.rowDelete01();
	});
	// 사인삭제
	$("#supervisorUserMng").find("#btnDeleteUserSign").on("click", function() {
		supervisorUserMng.deleteUserSign();
	});
	// 권한해제
	$("#supervisorUserMng").find("#btnRevoke").on("click", function() {
		supervisorUserMng.revokeUser();
	});
	// 차단해제
	$("#supervisorUserMng").find("#btnClear").on("click", function() {
		supervisorUserMng.clearUser();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//supervisorUserMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var supervisorUserMng = {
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
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 그리드 SelectBox 목록 저장할 변수
	userGbList : [],
	sexCdList : [],
	jaejikGbList : [],
	gyegeupCdList : [],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = supervisorUserMng.grid01.getHeader();
	    var headerColumnWidthDiff = supervisorUserMng.grid01.getHeaderColumnWidthDiff();
	    const columns = supervisorUserMng.grid01.getColumns();

		var preHeaderPanelElm = supervisorUserMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${supervisorUserMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#supervisorUserMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#supervisorUserMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ supervisorUserMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ supervisorUserMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ supervisorUserMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		supervisorUserMng.initGrid01();
		// 헤더 grouping 사용 그리드 헤더 다시 그리기
		supervisorUserMng.createHeaderRow01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (supervisorUserMng.dataView01) supervisorUserMng.dataView01.destroy();
		if (supervisorUserMng.grid01) supervisorUserMng.grid01.destroy();

		supervisorUserMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "userGb"			,name: "사용자구분"	,field: "userGb"			,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorUserMng.userGbList	},
		  	{id: "userId"			,name: "아이디"		,field: "userId"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text		,inputFormat: "engnum"	},
		  	{id: "bimilNo"			,name: "비밀번호"		,field: "bimilNo"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Password	,formatter: Slick.Formatters.Password},
		  	{id: "btnInit"			,name: "초기화"		,field: "btnInit"			,maxWidth: 	65	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch},
		  	{id: "btnChange"		,name: "변경"			,field: "btnChange"			,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch},
		  	{id: "userNm"			,name: "성명"			,field: "userNm"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "sexCd"			,name: "성별"			,field: "sexCd"				,minWidth:  65	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorUserMng.sexCdList	},
		  	{id: "birthDt"			,name: "생년월일"		,field: "birthDt"			,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Flatpickr},
		  	{id: "gunbeon"			,name: "군번"			,field: "gunbeon"			,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "buseoCd"			,name: ""			,field: "buseoCd"			,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "소속"	,columnGroupText: "소속"	,headerColspan: true	},
		  	{id: "btnSearchBuseo"	,name: ""			,field: "btnSearchBuseo"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "소속"	,columnGroupText: "소속"	,headerColspan: true	},
		  	{id: "buseoNm"			,name: ""			,field: "buseoNm"			,minWidth: 120	,cssClass: ""			,resizable: false	,sortable: false																					,columnGroup: "소속"	,columnGroupText: "소속"	,headerColspan: true	},
		  	{id: "jaejikGb"			,name: "재직상태"		,field: "jaejikGb"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorUserMng.jaejikGbList	},
		  	{id: "jikchaekCd"		,name: ""			,field: "jikchaekCd"		,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "직책"	,columnGroupText: "직책"	,headerColspan: true	},
		  	{id: "btnSearchJikchaek",name: ""			,field: "btnSearchJikchaek"	,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "직책"	,columnGroupText: "직책"	,headerColspan: true	},
		  	{id: "jikchaekNm"		,name: ""			,field: "jikchaekNm"		,minWidth: 120	,cssClass: ""			,resizable: false	,sortable: false																					,columnGroup: "직책"	,columnGroupText: "직책"	,headerColspan: true	},
		  	{id: "gyegeupCd"		,name: "계급"			,field: "gyegeupCd"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor			,formatter: SelectFormatter	,dataSource: supervisorUserMng.gyegeupCdList	},
		  	{id: "htel"				,name: "휴대전화"		,field: "htel"				,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "email"			,name: "이메일"		,field: "email"				,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "bigo"				,name: "비고"			,field: "bigo"				,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		  	{id: "userSignFileId"	,name: "사인이미지"	,field: "userSignFileId"	,minWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.Image	},
		  	{id: "btnSearchFile"	,name: "파일선택"		,field: "btnSearchFile"		,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonFileSearch	},
		  	{id: "lastConnDt"		,name: "최종접속일시"	,field: "lastConnDt"		,minWidth: 150	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "diffLastConnDt"	,name: "미접속일수"	,field: "diffLastConnDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		supervisorUserMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		supervisorUserMng.grid01 = new Slick.Grid("#supervisorUserMng-myGrid01", supervisorUserMng.dataView01, supervisorUserMng.columns01, supervisorUserMng.options01);
		supervisorUserMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		supervisorUserMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#supervisorUserMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		supervisorUserMng.grid01.registerPlugin(supervisorUserMng.resizer01);
	  	
	  	// 페이징 처리
	    supervisorUserMng.pagination01 = new tui.Pagination('#supervisorUserMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    supervisorUserMng.dataView01.setPagingOptions({ pageSize: 20 });
	    supervisorUserMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			supervisorUserMng.grid01.getEditController().commitCurrentEdit();
			supervisorUserMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#supervisorUserMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (supervisorUserMng.createHeaderRow01) supervisorUserMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		supervisorUserMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			supervisorUserMng.grid01.updateRowCount();
			supervisorUserMng.grid01.render();
			
			// 총 건수 표시
			$('#supervisorUserMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			supervisorUserMng.pagination01.reset(args.itemCount);
		});
		
		supervisorUserMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			supervisorUserMng.grid01.invalidateRows(args.rows);
			supervisorUserMng.grid01.render();
		});
		
		supervisorUserMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    supervisorUserMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			supervisorUserMng.pagination01.movePageTo(1);
		});

		supervisorUserMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = supervisorUserMng.pagination01.getCurrentPage();
			var activeRow = supervisorUserMng.grid01.activeRow + (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") supervisorUserMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		supervisorUserMng.grid01.onRendered.subscribe(function (e, args) {
			supervisorUserMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		supervisorUserMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				supervisorUserMng.grid01.getEditController().commitCurrentEdit();
				var item = supervisorUserMng.dataView01.getItem(args.row);
				
				// 소속 검색 실행
				if (args.cell == 10) supervisorUserMng.searchOrganization01(item);
				// 직책 검색 실행
				if (args.cell == 14) supervisorUserMng.searchDuty01(item);
			}
		});
		
		// 클릭 이벤트 처리
		supervisorUserMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			supervisorUserMng.grid01.getEditController().commitCurrentEdit();

			var item = supervisorUserMng.dataView01.getItem(args.row);
	    	    	
	    	// 비밀번호 초기화 버튼
	    	if (args.cell == 4) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		supervisorUserMng.initPassword(item);
			  	}
	    	}
	    	// 비밀번호 변경 버튼
	    	if (args.cell == 5) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		supervisorUserMng.changePassword01(item);
			  	}
	    	}
	    	// 소속 검색 버튼
	    	if (args.cell == 11) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		supervisorUserMng.searchOrganization01(item, "all");
			  	}
	    	}
	    	// 직책 검색 버튼
	    	if (args.cell == 15) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		supervisorUserMng.searchDuty01(item, "all");
			  	}
	    	}

	    	// 사인 파일선택 버튼
	    	if (args.cell == 22) {
			  	if (e.getNativeEvent().target.classList.contains("btnFileSearch")) {
					// 파일 선택창 열기
					$("#supervisorUserMng").find("#uploadFile").trigger("click");
			  	}
	    	}
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		supervisorUserMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = supervisorUserMng.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    		if (args.column.field == "userId") return false;	// 아이디
	    		if (args.column.field == "bimilNo") return false;	// 비밀번호
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/supervisor/system/user/userMng/selectUserList.do",
			data : {
				s_userGb	: $("#supervisorUserMng").find("#s_userGb").val(),
				s_userNm	: $("#supervisorUserMng").find("#s_userNm").val(),
				s_buseoCd	: $("#supervisorUserMng").find("#s_buseoCd").val(),
				s_jaejikGb	: $("#supervisorUserMng").find("#s_jaejikGb").val(),
				s_diffDt	: ($("#supervisorUserMng").find("#s_diffDt").val()) ? $("#supervisorUserMng").find("#s_diffDt").val() : 0,
				s_gyegeupCd	: $("#supervisorUserMng").find("#s_gyegeupCd").val(),
				s_jikchaekCd: $("#supervisorUserMng").find("#s_jikchaekCd").val(),
				s_mijeopsok	: $("#supervisorUserMng").find("#s_mijeopsok").val(),
			},
			success : supervisorUserMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		supervisorUserMng.initGrid01();
		
		supervisorUserMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < supervisorUserMng.data01.length; i++){
			supervisorUserMng.data01[i].stat 				= "R";
			supervisorUserMng.data01[i].id 					= "id_" + i;
			supervisorUserMng.data01[i].no 					= i + 1;
			supervisorUserMng.data01[i].sort 				= (supervisorUserMng.data01[i].sort) ? supervisorUserMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			supervisorUserMng.data01[i].btnInit 			= "초기화";	// 버튼의 텍스트로 사용할 문구 설정
			supervisorUserMng.data01[i].btnChange			= "변경";		// 버튼의 텍스트로 사용할 문구 설정
			supervisorUserMng.data01[i].btnSearchBuseo 		= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			supervisorUserMng.data01[i].btnSearchJikchaek	= "검색";		// 버튼의 텍스트로 사용할 문구 설정
			
		}
		supervisorUserMng.dataView01.beginUpdate();
		supervisorUserMng.dataView01.setItems(supervisorUserMng.data01);
		supervisorUserMng.dataView01.endUpdate();
		
		supervisorUserMng.grid01.setFocus();
		supervisorUserMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 변경사항 반영
		supervisorUserMng.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat: "C",
			id: "id_" + (new Date()).getTime(),
			sayongYn			: "Y",
			btnInit				: "초기화",	// 버튼의 텍스트로 사용할 문구 설정
			btnChange			: "변경",		// 버튼의 텍스트로 사용할 문구 설정
			btnSearchBuseo		: "검색",		// 버튼의 텍스트로 사용할 문구 설정
			btnSearchJikchaek	: "검색",		// 버튼의 텍스트로 사용할 문구 설정
		};
		supervisorUserMng.dataView01.beginUpdate();
		supervisorUserMng.dataView01.addItem(item);
		supervisorUserMng.dataView01.endUpdate();
		
		supervisorUserMng.grid01.setFocus();
		supervisorUserMng.grid01.invalidate();
		
		// 마지막 페이지로 이동
		supervisorUserMng.pagination01.reset(supervisorUserMng.dataView01.items.length);
		supervisorUserMng.dataView01.setPagingOptions({ pageNum: supervisorUserMng.pagination01._getLastPage() - 1 });
		supervisorUserMng.pagination01.movePageTo(supervisorUserMng.pagination01._getLastPage());
		supervisorUserMng.grid01.scrollRowIntoView((supervisorUserMng.dataView01.items.length - (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01._getLastPage() - 1))) - 1);
		supervisorUserMng.grid01.setActiveCell((supervisorUserMng.dataView01.items.length - (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01._getLastPage() - 1))) - 1, 1);
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (supervisorUserMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (supervisorUserMng.grid01.activeRow === undefined || supervisorUserMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorUserMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorUserMng.pagination01.getCurrentPage();
			var activeRow = supervisorUserMng.grid01.activeRow + (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (supervisorUserMng.grid01.data.items[activeRow].stat == "C") {
				supervisorUserMng.dataView01.deleteItem(supervisorUserMng.grid01.data.items[activeRow].id);
				supervisorUserMng.grid01.invalidate();
				supervisorUserMng.pagination01.reset(supervisorUserMng.grid01.data.items.length);
				supervisorUserMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + supervisorUserMng.grid01.data.items[activeRow].userNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/user/userMng/deleteUser.do",
					data : supervisorUserMng.grid01.data.items[activeRow],
					success : supervisorUserMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			supervisorUserMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		supervisorUserMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!supervisorUserMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/user/userMng/saveUser.do",
				data : {"dataList": JSON.stringify(data)},
				success : supervisorUserMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorUserMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = supervisorUserMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			supervisorUserMng.grid01.scrollRowIntoView((items.length - (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01._getLastPage() - 1))) - 1);
			supervisorUserMng.grid01.setActiveCell((supervisorUserMng.dataView01.items.length - (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / supervisorUserMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % supervisorUserMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				supervisorUserMng.pagination01.movePageTo(activePage);
				
				// 사용자구분
				if (items[i].userGb == null || items[i].userGb === "") {
					warningModal.show("확인", "사용자구분을 선택 하십시오.");
					supervisorUserMng.grid01.scrollRowIntoView(activeRow);
					supervisorUserMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 아이디
				if (items[i].userId == null || items[i].userId.trim() === "") {
					warningModal.show("확인", "아이디를 입력 하십시오.");
					supervisorUserMng.grid01.scrollRowIntoView(activeRow);
					supervisorUserMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (supervisorUserMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
			exportExcelForGrid("업무리스트", supervisorUserMng.grid01.getColumns(), supervisorUserMng.dataView01.getItems(), supervisorUserMng.menuInfo);
		}
	},

	//---------------------------------------------------
	// 비밀번호 초기화
	//---------------------------------------------------
	initPassword : function(item) {
		confirmModal.show("비밀번호 초기화 확인", "[" + item.userNm + "] 비밀번호를 초기화 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/supervisor/system/user/userMng/initPassword.do",
				data : item,
				success : supervisorUserMng.initPasswordCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	initPasswordCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 권한해제
	//---------------------------------------------------
	revokeUser : function() {
		if (supervisorUserMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "권한해제할 사용자가 없습니다.");
		} else if (supervisorUserMng.grid01.activeRow === undefined || supervisorUserMng.grid01.activeRow === null) {
			warningModal.show("확인", "대상자를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorUserMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorUserMng.pagination01.getCurrentPage();
			var activeRow = supervisorUserMng.grid01.activeRow + (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01.getCurrentPage() - 1));
			
			confirmModal.show("권한취소 확인", "[" + supervisorUserMng.grid01.data.items[activeRow].userNm + "] 모든 권한을 취소하시겠습니까?\n권한취소 후 복구 불가능합니다!!");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/user/userMng/revokeUser.do",
					data : supervisorUserMng.grid01.data.items[activeRow],
					success : supervisorUserMng.revokeUserCallback
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	revokeUserCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorUserMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 차단해제
	//---------------------------------------------------
	clearUser : function() {
		if (supervisorUserMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "차단해제할 사용자가 없습니다.");
		} else if (supervisorUserMng.grid01.activeRow === undefined || supervisorUserMng.grid01.activeRow === null) {
			warningModal.show("확인", "대상자를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorUserMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorUserMng.pagination01.getCurrentPage();
			var activeRow = supervisorUserMng.grid01.activeRow + (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01.getCurrentPage() - 1));
			
			confirmModal.show("차단해제 확인", "[" + supervisorUserMng.grid01.data.items[activeRow].userNm + "] 휴면계정 해제하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/user/userMng/clearUser.do",
					data : supervisorUserMng.grid01.data.items[activeRow],
					success : supervisorUserMng.clearUserCallback
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	clearUserCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

	//---------------------------------------------------
	// 검색조건 : 소속 검색
	//---------------------------------------------------
	searchOrganization : function() {
		// 소속 입력값 있으면 부서검색창 조회조건 설정
		if ($('#supervisorUserMng').find('#s_buseoCd').val().trim() != "") {
			$("#searchOrganizationModal").find("#s_buseoNm").val($('#supervisorUserMng').find('#s_buseoCd').val().trim());
		}

		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			$('#supervisorUserMng').find('#s_buseoCd').val(searchOrganizationModal.returnItem.buseoCd);
			$('#supervisorUserMng').find('#s_buseoNm').val(searchOrganizationModal.returnItem.buseoNm);
			
			closeModalPopup("searchOrganizationModal");
		});
	},

	//---------------------------------------------------
	// 검색조건 : 직책 검색
	//---------------------------------------------------
	searchDuty : function() {
		// 직책 입력값 있으면 직책검색창 조회조건 설정
		if ($('#supervisorUserMng').find('#s_jikchaekCd').val().trim() != "") {
			$("#searchDutyModal").find("#s_dutyNm").val($('#supervisorUserMng').find('#s_jikchaekCd').val().trim());
		}

		// 직책검색 모달 열기
		openModalPopup("searchDutyModal");
		
		$("#searchDutyModal").find(".confirm").off("click").on("click", function() {
			if (!searchDutyModal.setReturnItem()) return;
			
			$('#supervisorUserMng').find('#s_jikchaekCd').val(searchDutyModal.returnItem.dutyCd);
			$('#supervisorUserMng').find('#s_jikchaekNm').val(searchDutyModal.returnItem.dutyNm);
			
			closeModalPopup("searchDutyModal");
		});
	},
	
	//---------------------------------------------------
	// 그리드01 : 소속 검색
	//---------------------------------------------------
	searchOrganization01 : function(item, all) {
		// 소속 입력값 있으면 부서검색창 조회조건 설정
		if (item.buseoCd && all != "all") {
			$("#searchOrganizationModal").find("#s_buseoNm").val(item.buseoCd);
		}

		// 부서검색 모달 열기
		openModalPopup("searchOrganizationModal");
		
		$("#searchOrganizationModal").find(".confirm").off("click").on("click", function() {
			if (!searchOrganizationModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = supervisorUserMng.pagination01._currentPage;
			
			item.buseoCd = searchOrganizationModal.returnItem.buseoCd;
			item.buseoNm = searchOrganizationModal.returnItem.buseoNm;
			if (item.stat == "R") item.stat = "U";
			supervisorUserMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			supervisorUserMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchOrganizationModal");
		});
	},
	
	//---------------------------------------------------
	// 그리드01 : 직책 검색
	//---------------------------------------------------
	searchDuty01 : function(item, all) {
		// 직책 입력값 있으면 직책검색창 조회조건 설정
		if (item.jikchaekCd && all != "all") {
			$("#searchDutyModal").find("#s_dutyNm").val(item.jikchaekCd);
		}

		// 직책검색 모달 열기
		openModalPopup("searchDutyModal");
		
		$("#searchDutyModal").find(".confirm").off("click").on("click", function() {
			if (!searchDutyModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = supervisorUserMng.pagination01._currentPage;
			
			item.jikchaekCd = searchDutyModal.returnItem.dutyCd;
			item.jikchaekNm = searchDutyModal.returnItem.dutyNm;
			if (item.stat == "R") item.stat = "U";
			supervisorUserMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			supervisorUserMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchDutyModal");
		});
	},

	//---------------------------------------------------
	// 그리드01 : 비밀번호 변경
	//---------------------------------------------------
	changePassword01 : function(item) {
		// 파라미터 설정
		changePasswordModal.paramItem = item;

		// 비밀번호 변경 모달 열기
		openModalPopup("changePasswordModal");
	},

	//---------------------------------------------------
	// 파일선택 버튼
	//---------------------------------------------------
	searchFile : function(obj) {
		var item = supervisorUserMng.dataView01.getItem(supervisorUserMng.grid01.activeRow);
		var cell = supervisorUserMng.grid01.activeCell;
		var regexp = new RegExp("(.*?)\.(png|jpg|jpeg|gif|bmp$)");
		var maxSize = 1048576; // 1MB
		
		var formData = new FormData();
		var jsonData = { fileId: "" };
		var inputFile = $("#supervisorUserMng").find("#uploadFile");
		var files = inputFile[0].files;
		
		if (files.length == 0) return;
		
		// 확장자, 사이즈 검사
		if(!regexp.test(files[0].name)){
			warningModal.show("확인", "해당 종류의 파일은 업로드할 수 없습니다.");
			return;
		}
		if(files[0].size > maxSize){
			warningModal.show("확인", "파일 용량이 1MB를 초과하였습니다.");
			return;
		}
		
		formData.append("file", files[0]);
		formData.append("jsonData", new Blob([JSON.stringify(jsonData)], {type: "application/json"}));
		
		$.ajax({
			url : contextRoot + "/supervisor/system/user/userMng/uploadFile.do",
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

				// 현재 페이지 변수
				var activePage = supervisorUserMng.pagination01._currentPage;

				// 사인 파일찾기
				if (cell == 22) item.userSignFileId = responseData.fileId;

				if (item.stat == "R") item.stat = "U";
				supervisorUserMng.dataView01.updateItem(item.id, item);
				
				// 현재 페이지로 이동
				supervisorUserMng.pagination01.movePageTo(activePage);
			}
		});
	},

	//---------------------------------------------------
	// 사인파일 삭제
	//---------------------------------------------------
	deleteUserSign : function() {
		if (supervisorUserMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "사인 미미지 삭제할 사용자가 없습니다.");
		} else if (supervisorUserMng.grid01.activeRow === undefined || supervisorUserMng.grid01.activeRow === null) {
			warningModal.show("확인", "대상자를 선택하십시오.");
		} else {
			// 변경사항 반영
			supervisorUserMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = supervisorUserMng.pagination01.getCurrentPage();
			var activeRow = supervisorUserMng.grid01.activeRow + (supervisorUserMng.pagination01._options.itemsPerPage * (supervisorUserMng.pagination01.getCurrentPage() - 1));
			
			confirmModal.show("사인삭제 확인", "[" + supervisorUserMng.grid01.data.items[activeRow].userNm + "] 사인 이미지 삭제하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/supervisor/system/user/userMng/deleteUserSign.do",
					data : supervisorUserMng.grid01.data.items[activeRow],
					success : supervisorUserMng.deleteUserSignCallback
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteUserSignCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			supervisorUserMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},

};
</script>
