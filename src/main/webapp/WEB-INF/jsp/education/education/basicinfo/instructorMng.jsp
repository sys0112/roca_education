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

<div class="page-content" id="educationInstructorMng" style="padding: 0.25rem 3px 3px 3px">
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
					<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm" name="s_year" id="s_year" title="연도 입력" />
				</div>
				<div class="col-sm-auto">
					<select class="form-select form-select-sm" name="s_gwamokGb" id="s_gwamokGb" title="과목구분 선택"></select>
				</div>
				<div class="col-sm-auto">
					<input type="text" class="form-control form-control-sm" placeholder="과목명 입력..." name="s_name" id="s_name" title="과목명 입력" />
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
					<div class="ms-1">훈련년도 / 과목별 주교관 현황</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>									
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="educationInstructorMng-myContainer01">
					<div id="educationInstructorMng-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="educationInstructorMng-pagination01" class="tui-pagination"></div>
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
	// 메뉴정보 설정
	//---------------------------------------------------
	educationInstructorMng.menuInfo = ${menuInfo};

	//---------------------------------------------------
	// 검색조건 Select 설정
	//---------------------------------------------------
	// 과목구분
    $('#educationInstructorMng').find('#s_gwamokGb').setCommonCodeList({
	     daeCd  	 : 'AA010'
	    ,sayongYn 	 : "Y"
	    ,optionLabel : "과목구분 선택"
	});

	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	educationInstructorMng.initGridAll();

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#educationInstructorMng").find("#btnSelect01").on("click", function() {
		educationInstructorMng.selectList01();
	});
	// 저장
	$("#educationInstructorMng").find("#btnSave01").on("click", function() {
		educationInstructorMng.dataSave01();
	});
	// 삭제
	$("#educationInstructorMng").find("#btnDelete01").on("click", function() {
		educationInstructorMng.rowDelete01();
	});
	
	//---------------------------------------------------
	// 화면 오픈시 조회
	//---------------------------------------------------
	//educationInstructorMng.selectList01();
});

