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

<div class="page-content" id="commissionedPlanMng" style="padding: 0.25rem 3px 3px 3px">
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
							<div class="ms-1">임관종합평가 계획</div>
						</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12 d-flex" id="commissionedPlanMng-myContainer01">
							<div id="commissionedPlanMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd02"><i class="bx bx-book-add"></i>신규</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave02"><i class="bx bx-save"></i>저장</button>									
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete02"><i class="bx bx-eraser"></i>삭제</button>									
						</div>
					</div>
					<!-- 그리드와 동기화할 폼 영역 -->
					<div class="row align-items-center" id="detailArea">
						<form class="col-sm-12" name="detailForm" id="detailForm">
							<input type="hidden" name="id" id="id" />
							<input type="hidden" name="stat" id="stat" />
							<!-- SQL 모든 컬럼 존재해야 함 -->
							<input type="hidden" name="nyeondo" id="nyeondo" />
							<input type="hidden" name="gwajeongGb" id="gwajeongGb" />
							<input type="hidden" name="chasu" id="chasu" />
							<input type="hidden" name="jungdaeCd" id="jungdaeCd" />
							<input type="hidden" name="fileId" id="fileId" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary">*평가명</td>
									<td>
										<input type="text" class="form-control form-control-sm num-only text-center" name="pyeonggaNm" id="pyeonggaNm" />
									</td>
									<td class="table-primary">확정여부</td>
									<td class="text-start">
										<c:forEach var="item" items="${hwakjeongYnList}">
										<input type="radio" class="form-check-input" name="hwakjeongYn" id="hwakjeongYn${item.code}" value="${item.code}" />
										<label class="form-check-label" for="hwakjeongYn${item.code}">${item.name}&nbsp;&nbsp;</label>
										</c:forEach>
									</td>
								</tr>
								<tr>
									<td class="table-primary" style="width: 120px;">*평가세부계획</td>
									<td colspan="7">
										<textarea class="form-control form-control-sm" name="sebuNaeyong" id="sebuNaeyong" rows="4"></textarea>
									</td>
								</tr>
							</table>
						</form>
					</div>
					<div class="row align-items-center mb-2">
						<input type="hidden" name="fileId" id="fileId" />
						<div class="col-sm-12">
							<label for="uploadfile" class="form-label">첨부파일 (파일을 선택하신 후 반드시 저장하세요)</label>
							<div class="form-control">
								<div id="fileList"></div>
		                        <input class="form-control form-control-sm mb-1" type="file" id="uploadFile" name="uploadFile" onchange="commissionedPlanMng.uploadFile();" /> 
		                        <div class="progress">
								    <div class="bar"></div>
								    <div class="percent">0%</div>
								</div>
							</div>
						</div>
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">차수별 임관종합평가 일정관리</div>
							</div>
							<div class="col-sm-5 text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd04"><i class="bx bx-plus"></i>행추가</button>
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete04"><i class="bx bx-minus"></i>행삭제</button>									
							</div>
							<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
						</div>
						<div class="row align-items-center">
							<div class="row">
								<div class="col-sm-12" id="commissionedPlanMng-myContainer03">
									<div id="commissionedPlanMng-myGrid03" class="slick-container alpine-theme"></div>
								</div>
							</div>
						</div>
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
	commissionedPlanMng.menuInfo = ${menuInfo};
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#commissionedPlanMng').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedPlanMng').find('#s_hunryeonChasu').setCommonCodeList({
		    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedPlanMng').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedPlanMng').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	// 훈련구분
    $('#commissionedPlanMng').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#commissionedPlanMng').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#commissionedPlanMng').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedPlanMng.hwakjeongYnList = ${hwakjeongYnList};
	commissionedPlanMng.pyeonggaGbList = ${pyeonggaGbList};
	
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedPlanMng.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 연도 변경
	$('#commissionedPlanMng').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedPlanMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedPlanMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedPlanMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedPlanMng').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedPlanMng').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedPlanMng').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedPlanMng').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 교육대 변경
	$('#commissionedPlanMng').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#commissionedPlanMng').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#commissionedPlanMng').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	
	// 조회
	$('#commissionedPlanMng').find("#btnSelect01").on("click", function() {
		commissionedPlanMng.selectList01();
	});
	// 신규
	$('#commissionedPlanMng').find("#btnAdd02").on("click", function() {
		commissionedPlanMng.rowAdd02();
	});
	// 저장
	$('#commissionedPlanMng').find("#btnSave02").on("click", function() {
		commissionedPlanMng.dataSave02();
	});
	// 삭제
	$('#commissionedPlanMng').find("#btnDelete02").on("click", function() {
		commissionedPlanMng.rowDelete02();
	});
	// 행추가
	$('#commissionedPlanMng').find("#btnAdd04").on("click", function() {
		commissionedPlanMng.rowAdd03();
	});
	// 행삭제
	$('#commissionedPlanMng').find("#btnDelete04").on("click", function() {
		commissionedPlanMng.rowDelete03();
	});
});

