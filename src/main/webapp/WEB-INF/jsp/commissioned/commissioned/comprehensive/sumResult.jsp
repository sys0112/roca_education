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

<div class="page-content" id="commissionedSumResult" style="padding: 0.25rem 3px 3px 3px">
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
							<input type="text" class="form-control form-control-sm" name="s_name" id="s_name" placeholder="성명" title="성명">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="임평차수 선택"></select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<select class="form-select form-select-sm" name="s_pgHangmokCd" id="s_pgHangmokCd" title="평가과목 선택"></select>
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
							<div class="ms-1">임관종합평가 결과리스트</div>
						</div>
						<div class="col-sm-auto">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnJechul02"><i class="bx bx-plus"></i>확정</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCancel02"><i class="bx bx-minus"></i>확정취소</button>
						</div>
						<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedSumResult-myContainer01">
							<div id="commissionedSumResult-myGrid01" class="slick-container alpine-theme"></div>
						</div>
						<div id="commissionedSumResult-pagination01" class="tui-pagination"></div>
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
	commissionedSumResult.menuInfo = ${menuInfo};
	
	
	//---------------------------------------------------
	// 검색조건 SelectBox 설정
	//---------------------------------------------------
	
	// 과정구분
	$('#commissionedSumResult').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#commissionedSumResult').find('#s_hunryeonChasu').setCommonCodeList({
		    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#commissionedSumResult').find("#s_year").val()
		        ,s_gwajeongGb: $('#commissionedSumResult').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
    	}
	});
	// 학군단 셀렉트 박스 설정
    $('#commissionedSumResult').find('#s_pgHangmokCd').setCommonCodeList({
        url  : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/selectHangmokCdList.do"
       ,valueField : 'pgHangmokCd'
       ,labelField : 'pgHangmokNm'
   	   ,s_year      : $('#commissionedSumResult').find("#s_year").val()
       ,s_gwajeongGb: $('#commissionedSumResult').find("#s_gwajeongGb").val()
       ,s_chasu: $('#commissionedSumResult').find("#s_hunryeonChasu").val()
   	   ,optionLabel : "전체"
   });
	//---------------------------------------------------
	// 그리드 SelectBox 목록 할당
	//---------------------------------------------------
	commissionedSumResult.s_sexCdList = ${s_sexCdList};
	//---------------------------------------------------
	// 전체 그리드 초기화
	//---------------------------------------------------
	commissionedSumResult.initGridAll();
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------

	// 검색조건: 연도 변경
	$('#commissionedSumResult').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedSumResult').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedSumResult').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedSumResult').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 과정구분 변경
	$('#commissionedSumResult').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#commissionedSumResult').find('#s_hunryeonChasu').setCommonCodeList({
	    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'gisu'
	        ,s_year      : $('#commissionedSumResult').find("#s_year").val()
	        ,s_gwajeongGb: $('#commissionedSumResult').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 기수 변경
	$('#commissionedSumResult').find("#s_hunryeonChasu").on("change", function(e) {
		// 훈련명 select 설정
		$('#commissionedSumResult').find('#s_pgHangmokCd').setCommonCodeList({
	        url  : contextRoot + "/commissioned/commissioned/comprehensive/resultSubjectMng/selectHangmokCdList.do"
	       ,valueField : 'pgHangmokCd'
	       ,labelField : 'pgHangmokNm'
	   	   ,s_year      : $('#commissionedSumResult').find("#s_year").val()
	       ,s_gwajeongGb: $('#commissionedSumResult').find("#s_gwajeongGb").val()
	       ,s_chasu: $('#commissionedSumResult').find("#s_hunryeonChasu").val()
	   	   ,optionLabel : "전체"
	   });
	});
	// 조회
	$('#commissionedSumResult').find("#btnSelect01").on("click", function() {
		commissionedSumResult.selectList01();
	});
	
	// 엑셀
	$('#commissionedSumResult').find("#btnExcel01").on("click", function() {
		commissionedSumResult.excel01();
	});
	
	// 조회
	$('#commissionedSumResult').find("#btnJechul02").on("click", function() {
		commissionedSumResult.jechul02();
	});
	// 조회
	$('#commissionedSumResult').find("#btnCancel02").on("click", function() {
		commissionedSumResult.cancel02();
	});
});

