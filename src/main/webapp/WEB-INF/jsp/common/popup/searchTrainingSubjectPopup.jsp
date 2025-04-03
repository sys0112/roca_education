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

<!-- 훈련별 개설과목 검색 모달 (ee_gaeseol_gwamok_p) -->
<div class="modal fade" id="searchTrainingSubjectModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">훈련별 개설과목 검색</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-2 text-end" style="padding-right: 0px;">훈련년도</div>
							<div class="col-sm-2">
								<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							</div>
							<div class="col-sm-2 text-end" style="padding-right: 0px;">과정구분</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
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
							<div class="col-12 d-flex" id="searchTrainingSubjectModal-myContainer">
								<div id="searchTrainingSubjectModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchTrainingSubjectModal-pagination" class="tui-pagination"></div>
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
	$("#searchTrainingSubjectModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		searchTrainingSubjectModal.initGrid();

		//---------------------------------------------------
		// 검색조건 select 설정
		//---------------------------------------------------
		// 과정구분
	    $('#searchTrainingSubjectModal').find('#s_gwajeongGb').setCommonCodeList({
		     daeCd       : 'DC010'
		    ,sayongYn	 : "Y"
		    ,item02	 	 : "Y"
	      	,optionLabel : '전체'
		});

		// 조회
		searchTrainingSubjectModal.selectList();
		$("#searchTrainingSubjectModal").find("input[name=s_gwamokNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchTrainingSubjectModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchTrainingSubjectModal').on('hidden.bs.modal', function() {
    	searchTrainingSubjectModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#searchTrainingSubjectModal").find("#btnSearch").on("click", function() {
		searchTrainingSubjectModal.selectList();
	});
});

//==================================================
// 훈련별 개설과목 검색 모달 인스턴스 변수
//==================================================
var searchTrainingSubjectModal = {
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
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,resizable: false	,sortable: false	,cssClass: 'text-center'},
		  	{id: "hunryeonNm"	,name: "훈련명"	,field: "hunryeonNm"	,minWidth: 130	,resizable: true	,sortable: false},
		  	{id: "gwajeongGbNm"	,name: "과정구분"	,field: "gwajeongGbNm"	,minWidth:  80	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gwamokGbNm"	,name: "과목구분"	,field: "gwamokGbNm"	,minWidth:  60	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gwamokNm"		,name: "과목명"	,field: "gwamokNm"		,minWidth: 130	,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchTrainingSubjectModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchTrainingSubjectModal-pagination', {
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
			$('#searchTrainingSubjectModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchTrainingSubjectModal").find(".confirm").trigger("click");
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/common/selectTrainingSubjectList.do",
				data : {
					s_year		: $("#searchTrainingSubjectModal").find("#s_year").val(),
					s_gwajeongGb: $("#searchTrainingSubjectModal").find("#s_gwajeongGb").val(),
				},
				success : searchTrainingSubjectModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchTrainingSubjectModal.initGrid();
		
		var data = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < data.length; i++){
			data[i].stat= "R";
			data[i].id 	= "id_" + i;
			data[i].no 	= i + 1;
			data[i].sort= (data[i].sort) ? data[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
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
			warningModal.show("확인", "과목을 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		searchTrainingSubjectModal.returnItem = {
			nyeondo 	: gridCommon.data.items[activeRow].nyeondo,
			gwajeongGb 	: gridCommon.data.items[activeRow].gwajeongGb,
			gwajeongGbNm: gridCommon.data.items[activeRow].gwajeongGbNm,
			chasu 		: gridCommon.data.items[activeRow].chasu,
			joGb 		: gridCommon.data.items[activeRow].joGb,
			hunryeonNm 	: gridCommon.data.items[activeRow].hunryeonNm,
			gwamokCd 	: gridCommon.data.items[activeRow].gwamokCd,
			gwamokNm 	: gridCommon.data.items[activeRow].gwamokNm,
			gwamokGbNm 	: gridCommon.data.items[activeRow].gwamokGbNm,
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchTrainingSubjectModal.initGrid();

		$("#searchTrainingSubjectModal").find("#s_gwajeongGb").val('');
		searchTrainingSubjectModal.returnItem = null;
	}
};
	
</script>
