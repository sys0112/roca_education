<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교관/훈육관 권한 부여 모달 -->
<div class="modal fade" id="copyRegisterTaskInstructorModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" id="copyRegisterTaskInstructorModalTitle"></h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form class="form-valid" name="copyRegisterTaskInstructorForm" id="copyRegisterTaskInstructorForm">
					<!-- 상단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row mb-2">
								<div class="col-sm-4">
									<label for="s_gwajeongGb" class="form-label">과정구분</label>
									<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
								</div>
								<div class="col-sm-4">
									<label for="s_year" class="form-label">훈련년도</label>
									<input type="number" size="4" maxlength="4" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="훈련년도 선택" />
								</div>
								<div class="col-sm-4">
									<label for="s_hunryeonChasu" class="form-label">훈련명</label>
									<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택"></select>
								</div>
								<div class="col-sm">
									<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSearch" id="btnSearch">조회</button>	
								</div>
							</div>
						</div>
					</div>
					
					<!-- 하단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row mb-1">
								<div class="col-sm-12">
									<div class="row align-items-center mb-2">
										<div class="col-sm-6 d-flex">
											<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
											<div class="ms-1">과정별 평가과목</div>
										</div>
										<div class="col text-end" id="rowCnt">총 0 건</div>
									</div>
									<div class="row align-items-center">
										<div class="col-12 d-flex" id="copyRegisterTaskInstructorModal-myContainer">
											<div id="copyRegisterTaskInstructorModal-myGrid" class="slick-container alpine-theme w-100"></div>
										</div>
										<div id="copyRegisterTaskInstructorModal-pagination" class="tui-pagination"></div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</form>

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-primary confirm">과제 및 점검표 복사</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#copyRegisterTaskInstructorModal").on('shown.bs.modal', function() {
		const param = copyRegisterTaskInstructorModal.paramItem;
		// 1. input 값 세팅
		$('#s_year').val(param.g_year);
		$('#s_gwajeongGb').val(param.g_gwajeongGb).trigger('change');
		setTimeout(() => {
			$('#s_hunryeonChasu').val(param.g_hunryeonChasu);
		}, 300);
		
		// 그리드 초기화
		copyRegisterTaskInstructorModal.initGrid();

		// 조회
		copyRegisterTaskInstructorModal.selectList();
	});
	
	// 과정구분
    $('#copyRegisterTaskInstructorModal').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#copyRegisterTaskModal').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
	        	,s_year      : $('#copyRegisterTaskInstructorModal').find("#s_year").val()
		        ,s_gwajeongGb: $('#copyRegisterTaskInstructorModal').find("#s_gwajeongGb").val()
			});
   		}
	});
 	// 검색조건: 기준 연도 변경
	$('#copyRegisterTaskInstructorModal').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#copyRegisterTaskInstructorModal').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
        	,s_year      : $('#copyRegisterTaskInstructorModal').find("#s_year").val()
	        ,s_gwajeongGb: $('#copyRegisterTaskInstructorModal').find("#s_gwajeongGb").val()
		});
	});
	// 검색조건: 기준 과정구분 변경
	$('#copyRegisterTaskInstructorModal').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#copyRegisterTaskInstructorModal').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
	        ,labelField  : 'hunryeonNm'
        	,s_year      : $('#copyRegisterTaskInstructorModal').find("#s_year").val()
	        ,s_gwajeongGb: $('#copyRegisterTaskInstructorModal').find("#s_gwajeongGb").val()
		});
	});
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#copyRegisterTaskInstructorModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#copyRegisterTaskInstructorModal').on('hidden.bs.modal', function() {
    	copyRegisterTaskInstructorModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
 	// 복사 버튼
    $("#copyRegisterTaskInstructorModal").find(".confirm").on('click', function() {
    	copyRegisterTaskInstructorModal.confirm();
    });
});

