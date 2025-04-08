<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 후보생 검색 모달 (hakjeok_p) -->
<div class="modal fade" id="searchCadetModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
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
							<div class="col-sm-auto" style="padding-right: 0px;">
								<div class="text-end" style="margin-bottom: 14px;">과정구분</div>
								<div class="text-end">학적상태</div>
							</div>
							<div class="col-sm-auto">
								<div class="mb-1">
									<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
								</div>
								<div class="">
									<select class="form-select form-select-sm" name="s_hakjeoksangtae" id="s_hakjeoksangtae" title="학적상태 선택"></select>
								</div>
							</div>
							<div class="col-sm-auto" style="padding-right: 0px;">
								<div class="text-end" style="margin-bottom: 14px;">권역</div>
								<div class="text-end">학군단</div>
							</div>
							<div class="col-sm-auto">
								<div class="mb-1">
									<select class="form-select form-select-sm" name="s_gwonyeokGb" id="s_gwonyeokGb" title="권역 선택"></select>
								</div>
								<div class="">
									<select class="form-select form-select-sm" name="s_hakgundanCd" id="s_hakgundanCd" title="학군단 선택"></select>
								</div>
							</div>
							<div class="col-sm-auto" style="padding-right: 0px;">
								<div class="text-end" style="margin-bottom: 14px;">기수</div>
								<div class="text-end">성명/번호</div>
							</div>
							<div class="col-sm-auto" style="width: 130px;">
								<div class="mb-1">
									<input type="text" class="form-control form-control-sm" placeholder="기수 입력..." name="s_gisu" id="s_gisu" />
								</div>
								<div class="">
									<input type="text" class="form-control form-control-sm" placeholder="성명/번호 입력..." name="s_sagwanNo" id="s_sagwanNo" />
								</div>
							</div>
							<div class="col-sm">
								<div class="" style="margin-bottom: 14px;">
								<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSearch" id="btnSearch">검색</button>	
								</div>
								<div class="">&nbsp;</div>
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
							<div class="col-12 d-flex" id="searchCadetModal-myContainer">
								<div id="searchCadetModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchCadetModal-pagination" class="tui-pagination"></div>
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
	$("#searchCadetModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		searchCadetModal.initGrid();

		//---------------------------------------------------
		// 검색조건 select 설정
		//---------------------------------------------------
		// 과정구분
	    $('#searchCadetModal').find('#s_gwajeongGb').setCommonCodeList({
		     daeCd       : 'DC010'
	 	    ,sayongYn	 : 'Y'
 		    ,item02	 	 : 'Y'
	      	,optionLabel : '전체'
	      	,defaultValue: `\${(searchCadetModal.paramItem.gwajeongGb) ? searchCadetModal.paramItem.gwajeongGb : ""}`	// 파라미터의 과정구분 값으로 설정
		});
		// 권역
	    $('#searchCadetModal').find('#s_gwonyeokGb').setCommonCodeList({
		     daeCd       : 'RA010'
		    ,optionLabel : "전체"
	      	,defaultValue: `\${(searchCadetModal.paramItem.gwonyeokGb) ? searchCadetModal.paramItem.gwonyeokGb : ""}`	// 파라미터의 권역 값으로 설정
		});
		// 학적상태
	    $('#searchCadetModal').find('#s_hakjeoksangtae').setCommonCodeList({
		     daeCd       : 'DC060'
	 	    ,sayongYn	 : 'Y'
	      	,optionLabel : '전체'
	      	,defaultValue: "11"
		});
		// 학군단
	    $('#searchCadetModal').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#searchCadetModal').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
	      	,defaultValue: `\${(searchCadetModal.paramItem.hakgundanCd) ? searchCadetModal.paramItem.hakgundanCd : ""}`		// 파라미터의 학군단 값으로 설정
		});

		// 검색조건 있으면 조회
		if ($("#searchCadetModal").find("input[name=s_sagwanNo]").val()) {
			//searchCadetModal.selectList();
		} else {
			// 그리드 초기화
			searchCadetModal.initGrid();
		}
		$("#searchCadetModal").find("input[name=s_sagwanNo]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchCadetModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchCadetModal').on('hidden.bs.modal', function() {
    	searchCadetModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 검색조건: 권역 변경
	$('#searchCadetModal').find('#s_gwonyeokGb').on("change", function(e) {
		// 학군단 select 설정
	    $('#searchCadetModal').find('#s_hakgundanCd').setCommonCodeList({
	        url  	     : contextRoot + "/rntc/rntc/mng/rntcMng/selectRntcList.do"
	        ,valueField  : 'hakgundanCd'
	        ,labelField  : 'hakgundanNm'
	        ,s_gwonyeokGb: $('#searchCadetModal').find("#s_gwonyeokGb").val()
		    ,optionLabel : "전체"
		});
	});

    // 조회
	$("#searchCadetModal").find("#btnSearch").on("click", function() {
		searchCadetModal.selectList();
	});
});