var commissionedSumResult = {
		menuInfo : null,
		resizer01 : null,
		grid01 : null,
		dataView01 : null,
		data01 : {},
		columns01 : [],
		options01 : {
			editable: false,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight * 2,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
			createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널)
		},
		
		s_sexCdList : [],
		
		//---------------------------------------------------
		// 헤더 Grouping 함수
		//---------------------------------------------------
		createHeaderRow01 : function() {
			var header = commissionedSumResult.grid01.getHeader();
		    var headerColumnWidthDiff = commissionedSumResult.grid01.getHeaderColumnWidthDiff();
		    const columns = commissionedSumResult.grid01.getColumns();
		    
			var preHeaderPanelElm = commissionedSumResult.grid01.getPreHeaderPanel();
		    preHeaderPanelElm.innerHTML = "";
		    preHeaderPanelElm.className = "slick-header-columns";
		    preHeaderPanelElm.style.left = "-1000px";
		    preHeaderPanelElm.style.width = `\${commissionedSumResult.grid01.getHeadersWidth()}px`;
		    preHeaderPanelElm.parentElement.classList.add("slick-header");
		    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
		    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
		    
		    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

		    for (var i = 0; i < columns.length; i++) {
		    	m = columns[i];
		    	
		    	if ($("#commissionedSumResult").find("#" + m.id + "_colspan")[0]) {
		    		header.removeChild($("#commissionedSumResult").find("#" + m.id + "_colspan")[0]);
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
			        	var info = {"id": m.id, "left": $("#"+ commissionedSumResult.grid01.getHeaderColumn(m.id).id).position().left};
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
			        	$("#"+ commissionedSumResult.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
			        	$("#"+ commissionedSumResult.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
			        }
			        // 헤더 Merge 처리 끝

			        lastColumnGroup = m.columnGroup;
	    		}
	    	}
		},
		
		initGridAll : function() {
			commissionedSumResult.initGrid01();
		},
		
		crossTabColumns: function(rawData) {
			const columnMap = new Map();
			
			rawData.forEach(item => {
				const colId = item.pyeonggaNm;
				const colName = item.pyeonggaNm;
				const listTitle = item.pgHangmokNm;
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
						daedaeNm: item.daedaeNm,
						gyobeon: item.gyobeon,
						panjeongNm: item.panjeongNm,
						pyeonggaNm: item.pyeonggaNm,
						pgHangmokNm: item.pgHangmokNm,
						pgHangmokCd: item.pgHangmokCd,
					};
				}

				// 각 항목 항목별 값 할당
				if (item.pgHangmokCd) {
					grouped[key][item.pyeonggaNm] = item.panjeongNm;
				}
			});

			// 결과 배열로 변환하면서 번호 부여
			return Object.values(grouped).map((row, idx) => {
				row.no = idx + 1;
				return row;
			});
		},
		
		//---------------------------------------------------
		// grid01, dataView01 초기화 
		//---------------------------------------------------
		initGrid01 : function(rawData) {
			rawData = rawData || [];
			if (commissionedSumResult.dataView01) commissionedSumResult.dataView01.destroy();
			if (commissionedSumResult.grid01) commissionedSumResult.grid01.destroy();
			
			commissionedSumResult.columns01 = [
				{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
			  	{id: "gyobeon"		,name: "교번"		,field: "gyobeon"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "sagwanNo"		,name: "후보생번호"	,field: "sagwanNo"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "kname"		,name: "성명"		,field: "kname"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "gisu"			,name: "기수"		,field: "gisu"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "hakgundanNm"	,name: "학군단"	,field: "hakgundanNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "birthDt"		,name: "생년월일"	,field: "birthDt"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	{id: "sexNm"		,name: "성별"		,field: "sexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "age"			,name: "나이"		,field: "age"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
			  	{id: "daedaeNm"		,name: "교육대"	,field: "daedaeNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
			  	...commissionedSumResult.crossTabColumns(rawData)
			];

			// instantiate SlickGrid and SlickDataView
			commissionedSumResult.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			commissionedSumResult.grid01 = new Slick.Grid("#commissionedSumResult-myGrid01", commissionedSumResult.dataView01, commissionedSumResult.columns01, commissionedSumResult.options01);
			commissionedSumResult.grid01.setSelectionModel(new Slick.RowSelectionModel());

			commissionedSumResult.resizer01 = new Slick.Plugins.Resizer({
		    	container: '#commissionedSumResult-myContainer01', // DOM element selector, can be an ID or a class name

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
			
			commissionedSumResult.grid01.registerPlugin(commissionedSumResult.resizer01);
			
			// 헤더 grouping 함수 있는 경우 실행
		    if (commissionedSumResult.createHeaderRow01) commissionedSumResult.createHeaderRow01();	   
		  	
			// 총 건수 초기화
		    $('#commissionedSumResult').find('#rowCnt01').text("총 0 건");	 
			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			commissionedSumResult.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				commissionedSumResult.grid01.updateRowCount();
				commissionedSumResult.grid01.render();
				// 총 건수 표시
				$('#commissionedSumResult').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});
			
			commissionedSumResult.dataView01.onRowsChanged.subscribe(function (e, args) {
				commissionedSumResult.grid01.invalidateRows(args.rows);
				commissionedSumResult.grid01.render();
			});
			
			commissionedSumResult.grid01.onSort.subscribe(function (e, args) {
			    sortCol = args.sortCol.field;
			    
			 	// using native sort with comparer
			    commissionedSumResult.dataView01.sort(comparer, args.sortAsc);
			});
			

			commissionedSumResult.grid01.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") commissionedSumResult.dataView01.items[args.row].stat = "U";
			});
			
			
			
			commissionedSumResult.grid01.onClick.subscribe(function (e, args) {
			});
			
			commissionedSumResult.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = commissionedSumResult.dataView01.getItem(args.rows[0]);
				
			});
			
			// 헤더 grouping 관련 다시 그리기
			commissionedSumResult.grid01.onRendered.subscribe(function (e, args) {
				setTimeout(function() {
					commissionedSumResult.createHeaderRow01();
				}, 10);
			});
		},
		
		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			var ajaxOption = {
					url : contextRoot + "/commissioned/commissioned/comprehensive/sumResult/selectSubjectList.do",
					data : {
						s_year			: $('#commissionedSumResult').find("#s_year").val(),
						s_gwajeongGb	: $('#commissionedSumResult').find("#s_gwajeongGb").val(),
						s_chasu			: $('#commissionedSumResult').find("#s_hunryeonChasu").val(),
						s_pgHangmokCd	: $('#commissionedSumResult').find("#s_pgHangmokCd").val(),
						s_sexCd			: $('#commissionedSumResult').find("#s_sexCd").val(),
						s_name			: $('#commissionedSumResult').find("#s_name").val(),
						adminYn			: "${LoginUserVO.assessmentAdminYn}",
						userId			: "${LoginUserVO.userId}",
					},
					success : commissionedSumResult.selectListCallback01
				};
				ajaxRequest(ajaxOption);
		},
		selectListCallback01 : function(responseData, resultList) {
			// 그리드 초기화
			var rawData = commissionedSumResult.transformDataWithCrossTab(resultList);
			commissionedSumResult.initGrid01(resultList);
			
			commissionedSumResult.data01 = rawData;
			console.log("commissionedSumResult.data01 : ",commissionedSumResult.data01);
			// stat, id, No. 설정
			for (var i = 0; i < commissionedSumResult.data01.length; i++){
				commissionedSumResult.data01[i].stat 	= "R";
				commissionedSumResult.data01[i].id 	= "id_" + i;
				commissionedSumResult.data01[i].no 	= i + 1;
				commissionedSumResult.data01[i].sort 	= (commissionedSumResult.data01[i].sort) ? commissionedSumResult.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			}
			commissionedSumResult.dataView01.beginUpdate();
			commissionedSumResult.dataView01.setItems(commissionedSumResult.data01);
			commissionedSumResult.dataView01.endUpdate();
			
			commissionedSumResult.grid01.setFocus();
			commissionedSumResult.grid01.invalidate();
			
			// 첫번째 Row 선택
			commissionedSumResult.grid01.setActiveCell(0, 0);
		},
		
		//---------------------------------------------------
		// 확정
		//--------------------------------------------------- 
		jechul02 : async function() {
			// 변경사항 반영
			commissionedSumResult.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = commissionedSumResult.grid01.activeRow;
			var item = commissionedSumResult.grid01.data.items[activeRow01];
		    try {
		        var result = await $.ajax({
		            url : contextRoot + "/commissioned/commissioned/comprehensive/sumResult/checkHwakjeongCount.do",
		            data : {
		                s_year       	: $('#commissionedSumResult').find("#s_year").val(),
		                s_gwajeongGb 	: $('#commissionedSumResult').find("#s_gwajeongGb").val(),
		                s_chasu		 	: $('#commissionedSumResult').find("#s_hunryeonChasu").val(),
		            },
		            type : "post",
		            dataType : "json"
		        });

		        await commissionedSumResult.jechulCallback01(result);
		    } catch (error) {
		        console.error("확정에 실패:", error);
		        dangerModal.show("오류", "확정 중 오류가 발생했습니다.");
		    }
		},
		jechulCallback01 : function(responseData) {
			var activeRow01 = commissionedSumResult.grid01.activeRow;
			var item = commissionedSumResult.grid01.data.items[activeRow01];

		    if (responseData.resultCode == "1") {
		        confirmModal.show("확인", responseData.resultMsg);
		        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
		            e.currentTarget.blur();

		            (async function() {
		                try {
		                    var result = await $.ajax({
		                        url : contextRoot + "/commissioned/commissioned/comprehensive/sumResult/updateHwakjeong.do",
		                        data : {
		                        	...item,
		                        	s_pyeonggaGb	: $('#commissionedSumResult').find("#s_pyeonggaGb").val()
		                        },
		                        type : "post",
		                        dataType : "json"
		                    });
		                    await commissionedSumResult.jechulCallback02(result);
		                } catch (error) {
		                	console.error("확정에 실패:", error);
		    		        dangerModal.show("오류", "확정 중 오류가 발생했습니다.");
		                }
		            })(); // 즉시실행 async 함수로 감싸줌
		        });
		    } else {
		        dangerModal.show("확인", responseData.resultMsg);
		    }
		},

		jechulCallback02 : async function(responseData) {
			
		    try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            setTimeout(function() {
		            	commissionedSumResult.selectList01();
		            }, 100);
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("확정에 실패:", error);
		        dangerModal.show("오류", "확정 중 오류가 발생했습니다.");
		    }
		},
		
		//---------------------------------------------------
		// 확정 취소
		//--------------------------------------------------- 
		cancel02 : async function() {
			// 변경사항 반영
			commissionedSumResult.grid01.getEditController().commitCurrentEdit();
			var activeRow01 = commissionedSumResult.grid01.activeRow;
			var item = commissionedSumResult.grid01.data.items[activeRow01];
		    try {
		        var result = await $.ajax({
		            url : contextRoot + "/commissioned/commissioned/comprehensive/sumResult/checkCancelCount.do",
		            data : {
		            	...item,
		            	s_pyeonggaGbNm 	: $('#commissionedSumResult').find("#s_pyeonggaGb option:checked").text(),
		                s_year       	: $('#commissionedSumResult').find("#s_year").val(),
		                s_gwajeongGb 	: $('#commissionedSumResult').find("#s_gwajeongGb").val(),
		                s_chasu		 	: $('#commissionedSumResult').find("#s_hunryeonChasu").val(),
		                s_pyeonggaGb	: $('#commissionedSumResult').find("#s_pyeonggaGb").val()
		            },
		            type : "post",
		            dataType : "json"
		        });

		        await commissionedSumResult.cancelCallback01(result);
		    } catch (error) {
		        console.error("확정에 실패:", error);
		        dangerModal.show("오류", "확정 중 오류가 발생했습니다.");
		    }
		},
		cancelCallback01 : function(responseData) {
			var activeRow01 = commissionedSumResult.grid01.activeRow;
			var item = commissionedSumResult.grid01.data.items[activeRow01];

		    if (responseData.resultCode == "1") {
		        confirmModal.show("확인", responseData.resultMsg);
		        $("#confirmModal").find(".confirm").off("click").on("click", function(e) {
		            e.currentTarget.blur();

		            (async function() {
		                try {
		                    var result = await $.ajax({
		                        url : contextRoot + "/commissioned/commissioned/comprehensive/sumResult/HwakjeongCalcel.do",
		                        data : {
		                        	...item,
		                        	s_pyeonggaGb	: $('#commissionedSumResult').find("#s_pyeonggaGb").val()
		                        },
		                        type : "post",
		                        dataType : "json"
		                    });
		                    await commissionedSumResult.cancelCallback02(result);
		                } catch (error) {
		                	console.error("확정 취소에 실패:", error);
		    		        dangerModal.show("오류", "확정 취소 중 오류가 발생했습니다.");
		                }
		            })(); // 즉시실행 async 함수로 감싸줌
		        });
		    } else {
		        dangerModal.show("확인", responseData.resultMsg);
		    }
		},

		cancelCallback02 : async function(responseData) {
			
		    try {
		        if (responseData.resultCode == "0") {
		            await alertModal.show("확인", responseData.resultMsg);
		            setTimeout(function() {
		            	commissionedSumResult.selectList01();
		            }, 100);
		        } else {
		            await dangerModal.show("확인", responseData.resultMsg);
		        }
		    } catch (error) {
		    	console.error("확정 취소에 실패:", error);
		        dangerModal.show("오류", "확정 취소 중 오류가 발생했습니다.");
		    }
		},
		
		//--------------------------------------------------- 
		// Excel 저장
		//---------------------------------------------------
		excel01 : function() {
			if (commissionedSumResult.grid01.data.items.length == 0) {
				warningModal.show("확인", "저장할 데이터가 없습니다.");
			} else {
							
				exportExcelForGrid("임관종합평가 결과목록", commissionedSumResult.grid01.getColumns(), commissionedSumResult.dataView01.getItems(), commissionedSumResult.menuInfo);
			
			}
		},
}
</script>