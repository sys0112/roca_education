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

<div class="page-content" id="commissionedPeopleMnged" style="padding: 0.25rem 3px 3px 3px">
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
					<div class="d-flex flex-row align-items-center gap-2 flex-wrap">
						<div class="d-flex gap-2 col-auto">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
							</select>
							<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
						</div>
						<div class="d-flex align-items-center gap-2 col-auto">
							<input type="text" class="form-control form-control-sm" name="s_sagwanNo" id="s_sagwanNo" placeholder="후보생 번호" title="후보생 번호">
							<button type="button" class="btn btn-sm btn-outline-primary" id="s_btnSearchCadet">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_kname" id="s_kname" placeholder="후보생 이름" title="후보생 이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div class="d-flex flex-row align-items-center gap-2 flex-wrap">
					<div class="d-flex gap-2 col-auto">
						<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
						<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
					</div>
					<div class="d-flex align-items-center gap-2 col-auto">
						<select class="form-select form-select-sm" name="s_jeoeYn" id="s_jeoeYn" title="임관대상 선택">
						</select>
						<select class="form-select form-select-sm" name="s_imgwanjagyeok" id="s_imgwanjagyeok" title="임관자격심의 선택">
						</select>
						<select class="form-select form-select-sm" name="s_impyeongRst" id="s_impyeongRst" title="임관종합평가 선택">
						</select>
					</div>
					<!-- <div class="col-auto">
						<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
						<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역구분 선택">
						</select>
					</div>-->
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start gap-2 col-auto">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect01">
					<i class="bx bx-search"></i> 조회
				</button>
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
						<div class="col-sm-auto d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">임관대상자 리스트</div>
						</div>
						<!--  <div class="col-sm-auto">
							<input type="text" class="form-control form-control-sm text-center" name="s_gisu" id="s_gisu" placeholder="대상기수 입력" title="대상기수 입력"
       						step="1" min="1" pattern="\d+" oninput="this.value = this.value.replace(/[^0-9]/g, '')" />
						</div>-->
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCreate01"><i class="bx bx-cogr"></i>대상자생성</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCreate02"><i class="bx bx-check-square"></i>임관성적반영</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCreate03"><i class="bx bx-check-square"></i>임관종합평가 반영</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>																							
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedPeopleMnged-myContainer01">
							<div id="commissionedPeopleMnged-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedPeopleMnged-pagination01" class="tui-pagination"></div>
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
	commissionedPeopleMnged.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#commissionedPeopleMnged').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedPeopleMnged').find('#s_hunryeonChasu').setCommonCodeList({
		    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedPeopleMnged').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedPeopleMnged').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	// 훈련구분
    $('#commissionedPeopleMnged').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#commissionedPeopleMnged').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#commissionedPeopleMnged').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
	// 임관종합평가
	const options01 = [
	  { code: '', name: '임관종합평가 선택' },
	  { code: 'Y', name: '합격' },
	  { code: 'N', name: '불합격' }
	];
	
	const $select01 = $('#commissionedPeopleMnged').find('#s_impyeongRst');
	$select01.empty();
	
	options01.forEach(opt => {
	  $select01.append(new Option(opt.name, opt.code));
	});
	// 임관대상
	const options02 = [
	  { code: '', name: '임관대상 선택' },
	  { code: 'Y', name: '미대상' },
	  { code: 'N', name: '대상' }
	];
	
	const $select02 = $('#commissionedPeopleMnged').find('#s_jeoeYn');
	$select02.empty();
	
	options02.forEach(opt => {
	  $select02.append(new Option(opt.name, opt.code));
	});
	// 권역구분
    $('#commissionedPeopleMnged').find('#s_gwonyeokGb').setCommonCodeList({
	     daeCd       : 'RA010'
    	 ,sayongYn 	 : "Y"
	    ,optionLabel : "전체"
	});
 	// 학군단 셀렉트 박스 설정
    $('#commissionedPeopleMnged').find('#s_hakgundanCd').setCommonCodeList({
        url  : contextRoot + "/assessment/assessment/standard/traineeMng/selectHakgundanList.do"
       ,code : 'hakgundanCd'
       ,name : 'hakgundanNm'
   ,optionLabel : "전체"
   });
	// 임관자격심의
	const options03 = [
	  { code: '', name: '임관자격심의 선택' },
	  { code: 'Y', name: '합격' },
	  { code: 'N', name: '불합격' }
	];
	const $select03 = $('#commissionedPeopleMnged').find('#s_imgwanjagyeok');
	$select03.empty();
	
	options03.forEach(opt => {
	  $select03.append(new Option(opt.name, opt.code));
	});
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedPeopleMnged.gwonyeokGbList = ${gwonyeokGbList};
	commissionedPeopleMnged.gyeolgwaGbList = ${gyeolgwaGbList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedPeopleMnged.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 후보생 input 엔터키
	$('#commissionedPeopleMnged').find("#s_sagwanNo").on("keydown", function(e) {
		// 소속 검색 실행
		if (e.keyCode == 13) commissionedPeopleMnged.searchCadet();
	});
	// 검색조건: 후보생 검색 버튼
	$('#commissionedPeopleMnged').find("#s_btnSearchCadet").on("click", function(e) {
		// 소속 검색 실행
		commissionedPeopleMnged.searchCadet("all");
	});
	// 검색조건: 연도 변경
	$('#commissionedPeopleMnged').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedPeopleMnged').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedPeopleMnged').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedPeopleMnged').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedPeopleMnged').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedPeopleMnged').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedPeopleMnged').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedPeopleMnged').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#commissionedPeopleMnged').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#commissionedPeopleMnged').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#commissionedPeopleMnged').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	
	// 조회
	$('#commissionedPeopleMnged').find("#btnSelect01").on("click", function() {
		commissionedPeopleMnged.selectList01();
	});
	
	// 엑셀
	$('#commissionedPeopleMnged').find("#btnExcel01").on("click", function() {
		commissionedPeopleMnged.excel01();
	});
	// 대상자 생성
	$('#commissionedPeopleMnged').find("#btnCreate01").on("click", function() {
		commissionedPeopleMnged.Create01();
	});
	// 임관성적반영
	$('#commissionedPeopleMnged').find("#btnCreate02").on("click", function() {
		commissionedPeopleMnged.Create02();
	});
	// 임관종합평가 반영
	$('#commissionedPeopleMnged').find("#btnCreate03").on("click", function() {
		commissionedPeopleMnged.Create03();
	});
	// 저장
	$('#commissionedPeopleMnged').find("#btnSave02").on("click", function() {
		commissionedPeopleMnged.dataSave02();
	});
});

