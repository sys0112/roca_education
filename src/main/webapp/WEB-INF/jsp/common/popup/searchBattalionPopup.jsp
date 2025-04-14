<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교육대대 검색 모달 (daedae_p) -->
<div class="modal fade" id="searchBattalionModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교육대대 검색</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-2 text-end" style="padding-right: 0px;">대대명</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_daedaeCd" id="s_daedaeCd" title="대대명 선택"></select>
							</div>
							<div class="col-sm">
								<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSearch" id="btnSearch">검색</button>	
							</div>
						</div>
					</div>
				</div>
				
				<!-- 리스트 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center mb-2">
							<div class="col text-end" id="rowCnt">총 0 건</div>
						</div>
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="searchBattalionModal-myContainer">
								<div id="searchBattalionModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchBattalionModal-pagination" class="tui-pagination"></div>
						</div>
					</div>
				</div>		

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">취소</button>
				<button type="button" class="btn btn-primary confirm">확인</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#searchBattalionModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		searchBattalionModal.initGrid();

		//---------------------------------------------------
		// 검색조건 select 설정
		//---------------------------------------------------
		// 대대명
	    $('#searchBattalionModal').find('#s_daedaeCd').setCommonCodeList({
	        url  	     : contextRoot + "/education/education/training/createTrainingBattalion/selectBattalionList.do"
	        ,valueField  : 'daedaeCd'
	        ,labelField  : 'daedaeNm'
	        ,s_year		 : searchBattalionModal.paramItem.s_nyeondo
	        ,s_gwajeongGb: searchBattalionModal.paramItem.s_gwajeongGb
	        ,s_chasu	 : searchBattalionModal.paramItem.s_chasu
	        ,s_daedaeGb  : "01"
		    ,optionLabel : "전체"
	      	,defaultValue: `\${(searchBattalionModal.paramItem.s_daedaeCd) ? searchBattalionModal.paramItem.s_daedaeCd : ""}`	// 파라미터의 대대 값으로 설정
   		    ,callbackFunc : function() {
   				// 조회
   				searchBattalionModal.selectList();
   		    }
		});
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchBattalionModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchBattalionModal').on('hidden.bs.modal', function() {
    	searchBattalionModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
    // 조회
	$("#searchBattalionModal").find("#btnSearch").on("click", function() {
		searchBattalionModal.selectList();
	});
});

//==================================================
// 교육대대 검색 모달 인스턴스 변수
//==================================================
var searchBattalionModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : {},

	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : {},
		
	//---------------------------------------------------
	// Formatter 함수
	//---------------------------------------------------
	TaskNameFormatter01 : function(row, cell, value, columnDef, dataContext) {
		if (value == null || value == undefined || dataContext === undefined) { return ""; }

	  	var spacer = "";

	  	if (columnDef.field == "daedaeNm") {
	  		spacer = `<span style='display:inline-block;height:1px;width:\${15 * (parseInt(dataContext["daedaeGb"].substr(1,1)) - 1)}px'></span>`;
	  	} 

	  	return spacer + value;
	},

	//---------------------------------------------------
	// 그리드 초기화
	//---------------------------------------------------
	initGrid : function() {
		if (dataViewCommon) dataViewCommon.destroy();
		if (gridCommon) gridCommon.destroy();

		// 헤더 높이 조절
		optionsCommon.headerHeight = headerHeight;		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널

		columnsCommon = [
		  	{id: "no"			,name: "No."		,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "daedaeNm"		,name: "대대/중대명"	,field: "daedaeNm"	,minWidth: 200	,cssClass: ""			,resizable: false	,sortable: false	,formatter: searchBattalionModal.TaskNameFormatter01},
		  	{id: "daedaeGbNm"	,name: "구분"			,field: "daedaeGbNm",minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daedaeCd"		,name: "대대코드"		,field: "daedaeCd"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchBattalionModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchBattalionModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 10
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		// 총 건수 초기화
		$('#searchBattalionModal').find('#rowCnt').text("총 0 건");
		
		// wire up model events to drive the grid
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#searchBattalionModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchBattalionModal").find(".confirm").trigger("click");
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		// 파라미터로 받은 item에 검색조건 선택값 추가
		searchBattalionModal.paramItem.s_daedaeCd = $('#searchBattalionModal').find('#s_daedaeCd').val();
		
		var ajaxOption = {
				url : contextRoot + "/common/selectSodaeList.do",
				data : searchBattalionModal.paramItem,
				success : searchBattalionModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchBattalionModal.initGrid();
		
		var data = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < data.length; i++){
			data[i].stat = "R";
			data[i].id = "id_" + i;
			data[i].no = i + 1;
			data[i].sort = (data[i].sort) ? data[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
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
		if (gridCommon.activeRow === undefined || gridCommon.activeRow === null) {
			warningModal.show("확인", "소대를 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		if (gridCommon.data.items[activeRow].daedaeGb != "03") {
			warningModal.show("확인", "소대를 선택하십시오.");
			return false;
		}

		// 리턴값 설정
		searchBattalionModal.returnItem = {
			daedaeGb 	: gridCommon.data.items[activeRow].daedaeGb,		// 대대구분
			daedaeGbNm 	: gridCommon.data.items[activeRow].daedaeGbNm,		// 대대구분명
			daedaeCd 	: gridCommon.data.items[activeRow].daedaeCd,		// 대대코드
			daedaeNm 	: gridCommon.data.items[activeRow].daedaeNm,		// 대대명
			daedaeNmF 	: gridCommon.data.items[activeRow].daedaeNmF,		// 대대명(Full Name)
			datasource	: gridCommon.data.items[activeRow].datasource,	// 분대 selectbox datasource JSON
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchBattalionModal.initGrid();
		
		searchBattalionModal.paramItem = {};
		searchBattalionModal.returnItem = {};
	}
};
	
</script>
