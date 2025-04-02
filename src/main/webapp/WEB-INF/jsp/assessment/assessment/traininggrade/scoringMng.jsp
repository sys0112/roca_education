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

<!-- 과정별 시간 편성 및 배점 복사 모달 -->

<!--
	B.GWAMOK_CD is null then '+' else '*' end as GWAMOK_STAT
-->

<!-- jsp:include page="./popup/copyCurriculumPopup.jsp" / -->

<div class="page-content" id="traininggradeScoringMng" style="padding: 10px 3px 3px 3px">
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
<!-- 				<div class="col-sm-auto"> -->
<!-- 					<input type="text" class="form-control form-control-sm" placeholder="작성부서 입력" name="s_jakseongBuseoCd" id="s_jakseongBuseoCd" title="작성부서명 입력" /> -->
<!-- 				</div> -->
				<div class="col-sm-auto">
				
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm" name="s_year" id="s_year" title="연도 입력" />
					<input type="hidden" name="s_gwamokYuhyeong" id="s_gwamokYuhyeong" value="02">	
				</div>
				<div class="col-sm-3">
					<select type="text" class="form-control form-control-sm" placeholder="과정구분" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분" ></select> 
				</div>
				<div class="col-sm-3">
					<select type="text" class="form-control form-control-sm" placeholder="훈련명" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명" ></select> 
				</div>
				<div class="col-sm-auto">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i>조회</button>									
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
					<div class="ms-1">평가과목 </div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
							
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>				
						
				</div>
			</div>
			
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="traininggradeScoringMng-myContainer01">
					<div id="traininggradeScoringMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="traininggradeScoringMng-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>		
	

	
</div>