//==================================================
//페이지 인스턴스 변수 설정
//==================================================
var commissionedPeopleMnged = {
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
	impyeongRstList : [
	  { code: '', name: '' },
	  { code: 'Y', name: '합격' },
	  { code: 'N', name: '불합격' }
	],
	jeokbuDaesangYnList : [
	  { code: '', name: '' },
	  { code: 'Y', name: '대상' },
	  { code: 'N', name: '비대상' }
	],
	jeokbuRstList : [
	  { code: '', name: '' },
	  { code: 'Y', name: '적합' },
	  { code: 'N', name: '부적합' }
	],
	sinwonRstList : [
	  { code: '', name: '' },
	  { code: 'Y', name: '적합' },
	  { code: 'N', name: '부적합' }
	],
	singeomRstList : [
	  { code: '', name: '' },
	  { code: 'Y', name: '적합' },
	  { code: 'N', name: '부적합' }
	],
	joleopRstList : [
	  { code: '', name: '' },
	  { code: 'Y', name: '적합' },
	  { code: 'N', name: '부적합' }
	],
	gyeolgwaGbList : [
	  { code: '', name: '' },
	  { code: 'Y', name: '적합' },
	  { code: 'N', name: '부적합' }
	],
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = commissionedPeopleMnged.grid01.getHeader();
	    var headerColumnWidthDiff = commissionedPeopleMnged.grid01.getHeaderColumnWidthDiff();
	    const columns = commissionedPeopleMnged.grid01.getColumns();

		var preHeaderPanelElm = commissionedPeopleMnged.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${commissionedPeopleMnged.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#commissionedPeopleMnged").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#commissionedPeopleMnged").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ commissionedPeopleMnged.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ commissionedPeopleMnged.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ commissionedPeopleMnged.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		commissionedPeopleMnged.initGrid01();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (commissionedPeopleMnged.dataView01) commissionedPeopleMnged.dataView01.destroy();
		if (commissionedPeopleMnged.grid01) commissionedPeopleMnged.grid01.destroy();


		commissionedPeopleMnged.columns01 = [
		  	{id: "no"				,name: "No."							,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gyoyugdae"		,name: "교육대"							,field: "gyoyugdae"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jungdae"			,name: "중대"								,field: "jungdae"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gyobeon"			,name: "교번"								,field: "gyobeon"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"								,field: "kname"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "impyeongRst"		,name: "결과"								,field: "impyeongRst"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관종합평가"	,columnGroupText: "임관종합평가"	,headerColspan: true	,formatter: SelectFormatter	,dataSource: commissionedPeopleMnged.impyeongRstList},
		  	{id: "impyeonggwamok"	,name: "불합격과목"						,field: "impyeonggwamok",minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "임관종합평가"	,columnGroupText: "임관종합평가"	,headerColspan: true},
		  	{id: "naebupyeongga"	,name: "내부평가"							,field: "naebupyeongga"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyoyugRst"		,name: "교육위원회결과"						,field: "gyoyugRst"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jeokbuDaesangYn"	,name: "임관적부 심의대상"					,field: "jeokbuDaesangYn",minWidth: 140	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관자격심의"	,columnGroupText: "임관자격심의"	,headerColspan: true	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedPeopleMnged.jeokbuDaesangYnList},
		  	{id: "jeokbuRst"		,name: "임관적부 심의"						,field: "jeokbuRst"		,minWidth:  100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관자격심의"	,columnGroupText: "임관자격심의"	,headerColspan: true	,formatter: SelectFormatter	,dataSource: commissionedPeopleMnged.jeokbuRstList},
		  	{id: "sinwonRst"		,name: "신원조사"							,field: "sinwonRst"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관자격심의"	,columnGroupText: "임관자격심의"	,headerColspan: true	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedPeopleMnged.sinwonRstList},
		  	{id: "singeomRst"		,name: "신체검사"							,field: "singeomRst"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,columnGroup: "임관자격심의"	,columnGroupText: "임관자격심의"	,headerColspan: true	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedPeopleMnged.singeomRstList},
		  	{id: "joleopRst"		,name: "졸업사정"							,field: "joleopRst"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관자격심의"	,columnGroupText: "임관자격심의"	,headerColspan: true	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedPeopleMnged.joleopRstList},
		  	//{id: "jeomsu"			,name: "점수"								,field: "jeomsu"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관성적"		,columnGroupText: "임관성적"	,headerColspan: true},
		  	///{id: "avgJeomsu"		,name: "학급평균"							,field: "avgJeomsu"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관성적"		,columnGroupText: "임관성적"	,headerColspan: true},
		  	//{id: "sunwi"			,name: "서열"								,field: "sunwi"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관성적"		,columnGroupText: "임관성적"	,headerColspan: true},
		  	//{id: "avgInwon"			,name: "총원"								,field: "avgInwon"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "임관성적"		,columnGroupText: "임관성적"	,headerColspan: true},
		  	{id: "gyeolgwaGb"		,name: "최종 임관여부"						,field: "gyeolgwaGb"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false	,formatter: SelectFormatter	,dataSource: commissionedPeopleMnged.gyeolgwaGbList},
		  	{id: "imgwanGyegeup"	,name: "임관계급"							,field: "imgwanGyegeup"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gunbeon"			,name: "군번"								,field: "gunbeon"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "byeonggwaCd"		,name: "병과분류"							,field: "byeonggwaCd"	,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "bigo"				,name: "비고"								,field: "bigo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text}
	  	];

		// instantiate SlickGrid and SlickDataView
		commissionedPeopleMnged.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		commissionedPeopleMnged.grid01 = new Slick.Grid("#commissionedPeopleMnged-myGrid01", commissionedPeopleMnged.dataView01, commissionedPeopleMnged.columns01, commissionedPeopleMnged.options01);
		commissionedPeopleMnged.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));

		commissionedPeopleMnged.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#commissionedPeopleMnged-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		commissionedPeopleMnged.grid01.registerPlugin(commissionedPeopleMnged.resizer01);
		
	  	// 페이징 처리
	    commissionedPeopleMnged.pagination01 = new tui.Pagination('#commissionedPeopleMnged-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10,
	    });
	    commissionedPeopleMnged.dataView01.setPagingOptions({ pageSize: 20 });
	    commissionedPeopleMnged.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			commissionedPeopleMnged.grid01.getEditController().commitCurrentEdit();
			commissionedPeopleMnged.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });

			// 체크박스 행 선택기 사용하는 경우 전체 선택행 선택해제
			commissionedPeopleMnged.grid01.setSelectedRows([]);
	    });
		
		// 총 건수 초기화
	    $('#commissionedPeopleMnged').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (commissionedPeopleMnged.createHeaderRow01) commissionedPeopleMnged.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		commissionedPeopleMnged.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			commissionedPeopleMnged.grid01.updateRowCount();
			commissionedPeopleMnged.grid01.render();
			
			// 총 건수 표시
			$('#commissionedPeopleMnged').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			commissionedPeopleMnged.pagination01.reset(args.itemCount);
		});
		
		commissionedPeopleMnged.dataView01.onRowsChanged.subscribe(function (e, args) {
			commissionedPeopleMnged.grid01.invalidateRows(args.rows);
			commissionedPeopleMnged.grid01.render();
		});
		
		commissionedPeopleMnged.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    commissionedPeopleMnged.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			commissionedPeopleMnged.pagination01.movePageTo(1);
		});

		commissionedPeopleMnged.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = commissionedPeopleMnged.pagination01.getCurrentPage();
			var activeRow = commissionedPeopleMnged.grid01.activeRow + (commissionedPeopleMnged.pagination01._options.itemsPerPage * (commissionedPeopleMnged.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") commissionedPeopleMnged.dataView01.items[activeRow].stat = "U";
			
		});
		
		// 헤더 grouping 관련 다시 그리기
		commissionedPeopleMnged.grid01.onRendered.subscribe(function (e, args) {
			commissionedPeopleMnged.createHeaderRow01();
		});

	},
	
	//---------------------------------------------------
	// 검색조건 : 후보생 검색
	//---------------------------------------------------
	searchCadet : function(all) {
		// 후보생번호 입력값 있으면 후보생 검색창 조회조건 설정
		if ($('#commissionedPeopleMnged').find('#s_sagwanNo').val().trim() != "" && all != "all") {
			$("#commissionedPeopleMnged").find("#s_sagwanNo").val($('#commissionedPeopleMnged').find('#s_sagwanNo').val().trim());
		}

		// 후보생 검색 모달 열기
		openModalPopup("searchCadetModal");
		
		$("#searchCadetModal").find(".confirm").off("click").on("click", function() {
			if (!searchCadetModal.setReturnItem()) return;
			
			$('#commissionedPeopleMnged').find('#s_sagwanNo').val(searchCadetModal.returnItem.sagwanNo);
			$('#commissionedPeopleMnged').find('#s_kname').val(searchCadetModal.returnItem.kname);
			
			closeModalPopup("searchCadetModal");
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/commissioned/peopleMng/selectImgwanList.do",
				data : {
					s_year			: $('#commissionedPeopleMnged').find("#s_year").val(),
					s_gwajeongGb	: $('#commissionedPeopleMnged').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#commissionedPeopleMnged').find("#s_hunryeonChasu").val(),
					s_jeoeYn		: $('#commissionedPeopleMnged').find("#s_jeoeYn").val(),
					//s_gwonyeokGb	: $('#commissionedPeopleMnged').find("#s_gwonyeokGb").val(),
					s_hakgundanCd	: $('#commissionedPeopleMnged').find("#s_hakgundanCd").val(),
					s_impyeongRst	: $('#commissionedPeopleMnged').find("#s_impyeongRst").val(),
					s_jungdaeGb		: $('#commissionedPeopleMnged').find("#s_jungdaeGb").val(),
					adminYn			: "${LoginUserVO.assessmentAdminYn}",
					userId			: "${LoginUserVO.userId}",
				},
				success : commissionedPeopleMnged.selectListCallback01
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		commissionedPeopleMnged.initGrid01();
		
		commissionedPeopleMnged.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < commissionedPeopleMnged.data01.length; i++){
			commissionedPeopleMnged.data01[i].stat 	= "R";
			commissionedPeopleMnged.data01[i].id 	= "id_" + i;
			commissionedPeopleMnged.data01[i].no 	= i + 1;
			commissionedPeopleMnged.data01[i].sort 	= (commissionedPeopleMnged.data01[i].sort) ? commissionedPeopleMnged.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		commissionedPeopleMnged.dataView01.beginUpdate();
		commissionedPeopleMnged.dataView01.setItems(commissionedPeopleMnged.data01);
		commissionedPeopleMnged.dataView01.endUpdate();
		
		commissionedPeopleMnged.grid01.setFocus();
		commissionedPeopleMnged.grid01.invalidate();
		
		// 첫번째 Row 선택
		commissionedPeopleMnged.grid01.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// 대상자 생성
	//--------------------------------------------------- 
	Create01 : async function() {
		// 변경사항 반영
		commissionedPeopleMnged.grid01.getEditController().commitCurrentEdit();
		// 과목명
		if ($('#commissionedPeopleMnged').find("#s_hunryeonChasu").val() == null || $('#commissionedPeopleMnged').find("#s_gisu").val() === "" || $('#commissionedPeopleMnged').find("#s_gisu").val() <= 0) {
			warningModal.show("확인", "대상 기수를 입력하세요.");
			return;
		}
	    try {
	        var result = await $.ajax({
	            url : contextRoot + "/commissioned/commissioned/commissioned/peopleMng/checkImgwan.do",
	            data : {
	                gwajeongGbNm 	: $('#commissionedPeopleMnged').find("#s_gwajeongGb option:checked").text(),
	                s_year       	: $('#commissionedPeopleMnged').find("#s_year").val(),
	                s_gwajeongGb 	: $('#commissionedPeopleMnged').find("#s_gwajeongGb").val(),
	                //s_hunryeonChasu : $('#commissionedPeopleMnged').find("#s_gisu").val(),
	                s_hunryeonChasu	: $('#commissionedPeopleMnged').find("#s_hunryeonChasu").val(),
	                s_jungdaeGb		: $('#commissionedPeopleMnged').find("#s_jungdaeGb").val(),
	            },
	            type : "post",
	            dataType : "json"
	        });

	        await commissionedPeopleMnged.CreateCallback01(result);
	    } catch (error) {
	        console.error("대상자 생성 실패:", error);
	        dangerModal.show("오류", "대상자 생성 중 오류가 발생했습니다.");
	    }
	},
	CreateCallback01 : function(responseData) {
	    var activeRow01 = commissionedPeopleMnged.grid01.activeRow;

	    if (responseData.resultCode == "1") {
	        confirmModal.show("확인", responseData.resultMsg);
	        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
	            e.currentTarget.blur();

	            (async function() {
	                try {
	                    var result = await $.ajax({
	                        url : contextRoot + "/commissioned/commissioned/commissioned/peopleMng/createImgwan.do",
	                        data : {
	                            gwajeongGbNm : $('#commissionedPeopleMnged').find("#s_gwajeongGb option:checked").text(),
	                            s_year       : $('#commissionedPeopleMnged').find("#s_year").val(),
	                            s_gwajeongGb : $('#commissionedPeopleMnged').find("#s_gwajeongGb").val(),
	                            s_jungdaeGb		: $('#commissionedPeopleMnged').find("#s_jungdaeGb").val(),
	                            s_hunryeonChasu	: $('#commissionedPeopleMnged').find("#s_hunryeonChasu").val(),
	                            s_gisu : $('#commissionedPeopleMnged').find("#s_gisu").val(),
	                        },
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await commissionedPeopleMnged.CreateCallback02(result);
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
	            	commissionedPeopleMnged.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	        console.error("대상자 생성 실패:", error);
	        dangerModal.show("오류", "대상자 생성 중 오류가 발생했습니다.");
	    }
	},
	Create02 : async function() {
		// 변경사항 반영
		commissionedPeopleMnged.grid01.getEditController().commitCurrentEdit();
		
	    try {
	        var result = await $.ajax({
	            url : contextRoot + "/commissioned/commissioned/commissioned/peopleMng/checkImgwanseongjeok.do",
	            data : {
	                gwajeongGbNm : $('#commissionedPeopleMnged').find("#s_gwajeongGb option:checked").text(),
	                s_year       : $('#commissionedPeopleMnged').find("#s_year").val(),
	                s_gwajeongGb : $('#commissionedPeopleMnged').find("#s_gwajeongGb").val(),
	                s_jungdaeGb		: $('#commissionedPeopleMnged').find("#s_jungdaeGb").val(),
                    s_hunryeonChasu	: $('#commissionedPeopleMnged').find("#s_hunryeonChasu").val(),
	            },
	            type : "post",
	            dataType : "json"
	        });

	        await commissionedPeopleMnged.CreateCallback03(result);
	    } catch (error) {
	        console.error("임관성적반영 실패:", error);
	        dangerModal.show("오류", "임관성적반영 중 오류가 발생했습니다.");
	    }
	},
	CreateCallback03 : function(responseData) {
	    var activeRow01 = commissionedPeopleMnged.grid01.activeRow;

	    if (responseData.resultCode == "1") {
	        confirmModal.show("확인", responseData.resultMsg);
	        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
	            e.currentTarget.blur();

	            (async function() {
	                try {
	                    var result = await $.ajax({
	                        url : contextRoot + "/commissioned/commissioned/commissioned/peopleMng/createImgwanseongjeok.do",
	                        data : {
	                            gwajeongGbNm : $('#commissionedPeopleMnged').find("#s_gwajeongGb option:checked").text(),
	                            s_year       : $('#commissionedPeopleMnged').find("#s_year").val(),
	                            s_gwajeongGb : $('#commissionedPeopleMnged').find("#s_gwajeongGb").val(),
	                            s_jungdaeGb		: $('#commissionedPeopleMnged').find("#s_jungdaeGb").val(),
	                            s_hunryeonChasu	: $('#commissionedPeopleMnged').find("#s_hunryeonChasu").val(),
	                        },
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await commissionedPeopleMnged.CreateCallback04(result);
	                } catch (error) {
	                    console.error("임관성적반영 실패:", error);
	                    dangerModal.show("오류", "임관성적반영 중 오류가 발생했습니다.");
	                }
	            })(); // 즉시실행 async 함수로 감싸줌
	        });
	    } else {
	        dangerModal.show("확인", responseData.resultMsg);
	    }
	},

	CreateCallback04 : async function(responseData) {
	    try {
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            setTimeout(function() {
	            	commissionedPeopleMnged.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	        console.error("임관성적반영 실패:", error);
	        dangerModal.show("오류", "임관성적반영 중 오류가 발생했습니다.");
	    }
	},
	Create03 : async function() {
		// 변경사항 반영
		commissionedPeopleMnged.grid01.getEditController().commitCurrentEdit();
		
	    try {
	        var result = await $.ajax({
	            url : contextRoot + "/commissioned/commissioned/commissioned/peopleMng/checkImgwanRst.do",
	            data : {
	                gwajeongGbNm : $('#commissionedPeopleMnged').find("#s_gwajeongGb option:checked").text(),
	                s_year       : $('#commissionedPeopleMnged').find("#s_year").val(),
	                s_gwajeongGb : $('#commissionedPeopleMnged').find("#s_gwajeongGb").val(),
	                s_jungdaeGb		: $('#commissionedPeopleMnged').find("#s_jungdaeGb").val(),
                    s_hunryeonChasu	: $('#commissionedPeopleMnged').find("#s_hunryeonChasu").val(),
	            },
	            type : "post",
	            dataType : "json"
	        });

	        await commissionedPeopleMnged.CreateCallback05(result);
	    } catch (error) {
	        console.error("임관성적반영 실패:", error);
	        dangerModal.show("오류", "임관성적반영 중 오류가 발생했습니다.");
	    }
	},
	CreateCallback05 : function(responseData) {
	    var activeRow01 = commissionedPeopleMnged.grid01.activeRow;

	    if (responseData.resultCode == "1") {
	        confirmModal.show("확인", responseData.resultMsg);
	        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
	            e.currentTarget.blur();

	            (async function() {
	                try {
	                    var result = await $.ajax({
	                        url : contextRoot + "/commissioned/commissioned/commissioned/peopleMng/createImgwanRst.do",
	                        data : {
	                            gwajeongGbNm : $('#commissionedPeopleMnged').find("#s_gwajeongGb option:checked").text(),
	                            s_year       : $('#commissionedPeopleMnged').find("#s_year").val(),
	                            s_gwajeongGb : $('#commissionedPeopleMnged').find("#s_gwajeongGb").val(),
	                            s_jungdaeGb		: $('#commissionedPeopleMnged').find("#s_jungdaeGb").val(),
	                            s_hunryeonChasu	: $('#commissionedPeopleMnged').find("#s_hunryeonChasu").val(),
	                        },
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await commissionedPeopleMnged.CreateCallback06(result);
	                } catch (error) {
	                    console.error("임관성적반영 실패:", error);
	                    dangerModal.show("오류", "임관성적반영 중 오류가 발생했습니다.");
	                }
	            })(); // 즉시실행 async 함수로 감싸줌
	        });
	    } else {
	        dangerModal.show("확인", responseData.resultMsg);
	    }
	},

	CreateCallback06 : async function(responseData) {
	    try {
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            setTimeout(function() {
	            	commissionedPeopleMnged.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	        console.error("임관성적반영 실패:", error);
	        dangerModal.show("오류", "임관성적반영 중 오류가 발생했습니다.");
	    }
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave02 : function() {
		// 변경사항 반영
		commissionedPeopleMnged.grid01.getEditController().commitCurrentEdit();
		var items = commissionedPeopleMnged.grid01.data.items;
		
		if (items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		const statCount = items.filter(item => item.stat === 'U').length;
		if (statCount <= 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/commissioned/peopleMng/savePeopleMng.do",
				data : {"dataList": JSON.stringify(items)},
				success : commissionedPeopleMnged.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			commissionedPeopleMnged.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//--------------------------------------------------- 
	// Excel 저장
	//---------------------------------------------------
	excel01 : function() {
		if (commissionedPeopleMnged.grid01.data.items.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
		} else {
						
			exportExcelForGrid("임관대상자 목록", commissionedPeopleMnged.grid01.getColumns(), commissionedPeopleMnged.dataView01.getItems(), commissionedPeopleMnged.menuInfo);
		
		}
	},
}
</script>