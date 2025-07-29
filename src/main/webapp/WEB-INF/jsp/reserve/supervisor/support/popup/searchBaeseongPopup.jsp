<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 부서검색 모달 (buseo_p) -->
<div class="modal fade" id="searchBaeseongModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">일괄 배정관리</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form id="feeCalcForm">
					<div class="d-flex justify-content-between align-items-center mb-2">
					   검색 영역
						<div class="card mb-1">
						  <div class="card-body" style="padding: 8px; overflow-x: auto;">
						    <div class="d-flex align-items-center flex-nowrap gap-2" style="min-width: max-content;">
						      <label class="mb-0" style="width: 40px;">평가년도</label>
						      <input type="number" class="form-control form-control-sm" style="width: 60px;" name="s_year" id="s_year" title="연도" />
						
						      <label class="mb-0" style="width: 40px;">과정구분</label>
						      <select class="form-control form-control-sm" style="width: 60px;" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분"></select>
						
						      <label class="mb-0" style="width: 40px;">교육과정</label>
						      <select class="form-control form-control-sm" style="width: 60px;" name="s_hunryeonChasu" id="s_hunryeonChasu" title="교육과정"></select>
						
						      <label class="mb-0" style="width: 60px;">건물코드</label>
						      <select class="form-control form-control-sm" style="width: 60px;" name="s_geonmulCd" id="s_geonmulCd" title="건물코드"></select>
						    </div>
						  </div>
						</div>
					</div>
				</form>
				<!-- <form id="feeCalcForm" class="mb-2">
				  <div class="card mb-1">
				    <div class="card-body" style="padding: 8px; overflow-x: auto;">
				      <div class="d-flex align-items-center flex-nowrap gap-2" style="min-width: max-content;">
				        <label class="mb-0" style="width: 40px;">평가년도</label>
				        <input type="number" class="form-control form-control-sm" style="width: 60px;" name="s_year" title="연도" />
				
				        <label class="mb-0" style="width: 40px;">과정구분</label>
				        <select class="form-control form-control-sm" style="width: 60px;" name="s_gwajeongGb" title="과정구분"></select>
				
				        <label class="mb-0" style="width: 40px;">교육과정</label>
				        <select class="form-control form-control-sm" style="width: 60px;" name="s_hunryeonChasu" title="교육과정"></select>
				
				        <label class="mb-0" style="width: 60px;">건물코드</label>
				        <select class="form-control form-control-sm" style="width: 60px;" name="s_geonmulCd" title="건물코드"></select>
				      </div>
				    </div>
				  </div>
				</form> -->
				<!-- 텍스트 영역 -->
				<div class="d-flex justify-content-between align-items-center mb-2">
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px; overflow-x: auto;">
						  <div style="color: red;">
						    ※ 배정하고자 하는 호실을 선택하신 후 [배정] 버튼을 클릭하세요.
						  </div>
						  <div>
						    ※ 호실을 선택하신 후 해당 호실에 배정하고자 하는 성별을 선택하세요. (공용호실일 경우)
						  </div>
						  <div>
						    ※ 선택된 호실의 기준인원이 대상 교육생 인원 미만일 경우 배정하실 수 없습니다.
						  </div>
						</div>
					</div>
				</div>
				<!-- 배정인원 영역 -->
				<div class="d-flex justify-content-between align-items-center mb-2">
				   <!-- 상벌점 + 배점 + 등급 셀렉트 -->
				<div class="d-flex align-items-center gap-2 mb-2">
					  <label class="d-flex align-items-center mb-0 font-14 text-primary">
					  <i class="bx bx-right-arrow me-1"></i>현재 호실 선택
					
					  <i class="bx bx-play me-1 ms-1 text-success"></i>층선택
					  <select class="form-control form-control-sm ms-2 me-2" name="s_jechulGb" id="s_jechulGb" style="width: 80px;"></select>
					</label>
				
				</div>
				<div class="d-flex gap-1">
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnBeaseongCancel" id="btnBeaseongCancel" >
				      	 배정
				    </button>
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnCancel" id="btnCancel" data-bs-dismiss="modal">
				      	 닫기
				    </button>
				  </div>
				</div>
				
				<!-- 리스트 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<!-- <div class="row align-items-center mb-2">
							<div class="col text-end" id="rowCnt">총 0 건</div>
						</div> -->
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="searchBaeseongModal-myContainer">
								<div id="searchBaeseongModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchBaeseongModal-pagination" class="tui-pagination"></div>
						</div>
					</div>
				</div>		
				
				<!-- 미배정인원 영역 -->
				<div class="d-flex justify-content-between align-items-center mb-2">
				  <div>
				      <i class="bx bx-right-arrow me-1"></i> 대상 교육생
				  </div>
				  <!-- <div class="d-flex gap-1">
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnSet" id="btnSet">
				      	 초기화
				    </button>
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnSearch" id="btnSearch">
				      	 조회
				    </button>
				    <button type="button" class="btn btn-sm btn-outline-primary" name="btnBeaseongUpdate" id="btnBeaseongUpdate">
				       	 배정
				    </button>
				  </div> -->
				</div>
				
				
				<!-- 리스트 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<!-- <div class="row align-items-center mb-2">
							<div class="col text-end" id="rowCnt">총 0 건</div>
						</div> -->
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="searchBaeseongModal-myContainer2" style="height: 200px;">
								<div id="searchBaeseongModal-myGrid2" class="slick-container alpine-theme w-100" style="height: 100%;"></div>
							</div>
							<!-- <div id="searchBaeseongModal-pagination" class="tui-pagination"></div> -->
						</div>
					</div>
				</div>		
				
				

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">취소</button>
				<!-- <button type="button" class="btn btn-primary confirm">확인</button> -->
			</div>
		</div>
	</div>