var commissionedPlanMng = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer03 : null,
	grid01 : null,
	grid03 : null,
	dataView01 : null,
	dataView03 : null,
	data01 : {},
	data03 : {},
	columns01 : [],
	columns03 : [],
	options01 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	options03 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight*2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	
	// 그리드 SelectBox 목록 저장할 변수
	hwakjeongYnList : [],
	pyeonggaGbList : [],
	
	//---------------------------------------------------
	// Form 요소 변경사항 그리드에 반영
	//---------------------------------------------------
	formDataToGrid : function() {
		const form = $('#commissionedPlanMng').find('#detailForm');
		const id = form.find('#id').val();
		// 그리드01 현재 Row
		const activeRow01 = commissionedPlanMng.grid01.activeRow;
		const originalItem = commissionedPlanMng.grid01.data.items[activeRow01];
		const formData = form.serializeFormData();
		if (!originalItem) return;  // 방어코드
		console.log("originalItem : ",originalItem);
		console.log("formData : ",formData);
		// 실제 변경사항이 있는지 비교
		let hasChanged = false;
		for (let key in formData) {
			if (formData.hasOwnProperty(key)) {
				if ((formData[key] || "") != (originalItem[key] || "")) {
					hasChanged = true;
					break;
				}
			}
		}

		if (hasChanged) {
			// stat은 form에서 변경하지 말고 직접 수정
			formData.stat = (originalItem.stat === "R") ? "U" : originalItem.stat;
			formData.id = id;

			commissionedPlanMng.dataView01.updateItem(id, formData);
			commissionedPlanMng.grid01.invalidate();
		}
	},
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = commissionedPlanMng.grid03.getHeader();
	    var headerColumnWidthDiff = commissionedPlanMng.grid03.getHeaderColumnWidthDiff();
	    const columns = commissionedPlanMng.grid03.getColumns();

		var preHeaderPanelElm = commissionedPlanMng.grid03.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${commissionedPlanMng.grid03.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#commissionedPlanMng").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#commissionedPlanMng").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ commissionedPlanMng.grid03.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ commissionedPlanMng.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ commissionedPlanMng.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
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
		commissionedPlanMng.initGrid01();
		commissionedPlanMng.initGrid03();
	},
	
	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (commissionedPlanMng.dataView01) commissionedPlanMng.dataView01.destroy();
		if (commissionedPlanMng.grid01) commissionedPlanMng.grid01.destroy();

		commissionedPlanMng.columns01 = [
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "pyeonggaNm"	,name: "평가명"	,field: "pyeonggaNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hwakjeongYn"	,name: "확정여부"	,field: "hwakjeongYn"	,minWidth: 40	,cssClass: ""			,resizable: true	,sortable: false,formatter: Slick.Formatters.Checkmark},
		];

		// instantiate SlickGrid and SlickDataView
		commissionedPlanMng.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		commissionedPlanMng.grid01 = new Slick.Grid("#commissionedPlanMng-myGrid01", commissionedPlanMng.dataView01, commissionedPlanMng.columns01, commissionedPlanMng.options01);
		commissionedPlanMng.grid01.setSelectionModel(new Slick.RowSelectionModel());

		commissionedPlanMng.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#commissionedPlanMng-myContainer01', // DOM element selector, can be an ID or a class name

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
		commissionedPlanMng.grid01.registerPlugin(commissionedPlanMng.resizer01);
	  	
		// 총 건수 초기화
	    $('#commissionedPlanMng').find('#rowCnt01').text("총 0 건");
	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		commissionedPlanMng.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			commissionedPlanMng.grid01.updateRowCount();
			commissionedPlanMng.grid01.render();
			
			// 총 건수 표시
			$('#commissionedPlanMng').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		commissionedPlanMng.dataView01.onRowsChanged.subscribe(function (e, args) {
			commissionedPlanMng.grid01.invalidateRows(args.rows);
			commissionedPlanMng.grid01.render();
		});
		
		commissionedPlanMng.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    commissionedPlanMng.dataView01.sort(comparer, args.sortAsc);
		});

		commissionedPlanMng.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") commissionedPlanMng.dataView01.items[args.row].stat = "U";
		});
		
		commissionedPlanMng.grid01.onClick.subscribe(function (e, args) {
		});
		
		commissionedPlanMng.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = commissionedPlanMng.dataView01.getItem(args.rows[0]);
			// 현재 Row의 상세정보 표출
			$('#commissionedPlanMng').find('#detailForm').setDataToForm(item);
			setTimeout(function() {
				commissionedPlanMng.selectFileList(item);
				
			}, 300);
			commissionedPlanMng.selectList03(item);
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (commissionedPlanMng.dataView03) commissionedPlanMng.dataView03.destroy();
		if (commissionedPlanMng.grid03) commissionedPlanMng.grid03.destroy();

		commissionedPlanMng.columns03 = [
		  	{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "pyeonggaGb"	,name: "*평가구분"		,field: "pyeonggaGb"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: SelectEditor	,formatter: SelectFormatter	,dataSource: commissionedPlanMng.pyeonggaGbList},
		  	{id: "startDt"		,name: "시작일자"		,field: "startDt"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr	,columnGroup: "*평가기간"	,columnGroupText: "*평가기간"	,headerColspan: true},
		  	{id: "endDt"		,name: "종료일자"		,field: "endDt"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Flatpickr	,columnGroup: "*평가기간"	,columnGroupText: "*평가기간"	,headerColspan: true},
		  	{id: "sebuNaeyong"	,name: "평가계획"		,field: "sebuNaeyong"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		  	{id: "bigo"			,name: "비고"			,field: "bigo"			,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];

		// instantiate SlickGrid and SlickDataView
		commissionedPlanMng.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		commissionedPlanMng.grid03 = new Slick.Grid("#commissionedPlanMng-myGrid03", commissionedPlanMng.dataView03, commissionedPlanMng.columns03, commissionedPlanMng.options03);
		commissionedPlanMng.grid03.setSelectionModel(new Slick.RowSelectionModel());

		var detailAreaHeight = $('#commissionedPlanMng').find('#detailArea').height();
		commissionedPlanMng.resizer03 = new Slick.Plugins.Resizer({
		 	container: '#commissionedPlanMng-myContainer03', // DOM element selector, can be an ID or a class name
		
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
		commissionedPlanMng.grid03.registerPlugin(commissionedPlanMng.resizer03);
		
		// 총 건수 초기화
	    $('#commissionedPlanMng').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (commissionedPlanMng.createHeaderRow01) commissionedPlanMng.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		commissionedPlanMng.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			commissionedPlanMng.grid03.updateRowCount();
			commissionedPlanMng.grid03.render();
			
			// 총 건수 표시
			$('#commissionedPlanMng').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		commissionedPlanMng.dataView03.onRowsChanged.subscribe(function (e, args) {
			commissionedPlanMng.grid03.invalidateRows(args.rows);
			commissionedPlanMng.grid03.render();
		});
		
		commissionedPlanMng.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    commissionedPlanMng.dataView03.sort(comparer, args.sortAsc);
		});

		commissionedPlanMng.grid03.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") commissionedPlanMng.dataView03.items[args.row].stat = "U";
		});
		
		commissionedPlanMng.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = commissionedPlanMng.dataView03.getItem(args.rows[0]);
		});
		
		// 헤더 grouping 관련 다시 그리기
		commissionedPlanMng.grid01.onRendered.subscribe(function (e, args) {
			commissionedPlanMng.createHeaderRow01();
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		return new Promise((resolve, reject) => {
	        var ajaxOption = {
	            url : contextRoot + "/commissioned/commissioned/comprehensive/planMng/selectIpChasuList.do",
	            data : {
	                s_year			: $('#commissionedPlanMng').find("#s_year").val(),
	                s_gwajeongGb	: $('#commissionedPlanMng').find("#s_gwajeongGb").val(),
	                s_hunryeonChasu	: $('#commissionedPlanMng').find("#s_hunryeonChasu").val(),
					s_jungdaeGb		: $('#commissionedPlanMng').find("#s_jungdaeGb").val(),
	                adminYn: "${LoginUserVO.assessmentAdminYn}",
	                userId: "${LoginUserVO.userId}",
	            },
	            success : function(responseData, resultList) {
	                commissionedPlanMng.selectListCallback01(responseData, resultList);
	                resolve(resultList);
	            },
	            error: function(xhr, status, error) {
	                reject(error);
	            }
	        };
	        ajaxRequest(ajaxOption);
	    });
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		commissionedPlanMng.initGrid01();
		
		commissionedPlanMng.data01 = resultList;
		console.log("data01",commissionedPlanMng.data01);
		// stat, id, No. 설정
		for (var i = 0; i < commissionedPlanMng.data01.length; i++){
			commissionedPlanMng.data01[i].stat 	= "R";
			commissionedPlanMng.data01[i].id 	= "id_" + i;
			commissionedPlanMng.data01[i].no 	= i + 1;
			commissionedPlanMng.data01[i].sort 	= (commissionedPlanMng.data01[i].sort) ? commissionedPlanMng.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		commissionedPlanMng.dataView01.beginUpdate();
		commissionedPlanMng.dataView01.setItems(commissionedPlanMng.data01);
		commissionedPlanMng.dataView01.endUpdate();
		
		commissionedPlanMng.grid01.setFocus();
		commissionedPlanMng.grid01.invalidate();
		
		// 첫번째 Row 선택
		commissionedPlanMng.grid01.setActiveCell(0, 0);
	},
	
	selectList03 : function(item) {
		var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/comprehensive/planMng/selectIpIljeongList.do",
				data : item,
				success : commissionedPlanMng.selectListCallback03
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		commissionedPlanMng.initGrid03();
		
		commissionedPlanMng.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < commissionedPlanMng.data03.length; i++){
			commissionedPlanMng.data03[i].stat	= "R";
			commissionedPlanMng.data03[i].id 	= "id_" + i;
			commissionedPlanMng.data03[i].no 	= i + 1;
			commissionedPlanMng.data03[i].sort 	= (commissionedPlanMng.data03[i].sort) ? commissionedPlanMng.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		commissionedPlanMng.dataView03.beginUpdate();
		commissionedPlanMng.dataView03.setItems(commissionedPlanMng.data03);
		commissionedPlanMng.dataView03.endUpdate();
		
		commissionedPlanMng.grid03.setFocus();
		commissionedPlanMng.grid03.invalidate();
		
		// 첫번째 Row 선택
		commissionedPlanMng.grid03.setActiveCell(0, 0);
	},
	
	//---------------------------------------------------
	// Row 추가
	//---------------------------------------------------
	rowAdd02 : async function() {
		if (commissionedPlanMng.grid01.data.items.length < 1) {
	        try {
	            await commissionedPlanMng.selectList01();
	        } catch (error) {
	            warningModal.show("에러", "데이터 조회 실패: " + error);
	            return;
	        }
	    }
		// 세부과제 목록에 이미 추가된 row 있는지 확인
		var items = commissionedPlanMng.grid01.data.items;
		var count = items.reduce((acc, curr) => {
			if (curr["stat"] == "C") {
				return (acc + 1);
			}
			return acc;
		}, 0);
		if (count > 0) {
			warningModal.show("확인", "이미 추가된 행이 있습니다.");
			return;
		}
		// 그리드01 현재 Row
		var activeRow01 = commissionedPlanMng.grid01.activeRow;
		var item = {
				stat		: "C",
				id			: "id_" + (new Date()).getTime(),
				nyeondo		: $('#commissionedPlanMng').find("#s_year").val(),
				gwajeongGb	: $('#commissionedPlanMng').find("#s_gwajeongGb").val(),
				chasu		: $('#commissionedPlanMng').find("#s_hunryeonChasu").val(),
				jungdaeCd	: $('#commissionedPlanMng').find("#s_jungdaeGb").val(),
				hwakjeongYn	: "N"
				};
		commissionedPlanMng.dataView01.beginUpdate();
		commissionedPlanMng.dataView01.addItem(item);
		commissionedPlanMng.dataView01.endUpdate();

		commissionedPlanMng.grid01.setFocus();
		commissionedPlanMng.grid01.invalidate();
		
		// 마지막 Row로 이동
		commissionedPlanMng.grid01.scrollRowIntoView(commissionedPlanMng.dataView01.items.length - 1);
		commissionedPlanMng.grid01.setActiveCell(commissionedPlanMng.dataView01.items.length - 1, 0);
		
		// detailForm에 값 표출
		$('#commissionedPlanMng').find('#detailForm').setDataToForm(commissionedPlanMng.dataView01.items[commissionedPlanMng.dataView01.items.length - 1]);
		$('#commissionedPlanMng').find('#detailForm').find('#pyeonggaNm').focus();
		
	},
	//---------------------------------------------------
	// Data   저장
	//---------------------------------------------------
	dataSave02 : function() {
		// Form 요소 변경사항 그리드에 반영
		commissionedPlanMng.formDataToGrid();
		// 그리드03 변경사항 반영
		commissionedPlanMng.grid03.getEditController().commitCurrentEdit();

		var data = [], dataDetail = [];
		if (!commissionedPlanMng.checkValid02(data)) return;
        if (!commissionedPlanMng.checkValid03(dataDetail)) return;
		console.log("data",data);
		console.log("dataDetail",dataDetail);
		if ((data.length + dataDetail.length) == 0) {
			warningModal.show("확인", "저장할 데이터가 없습니다.");
			return;
		}
		
			
		
		var fileIdData = { fileId: $("#commissionedPlanMng").find("#fileId").val() };
		confirmModal.show("저장확인", "변경사항을 저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var param = data[0];							// 마스터 데이터
			
			param.dataList = JSON.stringify(dataDetail);	// 디테일 데이터
			var ajaxOption = {
				url : contextRoot + "/commissioned/commissioned/comprehensive/planMng/savePlanMng.do",
				data : param,
				success : commissionedPlanMng.saveCallback02
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback02 : function(responseData) {
		var activeRow01 = commissionedPlanMng.grid01.activeRow;
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 저장 성공이므로 재조회
			commissionedPlanMng.selectFileList(activeRow01.grid01.data.items[activeRow01]);
			commissionedPlanMng.selectList03(activeRow01.grid01.data.items[activeRow01]);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
    checkValid02 : function(data) {
		// 그리드01 현재 Row
		var activeRow01 = commissionedPlanMng.grid01.activeRow;
		var items = commissionedPlanMng.grid01.data.items;
		console.log("items : ",items[activeRow01]);
		if (items[activeRow01].fileId == null || items[activeRow01].fileId.trim() === ""){
        	items[activeRow01].fileId = $("#commissionedPlanMng").find("#fileId").val(); // fileId 추가
		}
		if (items[activeRow01].stat == "C" || items[activeRow01].stat == "U") {
			// 평가명
			if (items[activeRow01].pyeonggaNm == null || items[activeRow01].pyeonggaNm.trim() === "") {
                warningModal.show("확인", "평가명을 입력하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#commissionedPlanMng').find('#detailForm').find('#pyeonggaNm').focus();
				});
                return false;
            }
            // 평가세부계획
            if (!items[activeRow01].sebuNaeyong || items[activeRow01].sebuNaeyong.trim() === "") {
                warningModal.show("확인", "평가세부계획을 입력하세요.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					$('#commissionedPlanMng').find('#detailForm').find('#sebuNaeyong').focus();
				});
                return false;
            }
            
            console.log("items 2 : ",items[activeRow01]);
			data.push(items[activeRow01]);
		}
		
		return true;
	},
	checkValid03 : function(data) {
		var items = commissionedPlanMng.grid03.data.items;
		
		for (var i = 0; i < items.length; i++) {
			commissionedPlanMng.grid03.scrollRowIntoView(items.length - 1);
			commissionedPlanMng.grid03.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
                // 평가구분
                if (!items[i].pyeonggaGb || items[i].pyeonggaGb.trim() === "") {
                    warningModal.show("확인", "평가구분을 선택 하십시오.");
                    $("#warningModal").find(".confirm").off("click").on("click", function() {
						commissionedPlanMng.grid03.scrollRowIntoView(i);
						commissionedPlanMng.grid03.setActiveCell(i, 1);
					});
                    return false;
                }

                // 평가구분 중복 검사
                var count = items.reduce(function(acc, curr) {
                    if (curr["pyeonggaGb"] === items[i].pyeonggaGb) {
                        return (acc + 1);
                    }
                    return acc;
                }, 0);
                if (count > 1) {
                    warningModal.show("확인", "평가구분이 중복되었습니다.");
                    $("#warningModal").find(".confirm").off("click").on("click", function() {
                        commissionedPlanMng.grid03.scrollRowIntoView(i);
                        commissionedPlanMng.grid03.setActiveCell(i, 1);
                    });
                    return false;
                }

                // 시작일자 유효성 검사
                if (items[i].startDt == null || items[i].startDt.trim() === "") {
                    warningModal.show("확인", "평가 시작일자를 올바르게 입력하여주세요.");
                    $("#warningModal").find(".confirm").off("click").on("click", function() {
                        commissionedPlanMng.grid03.scrollRowIntoView(i);
                        commissionedPlanMng.grid03.setActiveCell(i, 2);
                    });
                    return false;
                }

                // 종료일자 유효성 검사
                if (items[i].endDt == null || items[i].endDt.trim() === "") {
                    warningModal.show("확인", "평가 종료일자를 올바르게 입력하여주세요.");
                    $("#warningModal").find(".confirm").off("click").on("click", function() {
                        commissionedPlanMng.grid03.scrollRowIntoView(i);
                        commissionedPlanMng.grid03.setActiveCell(i, 3);
                    });
                    return false;
                }

                // 평가기간 유효성 검사
                if (items[i].startDt.replace(/-/g, "") > items[i].endDt.replace(/-/g, "")) {
                    warningModal.show("확인", "평가기간을 올바르게 입력하여주세요.");
                    $("#warningModal").find(".confirm").off("click").on("click", function() {
                        commissionedPlanMng.grid03.scrollRowIntoView(i);
                        commissionedPlanMng.grid03.setActiveCell(i, 3);
                    });
                    return false;
                }
				
				data.push(items[i]);
			}
		}
		
		return true;
	},
	
	//---------------------------------------------------
	// Row 삭제
	//---------------------------------------------------
	rowDelete02 : async function() {
		if (commissionedPlanMng.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (commissionedPlanMng.grid01.activeRow === undefined || commissionedPlanMng.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			commissionedPlanMng.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = commissionedPlanMng.grid01.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (commissionedPlanMng.grid01.data.items[activeRow].stat == "C") {
				commissionedPlanMng.dataView01.deleteItem(commissionedPlanMng.grid01.data.items[activeRow].id);
				commissionedPlanMng.grid01.invalidate();

				// 활성 Row 데이터 detailForm에 값 표출
				if (activeRow == commissionedPlanMng.dataView01.items.length) activeRow--;
				commissionedPlanMng.grid01.scrollRowIntoView(activeRow);
				commissionedPlanMng.grid01.setActiveCell(activeRow, 0);
				$('#commissionedPlanMng').find('#detailForm').setDataToForm(commissionedPlanMng.dataView01.items[activeRow]);
				return;
			}
			
			if (commissionedPlanMng.grid01.data.items[activeRow].hwakjeongYn == "Y"){
				warningModal.show("확인", "이미 확정된 내역은 삭제할 수 없습니다.");
				return;
			}
			try {
		        var result = await $.ajax({
		            url : contextRoot + "/commissioned/commissioned/comprehensive/planMng/checkPlanMng.do",
		            data : commissionedPlanMng.grid01.data.items[activeRow],
		            type : "post",
		            dataType : "json"
		        });

		        await commissionedPlanMng.deleteCallback01(result);
		    } catch (error) {
		        console.error("임관종합평가 삭제 실패:", error);
		        dangerModal.show("오류", "임관종합평가 삭제 중 오류가 발생했습니다.");
		    }
			
		}
	},
	deleteCallback01 : function(responseData) {
		var activeRow01 = commissionedPlanMng.grid01.activeRow;

	    if (responseData.resultCode == "1") {
	        confirmModal.show("확인", responseData.resultMsg);
	        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
	            e.currentTarget.blur();

	            (async function() {
	                try {
	                    var result = await $.ajax({
	                        url : contextRoot + "/commissioned/commissioned/comprehensive/planMng/deletePlanMng.do",
	                        data : commissionedPlanMng.grid01.data.items[activeRow01],
	                        type : "post",
	                        dataType : "json"
	                    });
	                    await commissionedPlanMng.deleteCallback02(result);
	                } catch (error) {
	                	console.error("임관종합평가 삭제 실패:", error);
	    		        dangerModal.show("오류", "임관종합평가 삭제 중 오류가 발생했습니다.");
	                }
	            })(); // 즉시실행 async 함수로 감싸줌
	        });
	    } else {
	        dangerModal.show("확인", responseData.resultMsg);
	    }
	},
	deleteCallback02 : async function(responseData) {
		try {
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            setTimeout(function() {
	            	commissionedPlanMng.selectList01();
	            }, 100);
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	    	console.error("임관종합평가 삭제 실패:", error);
	        dangerModal.show("오류", "임관종합평가 삭제 중 오류가 발생했습니다.");
	    }
	},
	
	//---------------------------------------------------
	// 첨부파일 리스트 가져오기
	//---------------------------------------------------
	selectFileList: function(item) {
		// 첨부파일 input 클리어
		if (item.fileId == null || item.fileId.trim() === ""){
			item.fileId = $("#commissionedPlanMng").find("#fileId").val();
		}
		var ajaxOption = {
			url : contextRoot + "/common/selectFileList.do",
			data : {
				fileId: item.fileId
			},
			success : commissionedPlanMng.selectFileListCallback
		};
		ajaxRequest(ajaxOption);
	},
	selectFileListCallback : function(responseData, resultList) {
		var html = "";
		for (var i=0; i < resultList.length; i++) {
			html += `<div class="font-14 mb-1">`;
			html += `<a href="#" onclick="javascript:location.href='\${contextRoot}/cmm/fms/FileDown.do?atchFileId=\${resultList[i].atchFileId}&fileSn=\${resultList[i].fileSn}';">\${resultList[i].orignlFileNm}</a> (\${resultList[i].fileMg.replace(/\B(?<!\.\d*)(?=(\d{3})+(?!\d))/g, ",")} byte)&nbsp;&nbsp;`;
			html += `<button type="button" class="font-14 btn btn-outline-info" style="padding-top: 2px; padding-bottom: 2px;" onClick="commissionedPlanMng.deleteFile('\${resultList[i].atchFileId}','\${resultList[i].fileSn}','\${resultList[i].orignlFileNm}')">파일삭제</button>`;
			html += `</div>`;
		}
		$("#commissionedPlanMng").find("#fileList").html(html);
	},

	//---------------------------------------------------
	// 첨부파일 업로드
	//---------------------------------------------------
	uploadFile : function() {
		// 그리드01 현재 Row
		var activeRow01 = commissionedPlanMng.grid01.activeRow;
		var items = commissionedPlanMng.grid01.data.items;
		var regexp = new RegExp("(.*?)\.(png|jpg|jpeg|gif|bmp|hwp|xls|xlsx|doc|docx|pdf|ppt|pptx|txt|hwp|hwpx|cell$)");
		var maxSize = 1048576*10; // 10MB
		
		var formData = new FormData();
		if (items[activeRow01].fileId == null || items[activeRow01].fileId.trim() === ""){
			var jsonData = { fileId: $("#commissionedPlanMng").find("#fileId").val() };
		} else{
			var jsonData = { fileId: items[activeRow01].fileId };
		}
		
		var inputFile = $("#commissionedPlanMng").find("#uploadFile");
		var files = inputFile[0].files;
		
		if (files.length == 0) return;
		
		// 확장자, 사이즈 검사
		if(!regexp.test(files[0].name)){
			warningModal.show("확인", "해당 종류의 파일은 업로드할 수 없습니다.");
			return;
		}
		if(files[0].size > maxSize){
			warningModal.show("확인", "파일 용량이 10MB를 초과하였습니다.");
			return;
		}
		
		formData.append("file", files[0]);
		formData.append("jsonData", new Blob([JSON.stringify(jsonData)], {type: "application/json"}));
		
	    var bar = $('.bar');
	    var percent = $('.percent');

		var ajaxReq = $.ajax({
			url : contextRoot + "/commissioned/commissioned/comprehensive/planMng/uploadFile.do",
			processData : false,
			contentType : false,
			data : formData,
			type : 'POST',
			xhr : function() {
				//Get XmlHttpRequest object
				var xhr = $.ajaxSettings.xhr();

				//Set onprogress event handler 
				xhr.upload.onprogress = function(event) {
					var percentVal = Math.round((event.loaded / event.total) * 100);
		            bar.width(percentVal + '%');
		            percent.html(percentVal + '%');
		            if(percentVal > 48){
		            	percent.css('color', 'white');
		            }

				};
				return xhr;
			},
			beforeSend : function(xhr) {
				//Reset alert message and progress bar
	            var percentVal = '0%';
	            bar.width(percentVal);
	            percent.html(percentVal);
			},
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
				
				// 파일ID 설정
				$("#commissionedPlanMng").find("#fileId").val(responseData.fileId);
				
				// 첨부파일 리스트 가져오기
				commissionedPlanMng.selectFileList(items[activeRow01]);
				
				if (!items[activeRow01].stat || items[activeRow01].stat !== "U") {
					items[activeRow01].stat = "U";
					commissionedPlanMng.grid01.dataView.updateItem(items[activeRow01].id, items[activeRow01]);
					commissionedPlanMng.grid01.grid.invalidateRow(activeRow01);
					commissionedPlanMng.grid01.grid.render();
				}
			}
		});
		
		// Called on success of file upload
		ajaxReq.done(function(xhr) {
			$('.progress').html('파일이 정상 업로드 되었습니다.');
		});

		// Called on failure of file upload
		ajaxReq.fail(function(xhr) {
			$('.progress').html('파일이 업로드중 오류가 발생 하였습니다.');
		});
	},

	//---------------------------------------------------
	// 첨부파일 삭제
	//---------------------------------------------------
	deleteFile: function(fileId, fileSn, orignlFileNm) {
		commissionedPlanMng.grid01.getEditController().commitCurrentEdit();
		var activeRow01 = commissionedPlanMng.grid01.activeRow;
		var items = commissionedPlanMng.grid01.data.items;
		confirmModal.show("삭제확인", "선택하신 '" + orignlFileNm +"'을 삭제 하시겠습니까?\n삭제 후 복구가 불가합니다.");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/cmm/fms/deleteFileInfs.do",
				data : {
					atchFileId: fileId,
					fileSn: fileSn
				},
				success : commissionedPlanMng.deleteFileCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	deleteFileCallback : function(responseData, resultList) {
		commissionedPlanMng.grid01.getEditController().commitCurrentEdit();
		var activeRow01 = commissionedPlanMng.grid01.activeRow;
		var items = commissionedPlanMng.grid01.data.items;
		// 첨부파일 리스트 가져오기
		commissionedPlanMng.selectFileList(items[activeRow01]);
	},
	
	//---------------------------------------------------
	// 행 추가
	//---------------------------------------------------
	rowAdd03 : function() {
		// 그리드01 현재 Row
		var activeRow01 = commissionedPlanMng.grid01.activeRow;
		var item = {
				stat			: "C",
				id				: "id_" + (new Date()).getTime(),
				nyeondo			: commissionedPlanMng.grid01.data.items[activeRow01].nyeondo,		// 연도
				gwajeongGb		: commissionedPlanMng.grid01.data.items[activeRow01].gwajeongGb,	// 과정구분
				chasu			: commissionedPlanMng.grid01.data.items[activeRow01].chasu,			// 차수
				jungdaeCd		: commissionedPlanMng.grid01.data.items[activeRow01].jungdaeCd,			// 차수
				};
		commissionedPlanMng.dataView03.beginUpdate();
		commissionedPlanMng.dataView03.addItem(item);
		commissionedPlanMng.dataView03.endUpdate();

		commissionedPlanMng.grid03.setFocus();
		commissionedPlanMng.grid03.invalidate();
		
		// 마지막 Row로 이동
		commissionedPlanMng.grid03.scrollRowIntoView(commissionedPlanMng.dataView03.items.length - 1);
		commissionedPlanMng.grid03.setActiveCell(commissionedPlanMng.dataView03.items.length - 1, 2);
	},
	
	//---------------------------------------------------
	// 행 삭제
	//---------------------------------------------------
	rowDelete03 : function() {
		if (commissionedPlanMng.grid03.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (commissionedPlanMng.grid03.activeRow === undefined || commissionedPlanMng.grid03.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			commissionedPlanMng.grid03.getEditController().commitCurrentEdit();
			
			var activeRow = commissionedPlanMng.grid03.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (commissionedPlanMng.grid03.data.items[activeRow].stat == "C") {
				commissionedPlanMng.dataView03.deleteItem(commissionedPlanMng.grid03.data.items[activeRow].id);
				commissionedPlanMng.grid03.invalidate();
				return;
			}
			const code = commissionedPlanMng.grid03.data.items[activeRow].pyeonggaGb;
			const pyeonggaNm = (commissionedPlanMng.pyeonggaGbList.find(e => e.code === code) || {}).name || code;
			confirmModal.show("삭제확인", "선택된 평가구분 [" + pyeonggaNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/planMng/deletePyeongga.do",
					data : commissionedPlanMng.grid03.data.items[activeRow],
					success : commissionedPlanMng.deleteCallback03
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback03 : function(responseData) {
		// 그리드02 현재 Row
		var activeRow01 = commissionedPlanMng.grid01.activeRow;

		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			commissionedPlanMng.selectList03(commissionedPlanMng.grid01.data.items[activeRow01]);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
}
</script>