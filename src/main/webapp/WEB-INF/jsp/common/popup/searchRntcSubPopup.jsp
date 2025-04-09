<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 분리학군단검색 모달 (hakgundan_sub_p) -->
<div class="modal fade" id="searchRntcSubModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">학군단 검색</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-1 text-end" style="padding-right: 0px;">권역</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역 선택"></select>
							</div>
							<div class="col-sm-auto text-end" style="padding-right: 0px;">학군단</div>
							<div class="col-sm-4">
								<input type="text" class="form-control form-control-sm" placeholder="학군단 입력..." name="s_hakgundanNm" id="s_hakgundanNm" />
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
							<div class="col-12 d-flex" id="searchRntcSubModal-myContainer">
								<div id="searchRntcSubModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchRntcSubModal-pagination" class="tui-pagination"></div>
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
	$("#searchRntcSubModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		searchRntcSubModal.initGrid();

		//---------------------------------------------------
		// 검색조건 select 설정
		//---------------------------------------------------
		// 권역
	    $('#searchRntcSubModal').find('#s_gwonyeokGb').setCommonCodeList({
		     daeCd       : 'RA010'
		    ,sayongYn	 : "Y"
		    ,optionLabel : "전체"
		});

		// 조회
		searchRntcSubModal.selectList();
		$("#searchRntcSubModal").find("input[name=s_hakgundanNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchRntcSubModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchRntcSubModal').on('hidden.bs.modal', function() {
    	searchRntcSubModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#searchRntcSubModal").find("#btnSearch").on("click", function() {
		searchRntcSubModal.selectList();
	});
});

//==================================================
// 분리학군단검색 모달 인스턴스 변수
//==================================================
var searchRntcSubModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : {},

	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : {},
		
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
		  	{id: "no"				,name: "No."	,field: "no"			,maxWidth:  60	,resizable: false	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gwonyeokNm"		,name: "권역"		,field: "gwonyeokNm"	,minWidth:  80	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "hakgundanNmSub"	,name: "학군단"	,field: "hakgundanNmSub",minWidth: 200	,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchRntcSubModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchRntcSubModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 5
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#searchRntcSubModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchRntcSubModal").find(".confirm").trigger("click");
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/common/selectRntcSubList.do",
				data : {
					s_gwonyeokGb : $('#searchRntcSubModal').find("#s_gwonyeokGb").val(),
					s_hakgundanNm: $('#searchRntcSubModal').find("#s_hakgundanNm").val(),
				},
				success : searchRntcSubModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchRntcSubModal.initGrid();
		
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
			warningModal.show("확인", "학군단을 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		searchRntcSubModal.returnItem = {
			hakgundanCd    : gridCommon.data.items[activeRow].hakgundanCd,
			hakgundanNm    : gridCommon.data.items[activeRow].hakgundanNm,
			gwonyeokGb 	   : gridCommon.data.items[activeRow].gwonyeokGb,
			gwonyeokGbNm   : gridCommon.data.items[activeRow].gwonyeokNm,
			daehakCd	   : gridCommon.data.items[activeRow].daehakCd,
			hakgundanCdSub : gridCommon.data.items[activeRow].hakgundanCdSub,
			hakgundanNmSub : gridCommon.data.items[activeRow].hakgundanNmSub,
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchRntcSubModal.initGrid();

		$("#searchRntcSubModal").find("#s_gwonyeokGb").val('');
		$("#searchRntcSubModal").find("#s_hakgundanNm").val('');
		searchRntcSubModal.returnItem = {};
		searchRntcSubModal.paramItem = {};
	}
};
	
</script>