</div>

<script>
//전역 변수 선언 위치 (여기에 추가)
/* var dataViewCommon;
var gridCommon;
var paginationCommon;
var columnsCommon;
var optionsCommon = {};  */

var dataViewCommon2;
var gridCommon2;
var columnsCommon2;
var optionsCommon2 = {};

let s_chksex = []; // 전역변수 선언

function SelectEditor(args) {
    var $input;
    var defaultValue;

    this.init = function () {
        $input = $("<select style='width: 100%;'></select>");
        PopulateSelect($input[0], args.column.dataSource, true);
        $input.appendTo(args.container);
        $input.focus();

        // select2 적용
        $input.select2({
            placeholder: '선택',
            allowClear: false,
            minimumResultsForSearch: Infinity,
            dropdownParent: $(args.container)  // 💡 모달 안에서도 select2 작동하게
        });
    };

    this.destroy = function () {
        $input.select2('destroy');
        $input.remove();
    };

    this.focus = function () {
        $input.select2('open');
    };

    this.loadValue = function (item) {
        defaultValue = item[args.column.field];
        $input.val(defaultValue).trigger("change");
    };

    this.serializeValue = function () {
        return $input.val();
    };

    this.applyValue = function (item, state) {
        item[args.column.field] = state;
    };

    this.isValueChanged = function () {
        return $input.val() !== defaultValue;
    };

    this.validate = function () {
        return {
            valid: true,
            msg: null
        };
    };

    this.init();
}
function SelectFormatter(row, cell, value, columnDef, dataContext) {
    if (!columnDef.dataSource || !Array.isArray(columnDef.dataSource)) return "";

    const matched = columnDef.dataSource.find(item => item.code == value);
    return matched ? matched.name : "";
}
function PopulateSelect(selectElement, data, includeEmptyOption) {
    if (includeEmptyOption) {
        selectElement.options.add(new Option("", ""));
    }

    data.forEach(function (item) {
        selectElement.options.add(new Option(item.name, item.code));
    });
}