//==================================================
// 장비/교보재 현황 검색 모달 인스턴스 변수
//==================================================
var searchCadetModal = {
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
		  	{id: "gwajeongGbNm"		,name: "과정구분"	,field: "gwajeongGbNm"		,minWidth: 100	,cssClass: ""			,resizable: false	,sortable: false},
		  	{id: "gisu"				,name: "기수"		,field: "gisu"				,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "seonbalGisu"		,name: "선발기수"	,field: "seonbalGisu"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sagwanNo"			,name: "후보생번호",field: "sagwanNo"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "kname"			,name: "성명"		,field: "kname"				,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgundanNm"		,name: "학군단"	,field: "hakgundanNm"		,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "birthDt"			,name: "생년월일"	,field: "birthDt"			,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daehakNm"			,name: "대학"		,field: "daehakNm"			,minWidth: 120	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "hakjeoksangtaeNm"	,name: "학적상태"	,field: "hakjeoksangtaeNm"	,minWidth: 	80	,cssClass: "text-center",resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchCadetModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchCadetModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 10
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		// 총 건수 초기화
		$('#searchCadetModal').find('#rowCnt').text("총 0 건");
		
		// wire up model events to drive the grid
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#searchCadetModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchCadetModal").find(".confirm").trigger("click");
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/common/selectCadetList.do",
				data : {
					s_gwajeongGb	: $("#searchCadetModal").find("#s_gwajeongGb").val(),
					s_gwonyeokGb    : $("#searchCadetModal").find("#s_gwonyeokGb").val(),
					s_gisu			: $("#searchCadetModal").find("#s_gisu").val(),
					s_hakjeoksangtae: $("#searchCadetModal").find("#s_hakjeoksangtae").val(),
					s_hakgundanCd	: $("#searchCadetModal").find("#s_hakgundanCd").val(),
					s_sagwanNo    	: $("#searchCadetModal").find("#s_sagwanNo").val(),
				},
				success : searchCadetModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchCadetModal.initGrid();
		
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
		searchCadetModal.returnItem = {
			gwajeongGb 		: gridCommon.data.items[activeRow].gwajeongGb,		// 과정구분
			gwajeongGbNm 	: gridCommon.data.items[activeRow].gwajeongGbNm,	// 과정구분명
			gisu 			: gridCommon.data.items[activeRow].gisu,			// 기수
			seonbalGisu 	: gridCommon.data.items[activeRow].seonbalGisu,		// 선발기수
			sagwanNo 		: gridCommon.data.items[activeRow].sagwanNo,		// 후보생번호
			kname			: gridCommon.data.items[activeRow].kname,			// 한글이름
			ename			: gridCommon.data.items[activeRow].ename,			// 영문이름
			cname 			: gridCommon.data.items[activeRow].cname,			// 한자이름
			juminNo 		: gridCommon.data.items[activeRow].juminNo,			// 주민번호
			hakgundanCd 	: gridCommon.data.items[activeRow].hakgundanCd,		// 학군단코드
			hakgundanNm 	: gridCommon.data.items[activeRow].hakgundanNm,		// 학군단명
			daehakCd 		: gridCommon.data.items[activeRow].daehakCd,		// 대학코드
			daehakNm 		: gridCommon.data.items[activeRow].daehakNm,		// 대학명
			hakbeon 		: gridCommon.data.items[activeRow].hakbeon,			// 학번
			haknyeon 		: gridCommon.data.items[activeRow].haknyeon,		// 학년
			birthDt 		: gridCommon.data.items[activeRow].birthDt,			// 생년월일
			hakgwaCd 		: gridCommon.data.items[activeRow].hakgwaCd,		// 학과코드
			hakgwaNm 		: gridCommon.data.items[activeRow].hakgwaNm,		// 학과명
			sexCd 			: gridCommon.data.items[activeRow].sexCd,			// 성별코드
			sexNm			: gridCommon.data.items[activeRow].sexNm,			// 성별명
			hakjeoksangtae 	: gridCommon.data.items[activeRow].hakjeoksangtae,	// 학적상태
			hakjeoksangtaeNm: gridCommon.data.items[activeRow].hakjeoksangtaeNm,// 학적상태명
			gwonyeokGb 		: gridCommon.data.items[activeRow].gwonyeokGb,		// 권역
			gwonyeokGbNm 	: gridCommon.data.items[activeRow].gwonyeokGbNm,	// 권역명
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchCadetModal.initGrid();
		
		$("#searchCadetModal").find("#s_gwajeongGb").val(""),
		$("#searchCadetModal").find("#s_gwonyeokGb").val(""),
		$("#searchCadetModal").find("#s_gisu").val(""),
		$("#searchCadetModal").find("#s_hakjeoksangtae").val(""),
		$("#searchCadetModal").find("#s_hakgundanCd").val(""),
		$("#searchCadetModal").find("#s_sagwanNo").val(""),
		searchCadetModal.paramItem = {};
		searchCadetModal.returnItem = {};
	}
};
	
</script>