<script>
/* jshint esversion : 6 */
//==================================================
// DOMContentLoaded
//==================================================
$(document).ready(function() {
	//---------------------------------------------------
	mgr = traininggradeScoringMng;
	// 메뉴정보 설정
	//---------------------------------------------------
	traininggradeScoringMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// input 포맷 설정
	//---------------------------------------------------
	setInputFormat();

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	traininggradeScoringMng.initBase();
	traininggradeScoringMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	

	$('#traininggradeScoringMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#traininggradeScoringMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
	        ,s_year      : $('#traininggradeScoringMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#traininggradeScoringMng').find("#s_gwajeongGb").val()
		});
	});
	
	$('#traininggradeScoringMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#traininggradeScoringMng').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#traininggradeScoringMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#traininggradeScoringMng').find("#s_gwajeongGb").val()
			});
  		}
	}); 	

	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------

	// 타이틀 조회
	$("#traininggradeScoringMng").find("#btnSelect01").on("click", function() {
		traininggradeScoringMng.select01();
	});
	
	// 조회
	$("#traininggradeScoringMng").find("#btnSave01").on("click", function() {
		traininggradeScoringMng.btnSave01();
	});

	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	// traininggradeScoringMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var traininggradeScoringMng = {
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

	gwajeongGb : null,
	snd : {},
	List1 : {
        GWAMOK_JEOKYONG_YN: '', // 'Y' 또는 'N' 
        GWAMOK_CD: '',          // 과목 코드
        BAEJEOM: null,          // DOM 요소로 가정
        BIGO: null,             // DOM 요소로 가정
        BTN_IN: null            // DOM 요소로 가정		
	},
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = traininggradeScoringMng.grid01.getHeader();
	    var headerColumnWidthDiff = traininggradeScoringMng.grid01.getHeaderColumnWidthDiff();
	    const columns = traininggradeScoringMng.grid01.getColumns();

		var preHeaderPanelElm = traininggradeScoringMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${traininggradeScoringMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#traininggradeScoringMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#traininggradeScoringMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ traininggradeScoringMng.grid01.getHeaderColumn(m.id).id).position().left};
		        	mergeStartInfo.push(info);
		        }
		        
		        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
		        	var mergeCol = headerElm.cloneNode(true);
		        	mergeCol.id = m.id + "_colspan";
		        	mergeCol.classList.remove("slick-group-header-span");
		        	mergeCol.style.position = "absolute";
		        	mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
		        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
		        	header.appendChild(mergeCol);
		        }
		        
		        if (m.headerColspan) {
		        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
		        	$("#"+ traininggradeScoringMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ traininggradeScoringMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},

	
	initBase : function() {
		
		//traininggradeScoringMng.s_gwamok_yuhyeong = '02';		
		
		var List1 = traininggradeScoringMng.List1;
		
	    // List1의 GWAMOK_JEOKYONG_YN 값에 따라 조건문 실행
	    if (List1.GWAMOK_JEOKYONG_YN === 'Y') {
	        //enable List1.BAEJEOM 
	        //enable List1.BIGO
	        console.log("enable : List1.BAEJEOM");
	        console.log("enable : List1.BIGO");	        

	        // GWAMOK_CD가 '00033' 또는 '00036'인지 확인
	        if (List1.GWAMOK_CD === '00033' || List1.GWAMOK_CD === '00036') {
	            // BTN_IN 활성화
	            //List1.BTN_IN.disabled = false;
		        console.log("enable : List1.BTN_IN");
	        } else {
	            // BTN_IN 비활성화
	            //List1.BTN_IN.disabled = true;
		        console.log("disable : List1.BTN_IN");
	        }
	    } else {
	        // GWAMOK_JEOKYONG_YN이 'Y'가 아닌 경우
	        //List1.BAEJEOM.disabled = true;
	        //List1.BIGO.disabled = true;
	        //List1.BTN_IN.disabled = true;
	        console.log("disable : List1.BAEJEOM");
	        console.log("disable : List1.BIGO");
	        console.log("disable : List1.BTN_IN");
	    }
	},
	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		traininggradeScoringMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (traininggradeScoringMng.dataView01) traininggradeScoringMng.dataView01.destroy();
		if (traininggradeScoringMng.grid01) traininggradeScoringMng.grid01.destroy();

		traininggradeScoringMng.columns01 = [
		  	{id: "no"				,name: "SEQ."		,field: "no"			,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwamokYuhyeongNm"	,name: "과목유형"	,field: "gwamokYuhyeongNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "gwamokGbNm"		,name: "과목구분"	,field: "gwamokGbNm"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "gwamokCd"			,name: "과목코드"	,field: "gwamokCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "gwamokNm"			,name: "과목명"		,field: "gwamokNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "gwamokJeokyongYn"	,name: "평가적용"	,field: "gwamokJeokyongYn"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "baejeom"			,name: "평가배점"	,field: "baejeom"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "BTN_IN"			,name: "세부등록"	,field: "BTN_IN"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "bigo"				,name: "비고"		,field: "bigo"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "chasu"			,name: ""			,field: "chasu"			,minWidth: 0	,hidden: true	,resizable: true	,sortable: false	,editor: Slick.Editors.Text	},
		];

		
		traininggradeScoringMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		traininggradeScoringMng.grid01 = new Slick.Grid("#traininggradeScoringMng-myGrid01", traininggradeScoringMng.dataView01, traininggradeScoringMng.columns01, traininggradeScoringMng.options01);
		
		traininggradeScoringMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		traininggradeScoringMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#traininggradeScoringMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		traininggradeScoringMng.grid01.registerPlugin(traininggradeScoringMng.resizer01);
	  	
	  	// 페이징 처리
	    traininggradeScoringMng.pagination01 = new tui.Pagination('#traininggradeScoringMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    traininggradeScoringMng.dataView01.setPagingOptions({ pageSize: 20 });
	    traininggradeScoringMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			traininggradeScoringMng.grid01.getEditController().commitCurrentEdit();
			traininggradeScoringMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    //$('#traininggradeScoringMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (traininggradeScoringMng.createHeaderRow01) traininggradeScoringMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		traininggradeScoringMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			traininggradeScoringMng.grid01.updateRowCount();
			traininggradeScoringMng.grid01.render();
			
			// 총 건수 표시
			//$('#traininggradeScoringMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			traininggradeScoringMng.pagination01.reset(args.itemCount);
		});
		
		traininggradeScoringMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			traininggradeScoringMng.grid01.invalidateRows(args.rows);
			traininggradeScoringMng.grid01.render();
		});
		
		traininggradeScoringMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    traininggradeScoringMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			traininggradeScoringMng.pagination01.movePageTo(1);
		});

		traininggradeScoringMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = traininggradeScoringMng.pagination01.getCurrentPage();
			var activeRow = traininggradeScoringMng.grid01.activeRow + (traininggradeScoringMng.pagination01._options.itemsPerPage * (traininggradeScoringMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") traininggradeScoringMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		traininggradeScoringMng.grid01.onRendered.subscribe(function (e, args) {
			traininggradeScoringMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		traininggradeScoringMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				traininggradeScoringMng.grid01.getEditController().commitCurrentEdit();
				var item = traininggradeScoringMng.dataView01.getItem(args.row);
				
				// 과목 검색 실행
				if (args.cell == 5) traininggradeScoringMng.searchSubject01(item);
			}
		});
		
		// 클릭 이벤트 처리
		traininggradeScoringMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			traininggradeScoringMng.grid01.getEditController().commitCurrentEdit();

			var item = traininggradeScoringMng.dataView01.getItem(args.row);
			
			//console.log("choice : ", item);
			traininggradeScoringMng.choiceRow = item;
	    	    	
			// 신규(C) 아니면 return
			if (item.stat != "C") return;

			// 과목검색 버튼
	    	if (args.cell == 6) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		traininggradeScoringMng.searchSubject01(item, "all");
			  	}
	    	}
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		traininggradeScoringMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = traininggradeScoringMng.dataView01.getItem(args.row);
    	
	    	if (item.stat != "C") {
	    		if (args.column.field == "gwamokYuhyeongNm") return false;	// 과목유형
	    		if (args.column.field == "gwamokGbNm") return false;		// 과목구분
	    		if (args.column.field == "gwamokCd") return false;	// 과목코드
	    		if (args.column.field == "gwamokNm") return false;	// 과목명
	    	}
		});
		
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	checkResult : function(result) {
		
	    // result가 null/undefined인지 확인
	    if (!result) {
	        console.warn("checkResultSuccess: result가 null 또는 undefined입니다.");
	        return rtStat;
	    }
	
	    // 1. resultCode가 있는 경우 (예: "1" = 성공)
	    if ('resultCode' in result) {
	        if (result.resultCode === "1" || result.resultCode === 1) {
	            console.log("checkResultSuccess: resultCode로 성공 확인", result.resultCode);
	            return true;
	        }
	        console.log("checkResultSuccess: resultCode로 실패 확인", result.resultCode);
	        return false;
	    }
	
	    // 2. resultList가 있는 경우 (배열이고 길이 > 0)
	    if ('resultList' in result) {
	        if (Array.isArray(result.resultList) && result.resultList.length > 0) {
	            console.log("checkResultSuccess: resultList로 성공 확인", result.resultList);
	            return true;
	        }
	        console.log("checkResultSuccess: resultList가 비어 있거나 유효하지 않음", result.resultList);
	        return false;
	    }
	
	    // 3. affectedRows 또는 count가 있는 경우 (0보다 크면 성공)
	    if ('affectedRows' in result || 'count' in result) {
	        const count = result.affectedRows || result.count;
	        if (typeof count === 'number' && count > 0) {
	            console.log("checkResultSuccess: affectedRows/count로 성공 확인", count);
	            return true;
	        }
	        console.log("checkResultSuccess: affectedRows/count가 0 또는 유효하지 않음", count);
	        return false;
	    }
	
	    // 4. 기본적으로 success 플래그가 있는 경우
	    if ('success' in result) {
	        if (result.success === true || result.success === "true") {
	            console.log("checkResultSuccess: success 플래그로 성공 확인", result.success);
	            return true;
	        }
	        console.log("checkResultSuccess: success 플래그로 실패 확인", result.success);
	        return false;
	    }
	
	    // 모든 조건에 해당하지 않으면 실패로 간주
	    console.warn("checkResultSuccess: 성공 여부를 판단할 수 있는 필드가 없음", result);
	    return false;
	},	
	fc : async function(a_url, a_data, a_func) { 
		try {				
			var result = await $.ajax({
				url : contextRoot + a_url,
				data : a_data,
				type : "post",
				dataType : "json"
			});
			
			if( mgr.checkResult(result) ) {
				a_func(result);
			}
	    } catch (error) {
	        console.error("fc.error : ", error);
	    }	
	},
	select01 : async function() {

		var sndMap = traininggradeScoringMng.snd ;

		sndMap.s_year 			= $("#traininggradeScoringMng").find("#s_year").val();
		sndMap.s_gwajeongGb 	= $("#traininggradeScoringMng").find("#s_gwajeongGb").val();
		sndMap.s_hunryeonChasu 	= $("#traininggradeScoringMng").find("#s_hunryeonChasu").val();
		sndMap.s_gwamokYuhyeong = $("#traininggradeScoringMng").find("#s_gwamokYuhyeong").val();

		var rv = mgr.fc("/assessment/assessment/traininggrade/selectScoringMngTitle.do", sndMap, mgr.makeGrid01);
	},	

	makeGrid01 : function(rv) {
		// 그리드 초기화
		traininggradeScoringMng.initGrid01();
		
		traininggradeScoringMng.data01 = rv.resultList;
		
//		console.log("selectListCallback01 : ", resultList);
		
		// stat, id, No. 설정
		for (var i = 0; i < traininggradeScoringMng.data01.length; i++){
			traininggradeScoringMng.data01[i].stat 	= "R";
			traininggradeScoringMng.data01[i].id 	= "id_" + i;
			traininggradeScoringMng.data01[i].no 	= i + 1;
			traininggradeScoringMng.data01[i].sort 	= (traininggradeScoringMng.data01[i].sort) ? traininggradeScoringMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			traininggradeScoringMng.data01[i].btnSearchGwamok= "검색";		// 버튼의 텍스트로 사용할 문구 설정

		}
		traininggradeScoringMng.dataView01.beginUpdate();
		traininggradeScoringMng.dataView01.setItems(traininggradeScoringMng.data01);
		traininggradeScoringMng.dataView01.endUpdate();
		
		traininggradeScoringMng.grid01.setFocus();
		traininggradeScoringMng.grid01.invalidate();
	},

	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	btnSave01 : function() {
		
		
		/*
		리스트중 			   and GWAMOK_CD in ('00056', '00039')
		   and GWAMOK_JEOKYONG_YN = 'Y'
		   
		if (V_CNT = 2){
		MsgBox ERROR, '체력검정이 중복되었습니다.';
		return False;
	}
		
		*/

		var items = traininggradeScoringMng.grid01.data.items;
		
		var overCnt = 0; 
		
		for (var i = 0; i < items.length; i++) {

			var it = items[i];
			
			console.log("item : ", items[i]);
			if( it.gwamokCd == "00056" or it.gwamokCd == "00039") {
				if( it.gwamokJeokyongYn == 'Y') {
					overCnt++;
				}
			}
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				traininggradeScoringMng.pagination01.movePageTo(activePage);

				
				// 과정구분
				if (items[i].gwajeongGb == null || items[i].gwajeongGb == 0) {
					warningModal.show("확인", "훈련명을 선택 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					traininggradeScoringMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}

			}
		}		
		
		// 변경사항 반영
		
		
		traininggradeScoringMng.grid01.getEditController().commitCurrentEdit();
		// traininggradeScoringMng.choiceRow;		
		var data = [];

		if (!traininggradeScoringMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/traininggrade/saveBasicMng.do",
				data : {"dataList": JSON.stringify(data)},
				success : traininggradeScoringMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveValidateChk : function() {
		
	}
	
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			traininggradeScoringMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = traininggradeScoringMng.grid01.data.items;
		
		for (var i = 0; i < items.length; i++) {
			traininggradeScoringMng.grid01.scrollRowIntoView((items.length - (traininggradeScoringMng.pagination01._options.itemsPerPage * (traininggradeScoringMng.pagination01._getLastPage() - 1))) - 1);
			traininggradeScoringMng.grid01.setActiveCell((traininggradeScoringMng.dataView01.items.length - (traininggradeScoringMng.pagination01._options.itemsPerPage * (traininggradeScoringMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / traininggradeScoringMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % traininggradeScoringMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				traininggradeScoringMng.pagination01.movePageTo(activePage);

				
				// 과정구분
				if (items[i].gwajeongGb == null || items[i].gwajeongGb == 0) {
					warningModal.show("확인", "훈련명을 선택 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					traininggradeScoringMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}
				// 주차
				if (items[i].jucha == null || items[i].jucha == 0) {
					warningModal.show("확인", "주차를 입력 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					traininggradeScoringMng.grid01.setActiveCell(activeRow, 2);
					return false;
				}
				// 시작일자
				if (items[i].startDt == null || items[i].startDt === "") {
					warningModal.show("확인", "시작일자를 입력 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					traininggradeScoringMng.grid01.setActiveCell(activeRow, 3);
					return false;
				}
				// 종료일자
				if (items[i].endDt == null || items[i].endDt === "") {
					warningModal.show("확인", "종료일자를 입력 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					traininggradeScoringMng.grid01.setActiveCell(activeRow, 4);
					return false;
				}
				// 훈육차수
				if (items[i].jipgyeChasu == null || items[i].jipgyeChasu === "") {
					warningModal.show("확인", "훈육차수를 입력 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					traininggradeScoringMng.grid01.setActiveCell(activeRow, 5);
					return false;
				}
				// 차수
				if (items[i].chasu == null || items[i].chasu == 0) {
					warningModal.show("확인", "차수를 입력 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					return false;
				}				
				
				// 입력한 과목코드가 리스트에 존재하는지 확인
				var count = items.reduce((acc, curr) => {
					if (curr["gwajeongGb"] == items[i].gwajeongGb && curr["chasu"] == items[i].chasu &&
						curr["jipgyeChasu"] == items[i].jipgyeChasu && curr["startDt"] == items[i].startDt &&
						curr["endDt"] == items[i].endDt) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 입력된 교육과목입니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						traininggradeScoringMng.grid01.scrollRowIntoView(i);
						traininggradeScoringMng.grid01.setActiveCell(i, 5);
					});
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크 ( 배치 )
	//---------------------------------------------------
	checkValid02 : function(data) {
		var items = traininggradeScoringMng.grid01.data.items;
		
		for (var i = 0; i < items.length; i++) {
			traininggradeScoringMng.grid01.scrollRowIntoView((items.length - (traininggradeScoringMng.pagination01._options.itemsPerPage * (traininggradeScoringMng.pagination01._getLastPage() - 1))) - 1);
			traininggradeScoringMng.grid01.setActiveCell((traininggradeScoringMng.dataView01.items.length - (traininggradeScoringMng.pagination01._options.itemsPerPage * (traininggradeScoringMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / traininggradeScoringMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % traininggradeScoringMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				traininggradeScoringMng.pagination01.movePageTo(activePage);

				
				// 과정구분
				if (items[i].gwajeongGb == null || items[i].gwajeongGb == 0) {
					warningModal.show("확인", "훈련명을 선택 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					traininggradeScoringMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}

				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// 배치작업
	//---------------------------------------------------
	saveCallback05 : function() {
		
		
		var items = traininggradeScoringMng.grid01.data.items;
		
		for (var i = 0; i < items.length; i++) {
			
			
			console.log("item : ", items[i]);
			
			mgr.grid01.scrollRowIntoView((items.length - (traininggradeScoringMng.pagination01._options.itemsPerPage * (traininggradeScoringMng.pagination01._getLastPage() - 1))) - 1);
			mgr.grid01.setActiveCell((traininggradeScoringMng.dataView01.items.length - (traininggradeScoringMng.pagination01._options.itemsPerPage * (traininggradeScoringMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / traininggradeScoringMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % traininggradeScoringMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				traininggradeScoringMng.pagination01.movePageTo(activePage);

				
				// 과정구분
				if (items[i].gwajeongGb == null || items[i].gwajeongGb == 0) {
					warningModal.show("확인", "훈련명을 선택 하십시오.");
					traininggradeScoringMng.grid01.scrollRowIntoView(activeRow);
					traininggradeScoringMng.grid01.setActiveCell(activeRow, 1);
					return false;
				}

			}
		}
		/*
		리스트중 			   and GWAMOK_CD in ('00056', '00039')
		   and GWAMOK_JEOKYONG_YN = 'Y'
		   
		if (V_CNT = 2){
		MsgBox ERROR, '체력검정이 중복되었습니다.';
		return False;
	}
		
		*/
		
		warningModal.show("확인", " saveCallback05.");
		console.log("saveCallback05");
	},
	
	btnBatch01 : function() {
		
		var returnResult = 0;
		traininggradeScoringMng.grid01.getEditController().commitCurrentEdit();
		var item = { ...traininggradeScoringMng.grid01.data.items[0] };
	
		traininggradeScoringMng.nyeondo 		= $("#traininggradeScoringMng").find("#s_year").val();
		traininggradeScoringMng.gwajeongGb 	= $("#traininggradeScoringMng").find("#s_gwajeongGb").val();
		traininggradeScoringMng.chasu 		= $("#traininggradeScoringMng").find("#s_hunryeonChasu").val();
		traininggradeScoringMng.jucha 		= $("#traininggradeScoringMng").find("#s_jucha").val();
		
		setTimeout(function() {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/traininggrade/haveJucha.do",
				data : {
					nyeondo		: $("#traininggradeScoringMng").find("#s_year").val(),
					gwajeongGb	: $("#traininggradeScoringMng").find("#s_gwajeongGb").val(),
					chasu		: $("#traininggradeScoringMng").find("#s_hunryeonChasu").val(),
				},
				success : traininggradeScoringMng.btnBatchCallback10
			};
			ajaxRequest(ajaxOption);
		}, 1);
	},
	
	dWrap : function (callback, ms = 1) {
	    setTimeout(callback, ms);
	},
	
	btnBatchCallback10 : function(responseData, resultList) {
//		console.log("responseData : ", responseData);
		var cnt = responseData.resultCode;
		
//		console.log("gogogo choice comform  : " + cnt)
 		if( cnt > 0 ) { //있는 경우 - 진행할지 여부 확인  - 진행으로 결정한 경우
 			confirmModal.show("삭제확인", "이미 생성된 주차가 있습니다.\n삭제 후 재생성하시겠습니까?");
 		
 			$("#confirmModal").find(".confirm").off("click").on("click", function() {
 				setTimeout(function() { 				
	 				var ajaxOption = {
						url : contextRoot + "/assessment/assessment/traininggrade/deleteInsertBatchMng.do",
						data : {
							nyeondo		: $("#traininggradeScoringMng").find("#s_year").val(),
							gwajeongGb	: $("#traininggradeScoringMng").find("#s_gwajeongGb").val(),
							chasu		: $("#traininggradeScoringMng").find("#s_hunryeonChasu").val(),
							jucha		: $("#traininggradeScoringMng").find("#s_jucha").val(),
						},
						success : traininggradeScoringMng.btnBatchCallback11
					};
					ajaxRequest(ajaxOption);
 				}, 1);
 				
 				//console.log("insertBatchMng.do out");
 			});	 			
 		} else { //없는 경우 진행
 			confirmModal.show("생성확인", "주차를 생성하시겠습니까?");
 			$("#confirmModal").find(".confirm").off("click").on("click", function() {
 				traininggradeScoringMng.dWrap( function() {
	 				var ajaxOption = {
						url : contextRoot + "/assessment/assessment/traininggrade/insertBatchMng.do",
						data : {
							nyeondo		: $("#traininggradeScoringMng").find("#s_year").val(),
							gwajeongGb	: $("#traininggradeScoringMng").find("#s_gwajeongGb").val(),
							chasu		: $("#traininggradeScoringMng").find("#s_hunryeonChasu").val(),
							jucha		: $("#traininggradeScoringMng").find("#s_jucha").val(),							
						},
						success : traininggradeScoringMng.btnBatchCallback12
					};
					ajaxRequest(ajaxOption); 
				});
// 				console.log("deleteInsertBatchMng.do out");
 			});	 			
 		}		
		
	},
	btnBatchCallback11 : function(responseData, resultList) {
		console.log("insertBatchMng 생성. ");
		
        traininggradeScoringMng.selectList01();
	},
	btnBatchCallback12 : function(responseData, resultList) {
		console.log("deleteInsertBatchMng 삭제후 생성. ");
		
        traininggradeScoringMng.selectList01();
	},	
	

	
	
	saveCallback05 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			traininggradeScoringMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},	
	
	
	//---------------------------------------------------
	// 그리드01 : 과목 검색
	//---------------------------------------------------
	searchSubject01 : function(item, all) {
		// 과목 입력값 있으면 과목검색창 조회조건 설정
		if (item.gwamokCd && all != "all") {
			$("#searchSubjectModal").find("#s_name").val(item.gwamokCd);
		}

		// 과목검색 모달 열기
		openModalPopup("searchSubjectModal");
		
		$("#searchSubjectModal").find(".confirm").off("click").on("click", function() {
			if (!searchSubjectModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = traininggradeScoringMng.pagination01._currentPage;
			
			item.gwamokCd = searchSubjectModal.returnItem.gwamokCd;
			item.gwamokNm = searchSubjectModal.returnItem.gwamokNm;
			if (item.stat == "R") item.stat = "U";
			traininggradeScoringMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			traininggradeScoringMng.pagination01.movePageTo(activePage);
			
			closeModalPopup("searchSubjectModal");
		});
	},
	
};
</script>