$(function() {
	// 모달 팝업 열림 이벤트
	$("#searchBaeseongModal").on('shown.bs.modal', function() {
			const param = searchBaeseongModal.paramItem;
			console.log("paramp", param);
			// 1. input 값 세팅
			setInputFormat();
			
			const $modal = $('#searchBaeseongModal');
		    //find('#s_year').val(param.s_year);
		    $('#s_year').val(param.s_year);
		    const paramMap = searchBaeseongModal.paramItem || {};
		    s_chksex = paramMap.s_chksex || [];  // 전역 변수에 할당
		    
			searchBaeseongModal.initGrid();
			searchBaeseongModal.initGrid2();
	    // 과정구분 
		$('#searchBaeseongModal').find('#s_gwajeongGb').setCommonCodeList({
		     daeCd  	 : 'MA020'
		    ,sayongYn 	 : "Y"
		    ,callbackFunc : function() {
		    	//$modal.find('#s_gwajeongGb').val(param.s_gwajeongGb);
		    	$('#s_gwajeongGb').val(param.s_gwajeongGb);
		    	// 훈련명 조회
			    $('#searchBaeseongModal').find('#s_hunryeonChasu').setCommonCodeList({
			        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
			        ,valueField  : 'chasu'
			        ,labelField  : 'hunryeonNm'
			        ,s_year      : param.s_year
			        ,s_gwajeongGb: param.s_gwajeongGb
			        ,optionLabel : "기수 선택"
 		        	,callbackFunc: function () {
 		        		console.log("기수 파라미터 값:", param.s_hunryeonChasu);
 		        		console.log("기수 select 내용:", $('#s_hunryeonChasu').html());
 		        		setTimeout(function () {
	 		        		//console.log($('#s_hunryeonChasu').html());
			                //$modal.find('#s_hunryeonChasu').val(param.s_hunryeonChasu);
			                $('#s_hunryeonChasu').val(param.s_hunryeonChasu);
			               /*  searchBaeseongModal.selectList();
		 			 	   	searchBaeseongModal.selectList2();
		 					searchBaeseongModal.initGrid();
		 					searchBaeseongModal.initGrid2(); */ 
 		        		}, 50);
 	 		   		    
		            } 
				});
	   		}
		});
	    
		const geonmulOptions = [];
		$('#searchBaeseongModal').find('#dummySelectForCode').setCommonCodeList({
		    daeCd: 'CS180',
		    sayongYn: 'Y',
		    callback: function(list) {
		        list.forEach(item => {
		            geonmulOptions.push({ code: item.code, name: item.name });
		        });
		    }
		});
	 
	 	// 건물코드 셀렉트 박스 설정
	    $('#searchBaeseongModal').find('#s_geonmulCd').setCommonCodeList({
	        url 		 : contextRoot + "/reserve/supervisor/support/charge/selectSGeonmulCdList.do"
	       ,valueField 	 : 'geonmulCd'
	       ,labelField 	 : 'geonmulNm'
	   	   ,optionLabel  : "전체"
	   	   ,callbackFunc: function () {
	   		    //$modal.find('#s_geonmulCd').val(param.s_geonmulCd);
	   		 	$('#s_geonmulCd').val(param.s_geonmulCd);
	   		 /* 	searchBaeseongModal.selectList();
		 	   	searchBaeseongModal.selectList2();
				searchBaeseongModal.initGrid();
				searchBaeseongModal.initGrid2(); */
	   		}
	   	});
	 	
	/* 	$('#searchBaeseongModal').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
		    $('#searchBaeseongModal').find('#s_hunryeonChasu').setCommonCodeList({
		    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#searchBaeseongModal').find("#s_year").val()
		        ,s_gwajeongGb: $('#searchBaeseongModal').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
		});
		// 검색조건: 과정구분 변경
		$('#searchBaeseongModal').find("#s_gwajeongGb").on("change", function(e) {
			// 훈련명 select 설정
		    $('#searchBaeseongModal').find('#s_hunryeonChasu').setCommonCodeList({
		    	url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
		        ,s_year      : $('#searchBaeseongModal').find("#s_year").val()
		        ,s_gwajeongGb: $('#searchBaeseongModal').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
		}); */
		// 검색조건: 연도 변경
		$('#searchBaeseongModal').find("#s_year").on("change", function(e) {
			// 훈련명 select 설정
		    $('#searchBaeseongModal').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#searchBaeseongModal').find("#s_year").val()
		        ,s_gwajeongGb: $('#searchBaeseongModal').find("#s_gwajeongGb").val()
			});
		    searchBaeseongModal.selectList();
		 	searchBaeseongModal.selectList2();
		    
		});
		
		// 검색조건: 과정구분 변경
		$('#searchBaeseongModal').find("#s_gwajeongGb").on("change", function(e) {
			// 훈련명 select 설정
		    $('#searchBaeseongModal').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/reserve/supervisor/assessment/sumMng/selectHunryeonList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'hunryeonNm'
		        ,s_year      : $('#searchBaeseongModal').find("#s_year").val()
		        ,s_gwajeongGb: $('#searchBaeseongModal').find("#s_gwajeongGb").val()
			});
			
		    searchBaeseongModal.selectList();
		 	searchBaeseongModal.selectList2();
	
		});
		
		// 층선택 셀렉트 박스 설정
	 	$('#searchBaeseongModal').find("#s_geonmulCd").on("change", function(e) {
	 		console.log("zm", $('#searchBaeseongModal').find("#s_geonmulCd").val());
		    $('#searchBaeseongModal').find('#s_jechulGb').setCommonCodeList({
		        url 		 : contextRoot + "/reserve/supervisor/support/charge/selectSchengCdList.do"
		       ,s_geonmulCd	 : $('#searchBaeseongModal').find("#s_geonmulCd").val()
		       ,valueField 	 : 'num'
		       ,labelField 	 : 'numNm'
		   	   ,optionLabel  : "전체"
		   	});
		    searchBaeseongModal.selectList();
		 	searchBaeseongModal.selectList2();
		 	
	 	});
		
	 	$('#searchBaeseongModal').on("change", "#s_jechulGb", function () {
	 	    console.log("→ s_jechulGb 값이 변경됨:", $(this).val());
	 	  /*   searchBaeseongModal.selectList();
	 	   	searchBaeseongModal.selectList2(); */
	 	});
		
	 	
		
		//$modal.find('#s_hunryeonChasu').val(param.s_hunryeonChasu);

		
		
		// 그리드 초기화
		//searchBaeseongModal.initGrid();
		//searchBaeseongModal.initGrid2();
		//searchBaeseongModal.initGrid2();
		//searchBaeseongModal.selectFormList(param);
		// 조회
		//searchBaeseongModal.selectList(param);
		//searchBaeseongModal.selectList2(param);
		
		$("#searchBaeseongModal").find("input[name=s_buseoNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchBaeseongModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchBaeseongModal').on('hidden.bs.modal', function() {
    	searchBaeseongModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#searchBaeseongModal").find("#btnSearch").on("click", function() {
		const param = searchBaeseongModal.paramItem;
		console.log(param, "paradddd");
		//searchBaeseongModal.selectList2(param);
	});
	// 초기화
	$("#searchBaeseongModal").find("#btnSet").on("click", function() {
		searchBaeseongModal.setDatas();
	});
	// 배정취소
	$("#searchBaeseongModal").find("#btnBeaseongCancel").on("click", function() {
		searchBaeseongModal.cancelBeaseong();
	});
	// 배정
	$("#searchBaeseongModal").find("#btnBeaseongUpdate").on("click", function() {
		const param = searchBaeseongModal.paramItem;
		searchBaeseongModal.updatelBeaseong(param);
	});
});