//==================================================
// 페이지 인스턴스 변수 설정
//==================================================
var educationInstructorMng = {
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
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = educationInstructorMng.grid01.getHeader();
	    var headerColumnWidthDiff = educationInstructorMng.grid01.getHeaderColumnWidthDiff();
	    const columns = educationInstructorMng.grid01.getColumns();

		var preHeaderPanelElm = educationInstructorMng.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${educationInstructorMng.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#educationInstructorMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#educationInstructorMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ educationInstructorMng.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ educationInstructorMng.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ educationInstructorMng.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		educationInstructorMng.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (educationInstructorMng.dataView01) educationInstructorMng.dataView01.destroy();
		if (educationInstructorMng.grid01) educationInstructorMng.grid01.destroy();

		educationInstructorMng.columns01 = [
		  	{id: "no"				,name: "No."		,field: "no"				,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "gwamokYuhyeongNm"	,name: "과목유형"		,field: "gwamokYuhyeongNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gwamokGbNm"		,name: "과목구분"		,field: "gwamokGbNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gwamokNm"			,name: "과목명"		,field: "gwamokNm"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "userId"			,name: "교관번호"		,field: "userId"			,minWidth: 	80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Text														,columnGroup: "교관"	,columnGroupText: "교관번호"	,headerColspan: true	},
		  	{id: "btnSearchUser"	,name: "검색"			,field: "btnSearchUser"		,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false									,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "교관"	,columnGroupText: "교관번호"	,headerColspan: true	},
		  	{id: "userNm"			,name: "교관명"		,field: "userNm"			,minWidth:  80	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "buseoNm"			,name: "소속"			,field: "buseoNm"			,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "gyegeupNm"		,name: "계급"			,field: "gyegeupNm"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "updateNm"			,name: "최종수정자"	,field: "updateNm"			,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "updateDt"			,name: "최종수정일시"	,field: "updateDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		educationInstructorMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		educationInstructorMng.grid01 = new Slick.Grid("#educationInstructorMng-myGrid01", educationInstructorMng.dataView01, educationInstructorMng.columns01, educationInstructorMng.options01);
		educationInstructorMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		educationInstructorMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#educationInstructorMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		educationInstructorMng.grid01.registerPlugin(educationInstructorMng.resizer01);
	  	
	  	// 페이징 처리
	    educationInstructorMng.pagination01 = new tui.Pagination('#educationInstructorMng-pagination01', {
	        totalItems: 0,
	        itemsPerPage: 20,
	        visiblePages: 10
	    });
	    educationInstructorMng.dataView01.setPagingOptions({ pageSize: 20 });
	    educationInstructorMng.pagination01.on('beforeMove', function(eventData) {
			// 변경사항 반영
			educationInstructorMng.grid01.getEditController().commitCurrentEdit();
			educationInstructorMng.dataView01.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	  	
		// 총 건수 초기화
	    $('#educationInstructorMng').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (educationInstructorMng.createHeaderRow01) educationInstructorMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		educationInstructorMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			educationInstructorMng.grid01.updateRowCount();
			educationInstructorMng.grid01.render();
			
			// 총 건수 표시
			$('#educationInstructorMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			educationInstructorMng.pagination01.reset(args.itemCount);
		});
		
		educationInstructorMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			educationInstructorMng.grid01.invalidateRows(args.rows);
			educationInstructorMng.grid01.render();
		});
		
		educationInstructorMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    educationInstructorMng.dataView01.sort(comparer, args.sortAsc);
		 	// 첫 페이지로 이동
			educationInstructorMng.pagination01.movePageTo(1);
		});

		educationInstructorMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			var activePage = educationInstructorMng.pagination01.getCurrentPage();
			var activeRow = educationInstructorMng.grid01.activeRow + (educationInstructorMng.pagination01._options.itemsPerPage * (educationInstructorMng.pagination01.getCurrentPage() - 1));
			if (args.item.stat == "R") educationInstructorMng.dataView01.items[activeRow].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		educationInstructorMng.grid01.onRendered.subscribe(function (e, args) {
			educationInstructorMng.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		educationInstructorMng.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				educationInstructorMng.grid01.getEditController().commitCurrentEdit();
				var item = educationInstructorMng.dataView01.getItem(args.row);
				
				// 교관검색 실행
				if (args.cell == 4) educationInstructorMng.searchUser01(item);
			}
		});
		
		// 클릭 이벤트 처리
		educationInstructorMng.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			educationInstructorMng.grid01.getEditController().commitCurrentEdit();

			var item = educationInstructorMng.dataView01.getItem(args.row);
	    	    	
			// 교관검색 버튼
	    	if (args.cell == 5) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		educationInstructorMng.searchUser01(item, "all");
			  	}
	    	}
		});

		// 신규(C) 아닌 경우 수정불가 컬럼 처리
		educationInstructorMng.grid01.onBeforeEditCell.subscribe(function (e, args) {
	    	var item = educationInstructorMng.dataView01.getItem(args.row);

	    	if (item.stat != "C") {
	    	}
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/education/basicinfo/instructorMng/selectInstructorList.do",
			data : {
				s_year		: $("#educationInstructorMng").find("#s_year").val(),
				s_gwamokGb	: $("#educationInstructorMng").find("#s_gwamokGb").val(),
				s_name		: $("#educationInstructorMng").find("#s_name").val(),
			},
			success : educationInstructorMng.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		educationInstructorMng.initGrid01();
		
		educationInstructorMng.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationInstructorMng.data01.length; i++){
			educationInstructorMng.data01[i].stat 			= "R";
			educationInstructorMng.data01[i].id 			= "id_" + i;
			educationInstructorMng.data01[i].no 			= i + 1;
			educationInstructorMng.data01[i].sort 			= (educationInstructorMng.data01[i].sort) ? educationInstructorMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			educationInstructorMng.data01[i].nyeondo 		= $("#educationInstructorMng").find("#s_year").val();	// 조회조건의 연도로 설정
			educationInstructorMng.data01[i].btnSearchUser	= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		educationInstructorMng.dataView01.beginUpdate();
		educationInstructorMng.dataView01.setItems(educationInstructorMng.data01);
		educationInstructorMng.dataView01.endUpdate();
		
		educationInstructorMng.grid01.setFocus();
		educationInstructorMng.grid01.invalidate();
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (educationInstructorMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (educationInstructorMng.grid01.activeRow === undefined || educationInstructorMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			educationInstructorMng.grid01.getEditController().commitCurrentEdit();
			
			var activePage = educationInstructorMng.pagination01.getCurrentPage();
			var activeRow = educationInstructorMng.grid01.activeRow + (educationInstructorMng.pagination01._options.itemsPerPage * (educationInstructorMng.pagination01.getCurrentPage() - 1));
			
			// 신규  Row이면 바로 삭제
			if (educationInstructorMng.grid01.data.items[activeRow].stat == "C") {
				educationInstructorMng.dataView01.deleteItem(educationInstructorMng.grid01.data.items[activeRow].id);
				educationInstructorMng.grid01.invalidate();
				educationInstructorMng.pagination01.reset(educationInstructorMng.grid01.data.items.length);
				educationInstructorMng.pagination01.movePageTo(activePage);
				return;
			}
			
			confirmModal.show("삭제확인", "[" + educationInstructorMng.grid01.data.items[activeRow].gwamokNm + "] 과목의 주교관을 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/education/education/basicinfo/instructorMng/deleteInstructor.do",
					data : educationInstructorMng.grid01.data.items[activeRow],
					success : educationInstructorMng.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			educationInstructorMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// Data 저장
	//---------------------------------------------------
	dataSave01 : function() {
		// 변경사항 반영
		educationInstructorMng.grid01.getEditController().commitCurrentEdit();

		var data = [];
		if (!educationInstructorMng.checkValid01(data)) return;
		
		if (data.length == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}

		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/instructorMng/saveInstructor.do",
				data : {"dataList": JSON.stringify(data)},
				success : educationInstructorMng.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			educationInstructorMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValid01 : function(data) {
		var items = educationInstructorMng.grid01.data.items;
		for (var i = 0; i < items.length; i++) {
			educationInstructorMng.grid01.scrollRowIntoView((items.length - (educationInstructorMng.pagination01._options.itemsPerPage * (educationInstructorMng.pagination01._getLastPage() - 1))) - 1);
			educationInstructorMng.grid01.setActiveCell((educationInstructorMng.dataView01.items.length - (educationInstructorMng.pagination01._options.itemsPerPage * (educationInstructorMng.pagination01._getLastPage() - 1))) - 1, 1);

			var activePage = parseInt(i / educationInstructorMng.pagination01._options.itemsPerPage) + 1;
			var activeRow = i % educationInstructorMng.pagination01._options.itemsPerPage;
			
			if (items[i].stat == "C" || items[i].stat == "U") {
				educationInstructorMng.pagination01.movePageTo(activePage);
				
				// 교관번호
				if (items[i].userId == null || items[i].userId.trim() === "" || items[i].userNm == null || items[i].userNm.trim() === "") {
					warningModal.show("확인", "교관번호를 올바르게 입력하십시오.");
					educationInstructorMng.grid01.scrollRowIntoView(activeRow);
					educationInstructorMng.grid01.setActiveCell(activeRow, 4);
					return false;
				}
				data.push(items[i]);
			}
		}
		
		return true;
	},

	//---------------------------------------------------
	// 그리드01 : 교관 검색
	//---------------------------------------------------
	searchUser01 : function(item, all) {
		// 사용자 입력값 있으면 사용자검색창 조회조건 설정
		if (item.userId && all != "all") {
			$("#searchUserModal").find("#s_userNm").val(item.userId);
		}

		// 사용자검색 모달 열기
		openModalPopup("searchUserModal");
		
		$("#searchUserModal").find(".confirm").off("click").on("click", function() {
			if (!searchUserModal.setReturnItem()) return;
			
			// 현재 페이지 변수
			var activePage = educationInstructorMng.pagination01._currentPage;

			item.userId 	= searchUserModal.returnItem.userId;
			item.userNm 	= searchUserModal.returnItem.userNm;
			item.buseoCd 	= searchUserModal.returnItem.buseoCd;
			item.buseoNm 	= searchUserModal.returnItem.buseoNm;
			item.gyegeupCd 	= searchUserModal.returnItem.gyegeupCd;
			item.gyegeupNm 	= searchUserModal.returnItem.gyegeupNm;
			if (item.stat == "R") item.stat = "U";
			educationInstructorMng.dataView01.updateItem(item.id, item);
			
			// 현재 페이지로 이동
			educationInstructorMng.pagination01.movePageTo(activePage);

			closeModalPopup("searchUserModal");
		});
	},
	
};
</script>
