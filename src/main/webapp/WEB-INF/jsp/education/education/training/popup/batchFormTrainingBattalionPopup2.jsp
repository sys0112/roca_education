<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 권역/학군단별 교육대대 일괄생성 모달 -->
<div class="modal fade" id="batchFormTrainingBattalionModal2" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-xl">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" id="title">교육대대 편성</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form class="form-valid" name="searchForm" id="searchForm">
					<input type="hidden" name="s_year" id="s_year" />
					<input type="hidden" name="s_gwajeongGb" id="s_gwajeongGb" />
					<input type="hidden" name="s_chasu" id="s_chasu" />
				</form>
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center mb-1" style="height: 30px;">
							<div class="col-sm-3 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">교육대대 편성</div>
							</div>
							<div class="col-sm d-flex justify-content-end gap-1" id="searchSub">
								<div class="align-items-center text-end d-flex gap-2">
									<div>편성대대</div>
									<div>
										<select class="form-select form-select-sm" name="s_psDaedae" id="s_psDaedae" title="대대 선택"></select>
									</div>
								</div>
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnBatch"><i class="bx bx-layer-plus"></i>일괄적용</button>
							</div>
						</div>
						<div class="row align-items-center mb-1">
							<div class="col-12 d-flex" id="batchFormTrainingBattalionModal2-myContainer01">
								<div id="batchFormTrainingBattalionModal2-myGrid01" class="slick-container alpine-theme w-100"></div>
							</div>
						</div>
						<div class="row align-items-center mb-1" style="height: 30px;">
							<div class="col-sm-3 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">대대별 인원현황</div>
							</div>
						</div>
						<div class="row align-items-center mb-1">
							<div class="col-12 d-flex" id="batchFormTrainingBattalionModal2-myContainer02">
								<div id="batchFormTrainingBattalionModal2-myGrid02" class="slick-container alpine-theme w-100"></div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-primary confirm">일괄생성</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#batchFormTrainingBattalionModal2").on('shown.bs.modal', function() {
		// 파라미터값 할당
		$('#batchFormTrainingBattalionModal2').find('#searchForm').setDataToForm(batchFormTrainingBattalionModal2.paramItem);
		
		// 타이틀 설정
		if (batchFormTrainingBattalionModal2.paramItem.s_type == "2") {
			$('#batchFormTrainingBattalionModal2').find('#title').text("권역별 교육대대 일괄 편성");
			$('#batchFormTrainingBattalionModal2').find('#searchSub').addClass("d-none");
		} else {
			$('#batchFormTrainingBattalionModal2').find('#title').text("학군단별 교육대대 일괄 편성");
			$('#batchFormTrainingBattalionModal2').find('#searchSub').removeClass("d-none");
		}
		
		// 조회
		//batchFormTrainingBattalionModal2.selectList();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#batchFormTrainingBattalionModal2").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#batchFormTrainingBattalionModal2').on('hidden.bs.modal', function() {
    	batchFormTrainingBattalionModal2.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 일괄생성
	$("#batchFormTrainingBattalionModal2").find(".confirm").on("click", function() {
		batchFormTrainingBattalionModal2.batchCreate();
	});
});