//==================================================
// 부서검색 모달 인스턴스 변수
//==================================================
var searchBaeseongModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : null,
	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
	//---------------------------------------------------
	// 파라미터 변수 설정  
	//---------------------------------------------------
	setParamItem : function(item) {
		searchBaeseongModal.paramItem = item;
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
		
		optionsCommon.editable = true;
		
		/* const paramMap = searchBaeseongModal.paramItem || {};
		const s_chksex = paramMap.s_chksex || [];
		console.log("zzaa", s_chksex); */
	/* 	const geonmulOptions = reserveFormRoom.geonmulGbList.map(item => ({
			code: item.geonmulCd,
			name: item.geonmulNm
		})); */
		
		columnsCommon = [
		  	{id: "hosilNm"		,name: "배정호실"	,field: "hosilNm"	,width: 60	,resizable: false	,sortable: false	,cssClass: 'text-center'},
		  	{id: "hosilGbNm"	,name: "호실구분"	,field: "hosilGbNm"				,resizable: true	,sortable: false},
		  	{id: "gijunInwon"	,name: "기준인원"	,field: "gijunInwon"			,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "baejeongCnt"	,name: "현배정인원",field: "baejeongCnt"			,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "sayongYn"		,name: ""		,field: "sayongYn"				,minWidth: 40	,cssClass: ""			,resizable: true	,sortable: false  ,editor: Slick.Editors.Checkbox,formatter: Slick.Formatters.Checkbox},
		  	{id: "chkSexCd"		,name: "배정성별" 	,field: "chkSexCd"				,maxWidth: 100	,cssClass: "text-center",resizable: false	,sortable: false  ,editor: SelectEditor ,formatter: SelectFormatter	,dataSource: s_chksex}
		  	/* {id: "chkSexCd"		,name: "배정성별" 	,field: "chkSexCd"				,resizable: true	,sortable: false	,cssClass: 'text-center'} */
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchBaeseongModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchBaeseongModal-pagination', {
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
			$('#searchBaeseongModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchBaeseongModal").find(".confirm").trigger("click");
		});
		
		gridCommon.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = dataViewCommon.getItem(args.rows[0]);
			searchBaeseongModal.selectedItem = item;
			/* console.log("itemmm", item);
			searchBaeseongModal.selectFormList(item); */
			setTimeout(function() {
				//searchBaeseongModal.selectList02(item);
			}, 100);
			//searchBaeseongModal.selectRankValueList01(item);
			//searchBaeseongModal.selectList03(item);
		});
	},
	initGrid2 : function() {
		if (dataViewCommon2) dataViewCommon2.destroy();
		if (gridCommon2) gridCommon2.destroy();

		// 헤더 높이 조절
		optionsCommon2.headerHeight = headerHeight;		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon2.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널
		
		optionsCommon2.editable = true;
		optionsCommon2.forceFitColumns = true;

		columnsCommon2 = [
			{id: "sexCd"		,name: "성별" 	,field: "sexCd"					,minWidth: 200	,cssClass: "text-center",resizable: false	,sortable: false  ,editor: SelectEditor ,formatter: SelectFormatter	,dataSource: s_chksex},
		  	{id: "baejeongCnt"	,name: "대상인원"	,field: "baejeongCnt"			,resizable: true	,sortable: false}, 
		/*   	{id: "sexCdNm"		,name: "성별"		,field: "sexCdNm"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gunbeon"		,name: "군번"		,field: "gunbeon"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "sosokBudaeNm"	,name: "소속부대"	,field: "sosokBudaeNm"			,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gyegeupNm"	,name: "계급"		,field: "gyegeupNm"				,resizable: true	,sortable: false	,cssClass: 'text-center'}, */
/* 		  	{id: "ipgyoYn"		,name: "입실"		,field: "ipgyoYn"				,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "ipgyoDt"		,name: "입실일자"	,field: "ipgyoDt"				,resizable: true	,sortable: false	,cssClass: 'text-center'}, */
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon2 = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon2 = new Slick.Grid("#searchBaeseongModal-myGrid2", dataViewCommon2, columnsCommon2, optionsCommon2);
		gridCommon2.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	   /*  paginationCommon = new tui.Pagination('#searchBaeseongModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 5
	    }); */
	    dataViewCommon2.setPagingOptions({ pageSize: 10 });
	   /*  paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    }); */
	    
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon2.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon2.updateRowCount();
			gridCommon2.render();
			
			// 총 건수 표시
			//$('#searchBaeseongModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			//paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon2.onRowsChanged.subscribe(function (e, args) {
			gridCommon2.invalidateRows(args.rows);
			gridCommon2.render();
		});
		
		gridCommon2.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchBaeseongModal").find(".confirm").trigger("click");
		});
		
		gridCommon2.onSelectedRowsChanged.subscribe(function (e, args) {
			/* const allRows = dataViewCommon2.getItems();
			console.log("전체 행:", allRows); */
			var item = dataViewCommon2.getItem(args.rows[0]);
			searchBaeseongModal.selectedItem2 = item;
			console.log("itemmm", item);
			searchBaeseongModal.selectFormList(item);
			setTimeout(function() {
				//searchBaeseongModal.selectList02(item);
			}, 100);
			//searchBaeseongModal.selectRankValueList01(item);
			//searchBaeseongModal.selectList03(item);
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
/* 	selectMain : function() {
		var ajaxOption = {
				url : contextRoot + "/supervisor/system/basicinfo/organizationMng/selectBuseoList.do",
				data : {
					s_buseoNm: $("#searchBaeseongModal").find("#s_buseoNm").val(),
				},
				success : searchBaeseongModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	}, */
	selectFormList : function(param) {
		console.log(param, "psp");
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/formroom/selectFormData.do",
				data : param,
				success : searchBaeseongModal.selectFormListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectFormListCallback : function(responseData, resultList) {
		console.log("resultList : ",resultList[0]);
		const form = $('#searchBaeseongModal').find('#detailForm');
		const item = resultList[0];

		// input/textarea 값 세팅
		form.find('#roomNo').val(item.hosilNm);
		form.find('#standardCnt').val(item.gijunInwonNm);
		form.find('#roomType').val(item.hosilGbNm);
		/* form.find('#gwamokCd').val(item.gwamokCd);
		form.find('#gwajeCd').val(item.gwajeCd);
		form.find('#sebugwajeCd').val(item.sebuGwajeCd);
		form.find('#pyeonggaNaeyong').val(item.pyeonggaNaeyong || '');
		form.find('#baejeom').val(item.baejeom || '');
		form.find('#gamjeomTypeNm').val(item.gamjeomTypeNm || '');
		form.find('#jungdaeCd').val(item.jungdaeCd || '');
		// select box 설정 
		form.find('#pyeonggaGb').val(item.pyeonggaGb);
		form.find('#inputMethod').val(item.inputMethod);
		form.find('#pyeonggaMethod').val(item.pyeonggaMethod);
 */
		// 체크박스 세팅 - 과제특성
/* 		form.find("input[name='gwajeTeukseong']").each(function() {
			$(this).prop('checked', $(this).val() === item.gwajeTeukseong);
		});

		// 체크박스 세팅 - 가감점사용
		form.find("input[name='gamjeomYn']").each(function() {
			$(this).prop('checked', $(this).val() === item.gamjeomYn);
		}); */
		//$("#assessmentRegisterTaskInstructor").find("input[name='panjeongMethod'][value='" + resultList[0].panjeongMethod + "']").prop("checked", true);
		//$("#assessmentRegisterTaskInstructor").find("#gijunBiyul").val(resultList[0].gijunBiyul);
	},
	selectList : function() {
		console.log("sksksksk");
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/formroom/selectBaejgList1.do",
				data : {
					s_year			: $('#searchBaeseongModal').find("#s_year").val(),
					s_gwajeongGb	: $('#searchBaeseongModal').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#searchBaeseongModal').find("#s_hunryeonChasu").val(),
					s_geonmulCd		: $('#searchBaeseongModal').find("#s_geonmulCd").val(),
					s_jechulGb		: $('#searchBaeseongModal').find("#s_jechulGb").val(),
				},
				success : searchBaeseongModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		//searchBaeseongModal.initGrid();
		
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
    selectList2 : function() {
		//console.log("sksksksk11", param.nyeondo);
		var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/formroom/selectBaejgList2.do",
				data : {
					s_year			: $('#searchBaeseongModal').find("#s_year").val(),
					s_gwajeongGb	: $('#searchBaeseongModal').find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $('#searchBaeseongModal').find("#s_hunryeonChasu").val()
				},
				success : searchBaeseongModal.selectListCallback2
			};
			ajaxRequest(ajaxOption);
	}, 
    selectListCallback2 : function(responseData, resultList) {
		// 그리드 초기화
		//searchBaeseongModal.initGrid2();
		
		var data = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < data.length; i++){
			data[i].stat = "R";
			data[i].id = "id_" + i;
			data[i].no = i + 1;
			data[i].sort = data[i].sort || "";	// 숫자형 컬럼값 문자형으로 변환
		}
		dataViewCommon2.beginUpdate();
		dataViewCommon2.setItems(data);
		dataViewCommon2.endUpdate();
		
		gridCommon2.setFocus();
		gridCommon2.invalidate();
	}, 
	//---------------------------------------------------
	// 배정 버튼
	//---------------------------------------------------
	cancelBeaseong : function() {
		const $modal = $('#searchBaeseongModal');
		const formData = $modal.find('#feeCalcForm').serializeFormData();
		const allRows = dataViewCommon2.getItems();
		console.log("전체 행2:", allRows);
		const allItems = dataViewCommon.getItems();
		/* const checkedRows = allItems.filter(row => 
		    row.sayongYn === true || 
		    row.sayongYn === "Y" || 
		    row.sayongYn === "true" || 
		    row.sayongYn === 1 || 
		    row.sayongYn === "1"
		); */
		const s_year = $('#searchBaeseongModal').find("#s_year").val();
		const s_gwajeongGb = $('#searchBaeseongModal').find("#s_gwajeongGb").val();
		const s_hunryeonChasu = $('#searchBaeseongModal').find("#s_hunryeonChasu").val();

		const checkedRows = allItems
		    .filter(row => 
		        row.sayongYn === true || 
		        row.sayongYn === "Y" || 
		        row.sayongYn === "true" || 
		        row.sayongYn === 1 || 
		        row.sayongYn === "1"
		    )
		    .map(row => ({
		        ...row,
		        s_year,
		        s_gwajeongGb,
		        s_hunryeonChasu
		    }));
		
		/* const mergedRows = [...allRows];
		checkedRows.forEach(row => {
		    mergedRows.push(row);
		}); */
		/* const payload = {
				  formData: allRows,
				  checkedRows: checkedRows
				}; */
		console.log("전체 행1:", checkedRows);
		/* if (formData.exitDate) {
		    formData.exitDate = formData.exitDate.replace(/-/g, '');
		} 
 */
		//console.log("mergedRows:", mergedRows);
		//var data = searchBaeseongModal.selectedItem
		//console.log("정제된 data:", data);
		
		
		/* if (data.ipgyoYn == "Y") {
			warningModal.show("확인", "이미 입실처리된 교육생이므로 배정을 취소할 수 없습니다.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				/* $modal.find('#s_sdate').focus(); */
			//});
			//return;
		//} */
		
		/* if ($modal.find('#s_edate').val() == null || $modal.find('#s_edate').val() === "") {
			warningModal.show("확인", "성적 이의신청 종료일자를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_edate').focus();
			});
			return;
		}
		if ($modal.find('#s_sdate').val().replace(/-/g, "") > $modal.find('#s_edate').val().replace(/-/g, "")) {
			warningModal.show("확인", "성적 이의신청기간을 올바르게 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_sdate').focus();
			});
			return;
		}
		console.log("submitRegisterTrainingForm1 : ",$modal.find('#submitRegisterTrainingForm').serializeFormData());  */
		
		/* confirmModal.show("저장확인", "저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			
			var dataObj = {};
			 formData.forEach(function(item) {
				dataObj[item.name] = item.value;
			}); 
			// 입력값 가져오기
			const baseFeeVal = $("#homeChangeModal").find("#baseFee").val();
			const extraFeeVal = $("#homeChangeModal").find("#extraFee").val();
			
			// 기존 sukbakInfo 복사 및 item01 값 수정
			const updatedSukbakInfo = homeChangeModal.sukbakInfo.map(item => {
			  const newItem = { ...item };  // 원본 훼손 방지 (deep copy)
			  if (item.codeNm === "기본요금") {
			    newItem.item01 = baseFeeVal;
			  } else if (item.codeNm === "추가요금-1박당") {
			    newItem.item01 = extraFeeVal;
			  }
			  return newItem;
			});
			
			dataObj["item01_old"] = updatedSukbakInfo;
			
			var data01 = [dataObj];
			
			var ajaxOption = {
				url : contextRoot + "/reserve/supervisor/support/charge/saveSukbak.do",
				data : {"dataList": JSON.stringify(data01)},
				type : "post",
                dataType : "json",
				success : homeChangeModal.saveCallback01
			};
			ajaxRequest(ajaxOption);
		});  */
		
		try {
			// 1차 체크 요청
			 ajaxRequest({				
				url: contextRoot + "/reserve/supervisor/support/formroom/checkBaeJ1.do",
			    data: formData,
			    success: function(responseData) {			    	 
			    	console.log("responseDatazz", responseData);
			         console.log("cnt 확인", responseData.resultList);

			         const cnt = responseData.resultList?.[0] ?? 0;

			         if (cnt> 0) {
			             //message = "이미 요금이 계산되었습니다.\n삭제 후 재 생성하시겠습니까?\n(요금이 확정된 대상자는 제외됩니다.)";
			             message = "이미 배정된 교육생이 있습니다.\n배정내역을 취소한 후 배정하시겠습니까?";
			         } else { 
			        	 message = "선택한 호실로 숙소배정을 처리하시겠습니까?";
			         }
			         
			        confirmModal.show("확인", message);
			        $("#confirmModal").find(".confirm").off("click").on("click", function () {
			        	const ajaxOption = {
							url: contextRoot + "/reserve/supervisor/support/formroom/updateBeajeongps.do",
							data: {"dataList": JSON.stringify(checkedRows)},
							type: "post",
							dataType: "json",
							success: searchBaeseongModal.submitRegisterTrainingCallback01
						}; 
			        	ajaxRequest(ajaxOption);
						 $("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
						setTimeout(async () => {
						searchBaeseongModal.submitRegisterTrainingCallback01(result);
						}, 100); 
			        });
			    }
			});     
		} catch (error) {
	        console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }
	},
	submitRegisterTrainingCallback01 : function(responseData) {
		console.log(responseData.resultCode, "성공ㅅ");
		const $modal = $('#searchBaeseongModal');
		if (responseData.resultCode == "0") {
			try {
				//$("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
				alertModal.show("확인", responseData.resultMsg);
/* 				const copyResult = await $.ajax({
					url : contextRoot + "/assessment/cadet/grade/registerTraining/JeomsuJechul.do",
					data: $modal.find('#submitRegisterTrainingForm').serializeFormData(),
					type : "post",
					dataType : "json"
				});
				
				await searchBaeseongModal.submitRegisterTrainingCallback02(copyResult); */

			} catch (error){
				console.error("성적 제출 실패:", error);
		        dangerModal.show("오류", "성적 제출 중 오류가 발생했습니다.");
			}
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	//---------------------------------------------------
	// 배정 버튼
	//---------------------------------------------------
	updatelBeaseong : function(param) {
		//const $modal = $('#searchBaeseongModal');
		/* const formData = $modal.find('#feeCalcForm').serializeFormData();
		
		if (formData.exitDate) {
		    formData.exitDate = formData.exitDate.replace(/-/g, '');
		} */

		//console.log("정제된 formData:", formData);
		var data = searchBaeseongModal.selectedItem2
		console.log("정제된 data:", data);
		
		
		/* if (data.ipgyoYn == "Y") {
			warningModal.show("확인", "이미 입실처리된 교육생이므로 배정을 취소할 수 없습니다.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				/* $modal.find('#s_sdate').focus(); */
			//});
			//return;
		//} */
		
		/* if ($modal.find('#s_edate').val() == null || $modal.find('#s_edate').val() === "") {
			warningModal.show("확인", "성적 이의신청 종료일자를 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_edate').focus();
			});
			return;
		}
		if ($modal.find('#s_sdate').val().replace(/-/g, "") > $modal.find('#s_edate').val().replace(/-/g, "")) {
			warningModal.show("확인", "성적 이의신청기간을 올바르게 입력하세요.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$modal.find('#s_sdate').focus();
			});
			return;
		}
		console.log("submitRegisterTrainingForm1 : ",$modal.find('#submitRegisterTrainingForm').serializeFormData());  */
		try {
			// 1차 체크 요청
			/* ajaxRequest({				
				url: contextRoot + "/reserve/supervisor/support/charge/hwakjeonCheck1.do",
			    data: formData,
			    success: function(responseData) {			    	 
			    	console.log("responseDatazz", responseData);
			         console.log("cnt 확인", responseData.resultList);

			         const cnt = responseData.resultList?.[0] ?? 0;

			         if (cnt> 0) {
			             message = "이미 요금이 계산되었습니다.\n삭제 후 재 생성하시겠습니까?\n(요금이 확정된 대상자는 제외됩니다.)";
			         } else { */
			        message = "교육생을 배정하시겠습니까?";
			         //}
			         
			        confirmModal.show("확인", message);
			        $("#confirmModal").find(".confirm").off("click").on("click", function () {
			        	const ajaxOption = {
							url: contextRoot + "/reserve/supervisor/support/formroom/updateBea.do",
							data: {
								geonmulCd		: param.geonmulCd,
								hosilCd    		: param.hosilCd,
								nyeondo			: data.nyeondo,
								gwajeongGb    	: data.gwajeongGb,
								chasu			: data.chasu,
								hakbeon    		: data.hakbeon,
							},
							type: "post",
							dataType: "json",
							success: searchBaeseongModal.submitRegisterTrainingCallback02
						}; 
			        	ajaxRequest(ajaxOption);
						/* $("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
						setTimeout(async () => {
						searchBaeseongModal.submitRegisterTrainingCallback01(result);
						}, 100); */
			        });
/* 			    }
			});   */  
		} catch (error) {
	        console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }
	},
	submitRegisterTrainingCallback02 : function(responseData) {
		console.log(responseData.resultCode, "성공ㅅ");
		const $modal = $('#searchBaeseongModal');
		if (responseData.resultCode == "0") {
			try {
				//$("#confirmModal").modal("hide"); // 혹시 안 닫혀 있으면 닫기
				alertModal.show("확인", responseData.resultMsg);
/* 				const copyResult = await $.ajax({
					url : contextRoot + "/assessment/cadet/grade/registerTraining/JeomsuJechul.do",
					data: $modal.find('#submitRegisterTrainingForm').serializeFormData(),
					type : "post",
					dataType : "json"
				});
				
				await searchBaeseongModal.submitRegisterTrainingCallback02(copyResult); */

			} catch (error){
				console.error("성적 제출 실패:", error);
		        dangerModal.show("오류", "성적 제출 중 오류가 발생했습니다.");
			}
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		if (gridCommon.activeRow === undefined || gridCommon.activeRow === null) {
			warningModal.show("확인", "부서를 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		searchBaeseongModal.returnItem = {
			buseoNm : gridCommon.data.items[activeRow].buseoNm,
			buseoCd : gridCommon.data.items[activeRow].buseoCd,
		};
		
		return true;
	},
	
	setDatas : function() {
		// 그리드 초기화
		const $modal = $('#searchBaeseongModal');
		$modal.find('#s_sexCd').val('');        // 성별
		$modal.find('#s_name').val('');         // 성명
		$modal.find('#s_gyegeupNm').val('');    // 계급
		$modal.find('#s_budaeNm').val('');      // 소속부대
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchBaeseongModal.initGrid();
		searchBaeseongModal.initGrid2();

		$("#searchBaeseongModal").find("input[name=s_buseoNm]").val('');
		searchBaeseongModal.returnItem = null;
		searchBaeseongModal.paramItem = null;
	}
};
	
</script>
