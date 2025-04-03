<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 장비/교보재 현황 검색 모달 (es_jangbi_p) -->
<div class="modal fade" id="searchEquipmentCurrentModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">장비 및 교보재 현황 검색</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-2 text-end" style="padding-right: 0px;">장비구분</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_jangbiGb" id="s_jangbiGb" title="장비구분 선택"></select>
							</div>
							<div class="col-sm-2 text-end" style="padding-right: 0px;">장비/교보재명</div>
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm" placeholder="장비/교보재명 입력..." name="s_name" id="s_name" />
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
							<div class="col-12 d-flex" id="searchEquipmentCurrentModal-myContainer">
								<div id="searchEquipmentCurrentModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchEquipmentCurrentModal-pagination" class="tui-pagination"></div>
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
	$("#searchEquipmentCurrentModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		searchEquipmentCurrentModal.initGrid();

		//---------------------------------------------------
		// 검색조건 select 설정
		//---------------------------------------------------
		// 장비구분
	    $('#searchEquipmentCurrentModal').find('#s_jangbiGb').setCommonCodeList({
		     daeCd       : 'ES020'
		    ,sayongYn	 : "Y"
	      	,optionLabel : '전체'
		});

		// 검색조건 있으면 조회
		if ($("#searchEquipmentCurrentModal").find("input[name=s_name]").val()) {
			searchEquipmentCurrentModal.selectList();
		} else {
			// 그리드 초기화
			searchEquipmentCurrentModal.initGrid();
		}
		$("#searchEquipmentCurrentModal").find("input[name=s_name]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchEquipmentCurrentModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchEquipmentCurrentModal').on('hidden.bs.modal', function() {
    	searchEquipmentCurrentModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#searchEquipmentCurrentModal").find("#btnSearch").on("click", function() {
		searchEquipmentCurrentModal.selectList();
	});
});

//==================================================
// 장비/교보재 현황 검색 모달 인스턴스 변수
//==================================================
var searchEquipmentCurrentModal = {
	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
		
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
		  	{id: "no"				,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "deungrokNo"		,name: "등록번호"	,field: "deungrokNo"	,minWidth: 120	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "jangbiGbNm"		,name: "장비구분"	,field: "jangbiGbNm"	,minWidth:  90	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jangbiBunryuNm"	,name: "장비분류"	,field: "jangbiBunryuNm",minWidth:  90	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jangbiNm"			,name: "장비명"	,field: "jangbiNm"		,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "suryang"			,name: "수량"		,field: "suryang"		,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "sayongYn"			,name: "사용"		,field: "sayongYn"		,maxWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Checkbox	,formatter: Slick.Formatters.Checkbox},
		  	{id: "bigo"				,name: "비고"		,field: "bigo"			,minWidth: 	80	,cssClass: ""			,resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchEquipmentCurrentModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchEquipmentCurrentModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 10
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		// 총 건수 초기화
		$('#searchEquipmentCurrentModal').find('#rowCnt').text("총 0 건");
		
		// wire up model events to drive the grid
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#searchEquipmentCurrentModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchEquipmentCurrentModal").find(".confirm").trigger("click");
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/education/support/equipment/registEquipment/selectEquipmentList.do",
				data : {
					s_jangbiGb		: $("#searchEquipmentCurrentModal").find("#s_jangbiGb").val(),
					s_name    		: $("#searchEquipmentCurrentModal").find("#s_name").val(),
					s_jangbiSangtae : "01",
				},
				success : searchEquipmentCurrentModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchEquipmentCurrentModal.initGrid();
		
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
			warningModal.show("확인", "교육장비/교보재를 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		searchEquipmentCurrentModal.returnItem = {
			deungrokNo 		: gridCommon.data.items[activeRow].deungrokNo,		// 등록번호
			jangbiCd 		: gridCommon.data.items[activeRow].jangbiCd,		// 장비코드
			jangbiBunryuCd 	: gridCommon.data.items[activeRow].jangbiBunryuCd,	// 장비분류코드
			jangbiBunryuNm 	: gridCommon.data.items[activeRow].jangbiBunryuNm,	// 장비분류명
			jangbiGb		: gridCommon.data.items[activeRow].jangbiGb,		// 장비구분코드
			jangbiGbNm		: gridCommon.data.items[activeRow].jangbiGbNm,		// 장비구분명
			jangbiNm 		: gridCommon.data.items[activeRow].jangbiNm,		// 장비명
			jangbiNo 		: gridCommon.data.items[activeRow].jangbiNo,		// 장비번호
			suryang 		: gridCommon.data.items[activeRow].suryang,			// 수량
			tongjeGb 		: gridCommon.data.items[activeRow].tongjeGb,		// 통제구분코드
			sayongYn 		: gridCommon.data.items[activeRow].sayongYn,		// 사용여부
			bigo 			: gridCommon.data.items[activeRow].bigo,			// 비고
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchEquipmentCurrentModal.initGrid();
		
		$("#searchEquipmentCurrentModal").find("#s_jangbiGb").val("");
		$("#searchEquipmentCurrentModal").find("#s_name").val("");
		searchEquipmentCurrentModal.returnItem = null;
	}
};
	
</script>