//==================================================
// 권역/학군단별 교육대대 일괄생성 모달 인스턴스 변수
//==================================================
var batchFormTrainingBattalionModal2 = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : {},

	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : {},
		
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
		batchFormTrainingBattalionModal2.paramItem = item;
	},

	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	menuInfo : null,
	resizer01 : null,
	resizer02 : null,
	grid01 : null,
	grid02 : null,
	dataView01 : null,
	dataView02 : null,
	data01 : {},
	data02 : {},
	columns01 : [],
	columns02 : [],
	options01 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	options02 : {
		editable: true,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		batchFormTrainingBattalionModal2.initGrid01();
		batchFormTrainingBattalionModal2.initGrid02();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (batchFormTrainingBattalionModal2.dataView01) batchFormTrainingBattalionModal2.dataView01.destroy();
		if (batchFormTrainingBattalionModal2.grid01) batchFormTrainingBattalionModal2.grid01.destroy();

		// checkboxSelector 생성
		batchFormTrainingBattalionModal2.checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });

		batchFormTrainingBattalionModal2.columns01 = [
		  	{id: "gwonyeokNm"	,name: "권역"		,field: "gwonyeokNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "hakgundanNm"	,name: "학군단"	,field: "hakgundanNm"	,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "aInwon"		,name: "전체"		,field: "aInwon"		,minWidth: 	60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "mInwon"		,name: "남"		,field: "mInwon"		,minWidth: 	60	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "wInwon"		,name: "여"		,field: "wInwon"		,minWidth: 	60	,cssClass: "text-center",resizable: true	,sortable: false},
			batchFormTrainingBattalionModal2.checkboxSelector01.getColumnDefinition(),
		  	{id: "psDaedae"		,name: "편성대대"	,field: "psDaedae"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: SelectEditorForRow	,formatter: SelectFormatterForRow	,dsColName: "datasource"},
		];

		// instantiate SlickGrid and SlickDataView
		batchFormTrainingBattalionModal2.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		batchFormTrainingBattalionModal2.grid01 = new Slick.Grid("#batchFormTrainingBattalionModal2-myGrid01", batchFormTrainingBattalionModal2.dataView01, batchFormTrainingBattalionModal2.columns01, batchFormTrainingBattalionModal2.options01);
		batchFormTrainingBattalionModal2.grid01.setSelectionModel(new Slick.RowSelectionModel({ selectActiveRow: false }));
		batchFormTrainingBattalionModal2.grid01.registerPlugin(batchFormTrainingBattalionModal2.checkboxSelector01);

		batchFormTrainingBattalionModal2.resizer01 = new Slick.Plugins.Resizer({
		 	container: '#batchFormTrainingBattalionModal2-myContainer01', // DOM element selector, can be an ID or a class name
		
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
		batchFormTrainingBattalionModal2.grid01.registerPlugin(batchFormTrainingBattalionModal2.resizer01);
		
		// 총 건수 초기화
	    $('#batchFormTrainingBattalionModal2').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (batchFormTrainingBattalionModal2.createHeaderRow01) batchFormTrainingBattalionModal2.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		batchFormTrainingBattalionModal2.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			batchFormTrainingBattalionModal2.grid01.updateRowCount();
			batchFormTrainingBattalionModal2.grid01.render();
			
			// 총 건수 표시
			$('#batchFormTrainingBattalionModal2').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		batchFormTrainingBattalionModal2.dataView01.onRowsChanged.subscribe(function (e, args) {
			batchFormTrainingBattalionModal2.grid01.invalidateRows(args.rows);
			batchFormTrainingBattalionModal2.grid01.render();
		});
		
		batchFormTrainingBattalionModal2.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    batchFormTrainingBattalionModal2.dataView01.sort(comparer, args.sortAsc);
		});

		batchFormTrainingBattalionModal2.grid01.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") batchFormTrainingBattalionModal2.dataView01.items[args.row].stat = "U";
		});
		
		// 헤더 grouping 관련 다시 그리기
		batchFormTrainingBattalionModal2.grid01.onRendered.subscribe(function (e, args) {
			batchFormTrainingBattalionModal2.createHeaderRow01();
		});

		// KeyDown 이벤트 처리
		batchFormTrainingBattalionModal2.grid01.onKeyDown.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		batchFormTrainingBattalionModal2.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			batchFormTrainingBattalionModal2.grid01.getEditController().commitCurrentEdit();			
			var item = batchFormTrainingBattalionModal2.dataView01.getItem(args.row);

			// 교육대대 검색 버튼
			if (args.cell == 10) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		batchFormTrainingBattalionModal2.searchBattalion01(item, "all");
			  	}
			}
		});
	},

	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (batchFormTrainingBattalionModal2.dataView02) batchFormTrainingBattalionModal2.dataView02.destroy();
		if (batchFormTrainingBattalionModal2.grid02) batchFormTrainingBattalionModal2.grid02.destroy();
		
		batchFormTrainingBattalionModal2.columns02 = [
		  	{id: "no"		,name: "No."		,field: "no"		,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "daedaeNm"	,name: "대대/중대명"	,field: "daedaeNm"	,minWidth: 150	,cssClass: ""			,resizable: true	,sortable: false	,formatter: batchFormTrainingBattalionModal2.TaskNameFormatter02},
		  	{id: "aInwon"	,name: "계"			,field: "aInwon"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "편성인원"	,columnGroupText: "편성인원"	,headerColspan: true},
		  	{id: "mInwon"	,name: "남"			,field: "mInwon"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "편성인원"	,columnGroupText: "편성인원"	,headerColspan: true},
		  	{id: "wInwon"	,name: "여"			,field: "wInwon"	,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "편성인원"	,columnGroupText: "편성인원"	,headerColspan: true},
		];

		// instantiate SlickGrid and SlickDataView
		batchFormTrainingBattalionModal2.dataView02 = new Slick.Data.DataView({
			groupItemMetadataProvider: batchFormTrainingBattalionModal2.groupItemMetadataProvider02,
			inlineFilters: true,
		});
		batchFormTrainingBattalionModal2.grid02 = new Slick.Grid("#batchFormTrainingBattalionModal2-myGrid02", batchFormTrainingBattalionModal2.dataView02, batchFormTrainingBattalionModal2.columns02, batchFormTrainingBattalionModal2.options02);
		batchFormTrainingBattalionModal2.grid02.setSelectionModel(new Slick.RowSelectionModel());

		batchFormTrainingBattalionModal2.resizer02 = new Slick.Plugins.Resizer({
	    	container: '#batchFormTrainingBattalionModal2-myContainer02', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 124,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        //maxHeight: 124,
	        // maxWidth: 2000
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		batchFormTrainingBattalionModal2.grid02.registerPlugin(batchFormTrainingBattalionModal2.resizer02);
	  	
		// 총 건수 초기화
	    $('#batchFormTrainingBattalionModal2').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (batchFormTrainingBattalionModal2.createHeaderRow02) batchFormTrainingBattalionModal2.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		batchFormTrainingBattalionModal2.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			batchFormTrainingBattalionModal2.grid02.updateRowCount();
			batchFormTrainingBattalionModal2.grid02.render();
			
			// 총 건수 표시
			$('#batchFormTrainingBattalionModal2').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		batchFormTrainingBattalionModal2.dataView02.onRowsChanged.subscribe(function (e, args) {
			batchFormTrainingBattalionModal2.grid02.invalidateRows(args.rows);
			batchFormTrainingBattalionModal2.grid02.render();
		});
		
		batchFormTrainingBattalionModal2.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    batchFormTrainingBattalionModal2.dataView02.sort(comparer, args.sortAsc);
		});

		batchFormTrainingBattalionModal2.grid02.onCellChange.subscribe(function (e, args) {
			// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") batchFormTrainingBattalionModal2.dataView02.items[args.row].stat = "U";
		});

		batchFormTrainingBattalionModal2.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
			var item = batchFormTrainingBattalionModal2.dataView02.getItem(args.rows[0]);

			setTimeout(function() {
				batchFormTrainingBattalionModal2.selectList02(item);
			}, 100);
		});

		// 헤더 grouping 관련 다시 그리기
		batchFormTrainingBattalionModal2.grid02.onRendered.subscribe(function (e, args) {
			batchFormTrainingBattalionModal2.createHeaderRow02();
		});

		// 더블클릭 이벤트 처리
		batchFormTrainingBattalionModal2.grid02.onDblClick.subscribe(function (e, args) {
			var item = batchFormTrainingBattalionModal2.dataView02.getItem(args.row);
		});

		// 클릭 이벤트 처리
		batchFormTrainingBattalionModal2.grid02.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			batchFormTrainingBattalionModal2.grid02.getEditController().commitCurrentEdit();
			var item = batchFormTrainingBattalionModal2.dataView02.getItem(args.row);
		});
	},

	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var item = $('batchFormTrainingBattalionModal2').find('#searchForm').serializeFormData()
		
		// 검색조건: 훈련명
		if (item.s_chasu == null || item.s_chasu == "") {
			warningModal.show("확인", "훈련명을 선택해 주십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$("batchFormTrainingBattalionModal2").find("#s_chasu").focus();
			});
			return;
		}
		
		var ajaxOption = {
			url : contextRoot + "/education/education/training/formTrainingBattalion/selectSituationList.do",
			data : item,
			success : educationFormTrainingBattalion.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		educationFormTrainingBattalion.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationFormTrainingBattalion.data01.length; i++){
			educationFormTrainingBattalion.data01[i].stat 	= "R";
			educationFormTrainingBattalion.data01[i].id 	= "id_" + i;
			educationFormTrainingBattalion.data01[i].no 	= i + 1;
			educationFormTrainingBattalion.data01[i].sort 	= (educationFormTrainingBattalion.data01[i].sort) ? educationFormTrainingBattalion.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		educationFormTrainingBattalion.dataView01.beginUpdate();
		educationFormTrainingBattalion.dataView01.setItems(educationFormTrainingBattalion.data01);
		educationFormTrainingBattalion.dataView01.endUpdate();
		
		educationFormTrainingBattalion.grid01.setFocus();
		educationFormTrainingBattalion.grid01.invalidate();
		
		// 첫번째 Row 선택
		//educationFormTrainingBattalion.grid01.setActiveCell(0, 0);
	},

	selectList02 : function(item) {
		// 그리드01 데이터와 조회조건 데이터 합하여 paramItem 설정
		var paramItem = Object.assign(item, $('batchFormTrainingBattalionModal2').find('#searchForm').serializeFormData());
		
		var ajaxOption = {
				url : contextRoot + "/education/education/training/formTrainingBattalion/selectCadetList.do",
				data : paramItem,
				success : educationFormTrainingBattalion.selectListCallback02
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		educationFormTrainingBattalion.initGrid02();

		educationFormTrainingBattalion.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < educationFormTrainingBattalion.data02.length; i++){
			educationFormTrainingBattalion.data02[i].stat = "R";
			educationFormTrainingBattalion.data02[i].id   = "id_" + i;
			educationFormTrainingBattalion.data02[i].no   = i + 1;
			educationFormTrainingBattalion.data02[i].sort = (educationFormTrainingBattalion.data02[i].sort) ? educationFormTrainingBattalion.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			educationFormTrainingBattalion.data02[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		educationFormTrainingBattalion.dataView02.beginUpdate();
		educationFormTrainingBattalion.dataView02.setItems(educationFormTrainingBattalion.data02);
		educationFormTrainingBattalion.dataView02.endUpdate();
		
		educationFormTrainingBattalion.grid02.setFocus();
		educationFormTrainingBattalion.grid02.invalidate();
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
		batchFormTrainingBattalionModal2.initGrid();

		batchFormTrainingBattalionModal2.paramItem = {};
		batchFormTrainingBattalionModal2.returnItem = {};
	},
	
	//---------------------------------------------------
	// 일괄생성
	//---------------------------------------------------
	batchCreate : async function() {
		var item = $('#batchFormTrainingBattalionModal2').find('#searchForm').serializeFormData()	// 검색조건 데이터
		item = Object.assign(item, gridCommon.data.items[0]);										// 그리드 데이터 추가
		
		// 교육대대 편성여부 가져오기
		var result = await $.ajax({
			url : contextRoot + "/education/education/training/formTrainingBattalion/checkExist.do",
			data : item,
			type : "post",
			dataType : "json"
		});

		//----------------------------------------
		// 세션 종료 체크
		//----------------------------------------
		if (result.resultCode == '-9999') {
			dangerModal.show("시스템 알림", result.resultMsg);
			$("#dangerModal").find(".confirm").off("click").on("click", function() {
				location.href= contextRoot + "/";
			});	
			return;
		}
		
		if (result.resultDetail.grantYn == "Y") {
			confirmModal.show("확인", "이미 후보생 교육대대 편성이 완료되었습니다.\n재편성하시겠습니까?");
		} else {
			confirmModal.show("확인", "후보생 교육대대를 랜덤으로 편성하시겠습니까?");
		}
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/training/formTrainingBattalion/batchDaedaeAll.do",
				data : $('#batchFormTrainingBattalionModal2').find('#searchForm').serializeFormData(),
				success : batchFormTrainingBattalionModal2.batchCreateCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	batchCreateCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("batchFormTrainingBattalionModal2");
	},
	
};
	
</script>
