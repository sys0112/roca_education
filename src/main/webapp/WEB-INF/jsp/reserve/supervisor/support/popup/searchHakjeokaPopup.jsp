<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 후보생 검색 모달 (hakjeok_p) -->
<div class="modal fade" id="searchHakjeokaModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">후보생 검색</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
						  <!-- 라벨 -->
						  <div class="col-auto">
						    <label class="col-form-label fw-bold mb-0">성명/번호</label>
						  </div>
						
						  <!-- 입력창 -->
						  <div class="col-auto">
						    <input type="text" class="form-control form-control-sm" placeholder="성명/번호 입력..." name="s_sagwanNo" id="s_sagwanNo" />
						  </div>
						
						  <!-- 버튼 -->
						  <div class="col-auto">
						    <button type="button" class="btn btn-sm btn-outline-primary" name="btnSearch" id="btnSearch">
						      검색
						    </button>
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
							<div class="col-12 d-flex" id="searchHakjeokaModal-myContainer">
								<div id="searchHakjeokaModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchHakjeokaModal-pagination" class="tui-pagination"></div>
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
	$("#searchHakjeokaModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		searchHakjeokaModal.initGrid();

		//---------------------------------------------------
		// 검색조건 select 설정
		//---------------------------------------------------
		// 과정구분
	    $('#searchHakjeokaModal').find('#s_gwajeongGb').setCommonCodeList({
		     daeCd       : 'DC010'
	 	    ,sayongYn	 : 'Y'
 		    ,item02	 	 : 'Y'
	      	,optionLabel : '전체'
	      	,defaultValue: `\${(searchHakjeokaModal.paramItem.gwajeongGb) ? searchHakjeokaModal.paramItem.gwajeongGb : ""}`	// 파라미터의 과정구분 값으로 설정
		});
		// 권역
	    $('#searchHakjeokaModal').find('#s_gwonyeokGb').setCommonCodeList({
		     daeCd       : 'RA010'
		    ,optionLabel : "전체"
	      	,defaultValue: `\${(searchHakjeokaModal.paramItem.gwonyeokGb) ? searchHakjeokaModal.paramItem.gwonyeokGb : ""}`	// 파라미터의 권역 값으로 설정
		});
		// 학적상태
	    $('#searchHakjeokaModal').find('#s_hakjeoksangtae').setCommonCodeList({
		     daeCd       : 'DC060'
	 	    ,sayongYn	 : 'Y'
	      	,optionLabel : '전체'
	      	,defaultValue: "11"
		});
		// 학군단
	    $('#searchHakjeokaModal').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#searchHakjeokaModal').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
	      	,defaultValue: `\${(searchHakjeokaModal.paramItem.hakgundanCd) ? searchHakjeokaModal.paramItem.hakgundanCd : ""}`		// 파라미터의 학군단 값으로 설정
		});

		// 검색조건 있으면 조회
		if ($("#searchHakjeokaModal").find("input[name=s_sagwanNo]").val()) {
			//searchHakjeokaModal.selectList();
		} else {
			// 그리드 초기화
			searchHakjeokaModal.initGrid();
		}
		$("#searchHakjeokaModal").find("input[name=s_sagwanNo]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchHakjeokaModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchHakjeokaModal').on('hidden.bs.modal', function() {
    	searchHakjeokaModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 권역 변경
	$('#searchHakjeokaModal').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#searchHakjeokaModal').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#searchHakjeokaModal').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});

    // 조회
	$("#searchHakjeokaModal").find("#btnSearch").on("click", function() {
		searchHakjeokaModal.selectList();
	});
});

//==================================================
// 장비/교보재 현황 검색 모달 인스턴스 변수
//==================================================
var searchHakjeokaModal = {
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
		  	{id: "no"				,name: "No."	,field: "no"				,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "pGunbeon"			,name: "군번"		,field: "pGunbeon"			,minWidth: 100	,cssClass: ""			,resizable: false	,sortable: false},
		  	{id: "pKname"			,name: "성명"		,field: "pKname"			,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "pSexNm"			,name: "성별"		,field: "pSexNm"			,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "pSosokBudaeNm"	,name: "소속부대"	,field: "pSosokBudaeNm"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "pJikchaekNm"		,name: "직책"		,field: "pJikchaekNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "pGyegeupNm"		,name: "계급"		,field: "pGyegeupNm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchHakjeokaModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchHakjeokaModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 10
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		// 총 건수 초기화
		$('#searchHakjeokaModal').find('#rowCnt').text("총 0 건");
		
		// wire up model events to drive the grid
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#searchHakjeokaModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchHakjeokaModal").find(".confirm").trigger("click");
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/reserve/trainee/personal/info/selectHakjeokPopup.do",
				data : {
					s_userNm	: $("#searchHakjeokaModal").find("#s_sagwanNo").val(),
				},
				success : searchHakjeokaModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		console.log(resultList,"zzxx");
		// 그리드 초기화
		searchHakjeokaModal.initGrid();
		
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
			warningModal.show("확인", "후보생을 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		searchHakjeokaModal.returnItem = {
			pHakbeon 		: gridCommon.data.items[activeRow].pHakbeon,		// 과정구분
			pKname 			: gridCommon.data.items[activeRow].pKname,	// 과정구분명
			pSosokBudaeNm 	: gridCommon.data.items[activeRow].pSosokBudaeNm,	// 과정구분명
			pGyegeupNm 		: gridCommon.data.items[activeRow].pGyegeupNm,	// 과정구분명
			pGunbeon		: gridCommon.data.items[activeRow].pGunbeon,
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchHakjeokaModal.initGrid();
		
		$("#searchHakjeokaModal").find("#s_gwajeongGb").val(""),
		$("#searchHakjeokaModal").find("#s_gwonyeokGb").val(""),
		$("#searchHakjeokaModal").find("#s_gisu").val(""),
		$("#searchHakjeokaModal").find("#s_hakjeoksangtae").val(""),
		$("#searchHakjeokaModal").find("#s_hakgundanCd").val(""),
		$("#searchHakjeokaModal").find("#s_sagwanNo").val(""),
		searchHakjeokaModal.paramItem = {};
		searchHakjeokaModal.returnItem = {};
	}
};
	
</script>