//==================================================
// 교관/훈육관 권한 부여 모달 인스턴스 변수
//==================================================
var copyRegisterTaskInstructorModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : null,

	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
		
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		return true;
	},
	
	//---------------------------------------------------
	// 파라미터 변수 설정
	//---------------------------------------------------
	setParamItem : function(item) {
		copyRegisterTaskInstructorModal.paramItem = item;
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = gridCommon.getHeader();
	    var headerColumnWidthDiff = gridCommon.getHeaderColumnWidthDiff();
	    const columns = gridCommon.getColumns();

		var preHeaderPanelElm = gridCommon.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${gridCommon.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#copyRegisterTaskInstructorModal").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#copyRegisterTaskInstructorModal").find("#" + m.id + "_colspan")[0]);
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
		        	var info = {"id": m.id, "left": $("#"+ gridCommon.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ gridCommon.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ gridCommon.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	//---------------------------------------------------
	// 그리드 초기화
	//---------------------------------------------------
	initGrid : function() {
		if (dataViewCommon) dataViewCommon.destroy();
		if (gridCommon) gridCommon.destroy();
		
		// checkboxSelector 생성
		checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });
		
		columnsCommon = [
		  	{id: "nyeondo"				,name: "연도"		,field: "nyeondo"			,minWidth:  80	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "hunryeonNm"			,name: "훈련명"	,field: "hunryeonNm"		,minWidth: 140	,resizable: true	,sortable: false},
		  	{id: "startDt"				,name: "시작기간"	,field: "startDt"			,minWidth: 60	,resizable: true	,sortable: false	,columnGroup: "훈련기간"	,columnGroupText: "훈련기간"	,headerColspan: true},
		  	{id: "endDt"				,name: "종료기간"	,field: "endDt"				,minWidth: 60	,resizable: true	,sortable: false	,columnGroup: "훈련기간"	,columnGroupText: "훈련기간"	,headerColspan: true},
		  	checkboxSelector01.getColumnDefinition(),
		  	{id: "gwajeNo"				,name: "과제"		,field: "gwajeNo"			,minWidth: 60	,resizable: true	,sortable: false},
		  	{id: "sebugwajeNmF"			,name: "세부과제"	,field: "sebugwajeNmF"		,minWidth: 140	,resizable: true	,sortable: false},
		  	{id: "baejeom"				,name: "배점"		,field: "baejeom"			,minWidth: 80	,resizable: true	,sortable: false},
		  	{id: "inputMethodNm"		,name: "입력방법"	,field: "inputMethodNm"		,minWidth: 80	,resizable: true	,sortable: false},
		  	{id: "pyeonggaMethodNm"		,name: "평가방법"	,field: "pyeonggaMethodNm"	,minWidth: 80	,resizable: true	,sortable: false},
		  	{id: "pyeonggaGbNm"			,name: "평가구분"	,field: "pyeonggaGbNm"		,minWidth: 80	,resizable: true	,sortable: false},
		  	{id: "gamjeomYn"			,name: "가감점"	,field: "gamjeomYn"			,minWidth: 80	,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#copyRegisterTaskInstructorModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
		gridCommon.registerPlugin(checkboxSelector01);
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		// 페이징 처리
	    paginationCommon = new tui.Pagination('#copyRegisterTaskInstructorModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 5
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	 	// 헤더 grouping 함수 있는 경우 실행
	    if (copyRegisterTaskInstructorModal.createHeaderRow01) copyRegisterTaskInstructorModal.createHeaderRow01();	
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#copyRegisterTaskInstructorModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
		});
		// 헤더 grouping 관련 다시 그리기
		gridCommon.onRendered.subscribe(function (e, args) {
			copyRegisterTaskInstructorModal.createHeaderRow01();
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectInstructorAuthList.do",
				data : {},
				success : copyRegisterTaskInstructorModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		copyRegisterTaskInstructorModal.initGrid();
		
		var data = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < data.length; i++){
			data[i].stat = "R";
			data[i].id = "id_" + i;
			data[i].no = i + 1;
			data[i].sort = data[i].sort || "";	// 숫자형 컬럼값 문자형으로 변환
		}
		dataViewCommon.beginUpdate();
		dataViewCommon.setItems(data);
		dataViewCommon.endUpdate();
		
		gridCommon.setFocus();
		gridCommon.invalidate();
	},
	
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		copyRegisterTaskInstructorModal.initGrid();

		copyRegisterTaskInstructorModal.returnItem = null;
	},
	
};
	
</script>
