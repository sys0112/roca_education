<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교육장비/교보재 사용신청 모달 -->
<div class="modal fade" id="writeApplyEquipmentModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교육장비/교보재 사용신청</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('writeApplyEquipmentModal');"></button>
			</div>
			<div class="modal-body">
				<!-- 하단 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">교육장비/교보재 사용신청서</div>
							</div>
						</div>
						<form class="form-valid" name="form1" id="form1" onSubmit="return false;">
							<input type="hidden" name="stat" id="stat" />
							<input type="hidden" name="sincheongDt" id="sincheongDt" />
							<input type="hidden" name="sunbeon" id="sunbeon" />
							<input type="hidden" name="daeyeoSangtae" id="daeyeoSangtae" />
							<input type="hidden" name="suryeongGyegeup" id="suryeongGyegeup" />
							<input type="hidden" name="suryeongSosokCd" id="suryeongSosokCd" />
							<input type="hidden" name="gwamokCd" id="gwamokCd" />
							<input type="hidden" name="hunryeonNyeondo" id="hunryeonNyeondo" />
							<input type="hidden" name="hunryeonChasu" id="hunryeonChasu" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary" style="width: 100px;">신청번호</td>
									<td colspan="2">
										<span id="sincheongNo"></span>
									</td>
									<td class="table-primary" style="width: 100px;">신청일자</td>
									<td colspan="3" class="text-start">
										<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="sincheongDt" id="sincheongDt" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">작성자</td>
									<td style="width: 80px;">
										<span id="jakseongId"></span>
									</td>
									<td style="width: 120px;">
										<span id="jakseongNm"></span>
									</td>
									<td class="table-primary">*사용기간</td>
									<td colspan="3">
										<div class="d-flex">
											<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 100px;" name="sayongStartDt" id="sayongStartDt" />
											<input type="text" class="form-control form-control-sm time-num text-center" style="width: 55px;" name="sayongStartTime" id="sayongStartTime" />
											&nbsp;~&nbsp;
											<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 100px;" name="sayongEndDt" id="sayongEndDt" />
											<input type="text" class="form-control form-control-sm time-num text-center" style="width: 55px;" name="sayongEndTime" id="sayongEndTime" />
										</div>
									</td>
								</tr>
								<tr>
									<td class="table-primary">작성부서</td>
									<td colspan="2">
										<span id="jakseongBuserNm"></span>
									</td>
									<td class="table-primary">*사용용도</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="yongdo" id="yongdo" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">훈련과정</td>
									<td colspan="2">
										<span id="hunryeonGwajeongNm"></span>
									</td>
									<td colspan="2">
										<span id="hunryeonChasuNm"></span>
									</td>
									<td class="table-primary" style="width: 100px;">훈련과목</td>
									<td style="width: 150px;">
										<div class="input-group input-group-sm">
											<input type="text" class="form-control form-control-sm" name="gwamokNm" id="gwamokNm" readonly />
											<button type="button" class="font-14 btn btn-outline-info px-1" style="padding-top: 4px; padding-bottom: 4px;" name="btnSearchTrainingSubject" id="btnSearchTrainingSubject">검색</button>
										</div>
									</td>
								</tr>
								<tr>
									<td class="table-primary">비고</td>
									<td colspan="6">
										<input type="text" class="form-control form-control-sm" name="bigo" id="bigo" />
									</td>
								</tr>
							</table>
						</form>
						
						<div class="row align-items-center mb-2">
							<div class="col-sm-4 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">교육장비/교보재 상세내역</div>
							</div>
							<div class="col-sm-6 text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd03"><i class="bx bx-plus"></i>행추가</button>
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete03"><i class="bx bx-minus"></i>행삭제</button>									
							</div>
							<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
						</div>
						<div class="row align-items-center mb-2">
							<div class="col-12 d-flex" id="writeApplyEquipmentModal-myContainer01">
								<div id="writeApplyEquipmentModal-myGrid01" class="slick-container alpine-theme w-100"></div>
							</div>
						</div>
						
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">수령 및 반납정보</div>
							</div>
						</div>
						<div class="row align-items-center">
							<div class="col-6 d-flex" id="writeApplyEquipmentModal-myContainer02">
								<div id="writeApplyEquipmentModal-myGrid02" class="slick-container alpine-theme w-100"></div>
							</div>
							<div class="col-6 d-flex" id="writeApplyEquipmentModal-myContainer03">
								<div id="writeApplyEquipmentModal-myGrid03" class="slick-container alpine-theme w-100"></div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeApplyEquipmentModal');">닫기</button>
				<button type="button" class="btn btn-primary save">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 훈련과정 selectBox 설정
    $('#writeApplyEquipmentModal').find('#hunryeonGwajeong').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
      	,optionLabel : '선택'
	});

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 훈련과정 변경
	$('#writeApplyEquipmentModal').find("#hunryeonGwajeong").on("change", function(e) {
		$('#writeApplyEquipmentModal').find('#hunryeonNyeondo').val("");
		$('#writeApplyEquipmentModal').find('#hunryeonChasu').val("");
		$('#writeApplyEquipmentModal').find('#hunryeonChasuNm').val("");
		$('#writeApplyEquipmentModal').find('#gwamokCd').val("");
		$('#writeApplyEquipmentModal').find('#gwamokNm').val("");
	});
	// 과목 검색 버튼
	$('#writeApplyEquipmentModal').find("#btnSearchTrainingSubject").on("click", function(e) {
		// 훈련별 개설과목 검색 실행
		writeApplyEquipmentModal.searchTrainingSubject();
	});
	// 교범검색 input 엔터키
	$('#writeApplyEquipmentModal').find("#s_gyobeomNm").on("keydown", function(e) {
		// 교범 검색 실행
		if (e.keyCode == 13) writeApplyEquipmentModal.searchManual();
	});
	// 교범 검색 버튼
	$('#writeApplyEquipmentModal').find("#btnSearchManual").on("click", function(e) {
		// 교범 검색 실행
		writeApplyEquipmentModal.searchManual("all");
	});
	
	// 모달 팝업 열림 이벤트
	$("#writeApplyEquipmentModal").on('shown.bs.modal', function() {
		// input 포맷 설정
		setInputFormat();

		// flatpickr 설정
	    flatpickr($('#writeApplyEquipmentModal').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

		//---------------------------------------------------
		// 전체 그리드 초기화
		//---------------------------------------------------
		writeApplyEquipmentModal.initGridAll();

		//---------------------------------------------------
		// stat 값에 따라 설정
		//---------------------------------------------------
		if (writeApplyEquipmentModal.paramItem.stat == "C") {
			// 신규
			$("#writeApplyEquipmentModal").find("#stat").val(writeApplyEquipmentModal.paramItem.stat);				// 상태
			$("#writeApplyEquipmentModal").find("#s_sincheongDt").val(writeApplyEquipmentModal.paramItem.sincheongDt);
			$("#writeApplyEquipmentModal").find("#s_sunbeon").val(writeApplyEquipmentModal.paramItem.sunbeon);
			$("#writeApplyEquipmentModal").find("#s_title").text("(자동생성)");
			$("#writeApplyEquipmentModal").find("#suryeongTel").focus();
			
			// 대여 정보 Form에 데이터 할당
			$('#writeApplyEquipmentModal').find('#form1').setDataToForm(writeApplyEquipmentModal.paramItem);

			// Form2 조회
			writeApplyEquipmentModal.selectForm2();
		} else {
			// 수정
			$("#writeApplyEquipmentModal").find("#stat").val(writeApplyEquipmentModal.paramItem.stat);				// 상태
			$("#writeApplyEquipmentModal").find("#s_sincheongDt").val(writeApplyEquipmentModal.paramItem.sincheongDt);
			$("#writeApplyEquipmentModal").find("#s_sunbeon").val(writeApplyEquipmentModal.paramItem.sunbeon);
			$("#writeApplyEquipmentModal").find("#s_title").text("");
			
			// 조회
			writeApplyEquipmentModal.selectForm1();
			writeApplyEquipmentModal.selectForm2();
		}
		
		// 연체리스트 조회
		writeApplyEquipmentModal.selectList01();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#writeApplyEquipmentModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#writeApplyEquipmentModal').on('hidden.bs.modal', function() {
    	writeApplyEquipmentModal.reset();
    });
    
    // 저장 버튼
    $("#writeApplyEquipmentModal").find(".save").on('click', function() {
    	writeApplyEquipmentModal.save();
    });

    // 삭제 버튼
    $("#writeApplyEquipmentModal").find(".delete").on('click', function() {
    	// 삭제함수 호출
    	supervisorDataroom.rowDelete01();
    	
    });
});

//==================================================
// 교육장비/교보재 사용신청 모달 인스턴스 변수
//==================================================
var writeApplyEquipmentModal = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	resizer01 : null,
	resizer02 : null,
	resizer03 : null,
	grid01 : null,
	grid02 : null,
	grid03 : null,
	dataView01 : null,
	dataView02 : null,
	dataView03 : null,
	data01 : [],
	data02 : [],
	data03 : [],
	columns01 : [],
	columns02 : [],
	columns03 : [],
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
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},
	options03 : {
		editable: false,
		enableAddRow: false,
		enableCellNavigation: true,
		enableColumnReorder: false,
		forceFitColumns: true,
		rowHeight: 30,
		headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		createPreHeaderPanel: true,		// 헤더 grouping 사용하는 경우 사용되는 패널
	},

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		writeApplyEquipmentModal.initGrid01();
		writeApplyEquipmentModal.initGrid02();
		writeApplyEquipmentModal.initGrid03();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (writeApplyEquipmentModal.dataView01) writeApplyEquipmentModal.dataView01.destroy();
		if (writeApplyEquipmentModal.grid01) writeApplyEquipmentModal.grid01.destroy();

		writeApplyEquipmentModal.columns01 = [
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"	,name: "신청일자"	,field: "sincheongDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "goybeomNm"	,name: "교범명"	,field: "goybeomNm"		,minWidth: 200	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daeyeoDt"		,name: "대출일자"	,field: "daeyeoDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yejeongDt"	,name: "반납예정일",field: "yejeongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yeongcheIlsu"	,name: "연체일수"	,field: "yeongcheIlsu"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		writeApplyEquipmentModal.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		writeApplyEquipmentModal.grid01 = new Slick.Grid("#writeApplyEquipmentModal-myGrid01", writeApplyEquipmentModal.dataView01, writeApplyEquipmentModal.columns01, writeApplyEquipmentModal.options01);
		writeApplyEquipmentModal.grid01.setSelectionModel(new Slick.RowSelectionModel());
		
		writeApplyEquipmentModal.resizer01 = new Slick.Plugins.Resizer({ 
	    	container: '#writeApplyEquipmentModal-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 100,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        maxHeight: 250,
	        // maxWidth: 2000,
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		writeApplyEquipmentModal.grid01.registerPlugin(writeApplyEquipmentModal.resizer01);
	  	
		// 총 건수 초기화
	    $('#writeApplyEquipmentModal').find('#rowCnt01').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (writeApplyEquipmentModal.createHeaderRow01) writeApplyEquipmentModal.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		writeApplyEquipmentModal.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			writeApplyEquipmentModal.grid01.updateRowCount();
			writeApplyEquipmentModal.grid01.render();
			
			// 총 건수 표시
			$('#writeApplyEquipmentModal').find('#rowCnt01').text("총 " + args.itemCount + " 건");
		});
		
		writeApplyEquipmentModal.dataView01.onRowsChanged.subscribe(function (e, args) {
			writeApplyEquipmentModal.grid01.invalidateRows(args.rows);
			writeApplyEquipmentModal.grid01.render();
			
		});
		
		writeApplyEquipmentModal.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    writeApplyEquipmentModal.dataView01.sort(comparer, args.sortAsc);
		});

		writeApplyEquipmentModal.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = writeApplyEquipmentModal.dataView01.getItem(args.rows[0]);
		});
	},
	
	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (writeApplyEquipmentModal.dataView02) writeApplyEquipmentModal.dataView02.destroy();
		if (writeApplyEquipmentModal.grid02) writeApplyEquipmentModal.grid02.destroy();

		writeApplyEquipmentModal.columns02 = [
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"	,name: "신청일자"	,field: "sincheongDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "goybeomNm"	,name: "교범명"	,field: "goybeomNm"		,minWidth: 200	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daeyeoDt"		,name: "대출일자"	,field: "daeyeoDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yejeongDt"	,name: "반납예정일",field: "yejeongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yeongcheIlsu"	,name: "연체일수"	,field: "yeongcheIlsu"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		writeApplyEquipmentModal.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
		writeApplyEquipmentModal.grid02 = new Slick.Grid("#writeApplyEquipmentModal-myGrid02", writeApplyEquipmentModal.dataView02, writeApplyEquipmentModal.columns02, writeApplyEquipmentModal.options02);
		writeApplyEquipmentModal.grid02.setSelectionModel(new Slick.RowSelectionModel());
		
		writeApplyEquipmentModal.resizer02 = new Slick.Plugins.Resizer({ 
	    	container: '#writeApplyEquipmentModal-myContainer02', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 100,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        maxHeight: 100,
	        // maxWidth: 2000,
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		writeApplyEquipmentModal.grid02.registerPlugin(writeApplyEquipmentModal.resizer02);
	  	
		// 총 건수 초기화
	    //$('#writeApplyEquipmentModal').find('#rowCnt02').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (writeApplyEquipmentModal.createHeaderRow02) writeApplyEquipmentModal.createHeaderRow02();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		writeApplyEquipmentModal.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
			writeApplyEquipmentModal.grid02.updateRowCount();
			writeApplyEquipmentModal.grid02.render();
			
			// 총 건수 표시
			//$('#writeApplyEquipmentModal').find('#rowCnt02').text("총 " + args.itemCount + " 건");
		});
		
		writeApplyEquipmentModal.dataView02.onRowsChanged.subscribe(function (e, args) {
			writeApplyEquipmentModal.grid02.invalidateRows(args.rows);
			writeApplyEquipmentModal.grid02.render();
			
		});
		
		writeApplyEquipmentModal.grid02.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    writeApplyEquipmentModal.dataView02.sort(comparer, args.sortAsc);
		});

		writeApplyEquipmentModal.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = writeApplyEquipmentModal.dataView02.getItem(args.rows[0]);
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (writeApplyEquipmentModal.dataView03) writeApplyEquipmentModal.dataView03.destroy();
		if (writeApplyEquipmentModal.grid03) writeApplyEquipmentModal.grid03.destroy();

		writeApplyEquipmentModal.columns03 = [
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"	,name: "신청일자"	,field: "sincheongDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "goybeomNm"	,name: "교범명"	,field: "goybeomNm"		,minWidth: 200	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daeyeoDt"		,name: "대출일자"	,field: "daeyeoDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yejeongDt"	,name: "반납예정일",field: "yejeongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yeongcheIlsu"	,name: "연체일수"	,field: "yeongcheIlsu"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		writeApplyEquipmentModal.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
		writeApplyEquipmentModal.grid03 = new Slick.Grid("#writeApplyEquipmentModal-myGrid03", writeApplyEquipmentModal.dataView03, writeApplyEquipmentModal.columns03, writeApplyEquipmentModal.options03);
		writeApplyEquipmentModal.grid03.setSelectionModel(new Slick.RowSelectionModel());
		
		writeApplyEquipmentModal.resizer03 = new Slick.Plugins.Resizer({ 
	    	container: '#writeApplyEquipmentModal-myContainer03', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 100,     // defaults to 180
	        minWidth: 300,      // defaults to 300

	        // you can also add some max values (none by default)
	        maxHeight: 100,
	        // maxWidth: 2000,
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		writeApplyEquipmentModal.grid03.registerPlugin(writeApplyEquipmentModal.resizer03);
	  	
		// 총 건수 초기화
	    //$('#writeApplyEquipmentModal').find('#rowCnt03').text("총 0 건");
	    
	    // 헤더 grouping 함수 있는 경우 실행
	    if (writeApplyEquipmentModal.createHeaderRow03) writeApplyEquipmentModal.createHeaderRow03();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		writeApplyEquipmentModal.dataView03.onRowsOrCountChanged.subscribe(function (e, args) {
			writeApplyEquipmentModal.grid03.updateRowCount();
			writeApplyEquipmentModal.grid03.render();
			
			// 총 건수 표시
			//$('#writeApplyEquipmentModal').find('#rowCnt03').text("총 " + args.itemCount + " 건");
		});
		
		writeApplyEquipmentModal.dataView03.onRowsChanged.subscribe(function (e, args) {
			writeApplyEquipmentModal.grid03.invalidateRows(args.rows);
			writeApplyEquipmentModal.grid03.render();
			
		});
		
		writeApplyEquipmentModal.grid03.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    writeApplyEquipmentModal.dataView03.sort(comparer, args.sortAsc);
		});

		writeApplyEquipmentModal.grid03.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = writeApplyEquipmentModal.dataView03.getItem(args.rows[0]);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/manual/applyBorrowManual/selectLateInfoList.do",
			data : {
				s_sincheongId: $("#writeApplyEquipmentModal").find("#sincheongId").val(),
			},
			success : writeApplyEquipmentModal.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		writeApplyEquipmentModal.initGrid01();
		
		writeApplyEquipmentModal.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < writeApplyEquipmentModal.data01.length; i++){
			writeApplyEquipmentModal.data01[i].stat 	= "R";
			writeApplyEquipmentModal.data01[i].id 	= "id_" + i;
			writeApplyEquipmentModal.data01[i].no 	= i + 1;
			writeApplyEquipmentModal.data01[i].sort 	= (writeApplyEquipmentModal.data01[i].sort) ? writeApplyEquipmentModal.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		writeApplyEquipmentModal.dataView01.beginUpdate();
		writeApplyEquipmentModal.dataView01.setItems(writeApplyEquipmentModal.data01);
		writeApplyEquipmentModal.dataView01.endUpdate();
		
		writeApplyEquipmentModal.grid01.setFocus();
		writeApplyEquipmentModal.grid01.invalidate();
	},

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
		writeApplyEquipmentModal.paramItem = item;
	},

	//---------------------------------------------------
	// 대여 정보 Form 조회
	//---------------------------------------------------
	selectForm1 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/manual/applyBorrowManual/selectBorrowInfo.do",
			data : {
				s_sincheongDt	: $("#writeApplyEquipmentModal").find("#s_sincheongDt").val(),
				s_sunbeon		: $("#writeApplyEquipmentModal").find("#s_sunbeon").val(),
			},
			success : writeApplyEquipmentModal.selectForm1Callback
		};
		ajaxRequest(ajaxOption);
	},
	selectForm1Callback : function(responseData, resultList) {
		// 대여상태 '01'(대출신청) 아니면 저장버튼 비활성화
		if (resultList.daeyeoSangtae != "01") $("#writeApplyEquipmentModal").find(".save").attr("disabled", true);
	
		// 파라미터 stat = 'V'인 경우 저장버튼 비활성화
		if (writeApplyEquipmentModal.paramItem.stat == "V") $("#writeApplyEquipmentModal").find(".save").attr("disabled", true);
		
		// 대여 정보 Form에 데이터 할당
		$('#writeApplyEquipmentModal').find('#form1').setDataToForm(resultList);
	},
	
	//---------------------------------------------------
	// 대여교범 정보 Form 조회
	//---------------------------------------------------
	selectForm2 : function() {
		var ajaxOption = {
				url : contextRoot + "/education/support/manual/applyBorrowManual/selectManualInfo.do",
				data : {
					s_sincheongDt	: $("#writeApplyEquipmentModal").find("#s_sincheongDt").val(),
					s_sunbeon		: $("#writeApplyEquipmentModal").find("#s_sunbeon").val(),
				},
				success : writeApplyEquipmentModal.selectForm2Callback
			};
			ajaxRequest(ajaxOption);
		},
		selectForm2Callback : function(responseData, resultList) {
			// stat="U"이면 잔여수량 계산
			if (writeApplyEquipmentModal.paramItem.stat == "U") {
				resultList.janyeoCnt = resultList.orgCnt - resultList.chulCnt;
			}
			
			// 대여교범 정보 Form에 데이터 할당
			$('#writeApplyEquipmentModal').find('#form2').setDataToForm(resultList);
		},
	
	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : async function() {
		// 입력폼 체크전 서버 체크로직 호출
		var result = await $.ajax({
			url : contextRoot + "/education/support/manual/applyBorrowManual/checkLimit.do",
			data : {
				sincheongId: $('#writeApplyEquipmentModal').find('#form1').find('#sincheongId').val(),
			},
			type : "post",
			dataType : "json"
		});

		if (result.resultCode != "0") {
			dangerModal.show("확인", result.resultMsg);
			return;
		}
		
		var items = $('#writeApplyEquipmentModal').find('#form1').serializeFormData();
		// 상태
		items.stat = writeApplyEquipmentModal.paramItem.stat;	// 화면 오픈시 파라미터로 받은 값
		// 등록번호, 대여수량, 잔여수량 추가
		items.daeyeoCnt = $('#writeApplyEquipmentModal').find('#form2').find('#daeyeoCnt').val();
		items.deungrokNo = $('#writeApplyEquipmentModal').find('#form2').find('#deungrokNo').text();
		items.janyeoCnt = $('#writeApplyEquipmentModal').find('#form2').find('#janyeoCnt').text();
		
		// 신청자 연락처
		if (items.suryeongTel.trim() === "") {
			warningModal.show("확인", "신청자 연락처를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#suryeongTel').focus();
			});
			return;
		}
		// 대여일자
		if (items.daeyeoDt.trim() === "") {
			warningModal.show("확인", "대여일자를 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#daeyeoDt').focus();
			});
			return;
		}
		// 반납예정일자
		if (items.yejeongDt.trim() === "") {
			warningModal.show("확인", "반납예정일를 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#yejeongDt').focus();
			});
			return;
		}
		// 반납예정일자 < 대여일자 체크
		if (items.yejeongDt.replace(/-/g, "") < items.daeyeoDt.replace(/-/g, "")) {
			warningModal.show("확인", "대여일자, 반납예정일자를 확인 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#yejeongDt').focus();
			});
			return ;
		}
		// 대여사유
		if (items.daeyeoSayu.trim() === "") {
			warningModal.show("확인", "대여사유를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#daeyeoSayu').focus();
			});
			return;
		}
		// 등록번호
		if (items.deungrokNo.trim() === "") {
			warningModal.show("확인", "대여교범을 반드시 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#s_gyobeomNm').focus();
			});
			return;
		}
		// 대여수량
		if (items.daeyeoCnt.trim() === "" || items.daeyeoCnt <= 0) {
			warningModal.show("확인", "대여수량을 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#daeyeoCnt').focus();
			});
			return;
		}
		// 대여수량 > 잔여수량
		if (items.daeyeoCnt.trim() > items.janyeoCnt) {
			warningModal.show("확인", "대여가능수량을 초과하여 신청할 수 없습니다.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#daeyeoCnt').focus();
			});
			return;
		}
		
		confirmModal.show("저장확인", "교범 대여신청서를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var data = [];
			data.push(items);

			var ajaxOption = {
				url : contextRoot + "/education/support/manual/applyBorrowManual/saveBorrow.do",
				data : {"dataList": JSON.stringify(data)},
				success : writeApplyEquipmentModal.saveCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			educationApplyBorrowManual.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("writeApplyEquipmentModal");
	},

	//---------------------------------------------------
	// 훈련별 개설과목 검색
	//---------------------------------------------------
	searchTrainingSubject : function() {
		// 훈련별 개설과목 모달 열기
		openModalPopup("searchTrainingSubjectModal");
		
		$("#searchTrainingSubjectModal").find(".confirm").off("click").on("click", function() {
			if (!searchTrainingSubjectModal.setReturnItem()) return;
			
			$('#writeApplyEquipmentModal').find('#form1').find('#hunryeonNyeondo').val(searchTrainingSubjectModal.returnItem.nyeondo);
			$('#writeApplyEquipmentModal').find('#form1').find('#hunryeonGwajeong').val(searchTrainingSubjectModal.returnItem.gwajeongGb);
			$('#writeApplyEquipmentModal').find('#form1').find('#hunryeonChasu').val(searchTrainingSubjectModal.returnItem.chasu);
			$('#writeApplyEquipmentModal').find('#form1').find('#hunryeonChasuNm').val(searchTrainingSubjectModal.returnItem.hunryeonNm);
			$('#writeApplyEquipmentModal').find('#form1').find('#gwamokCd').val(searchTrainingSubjectModal.returnItem.gwamokCd);
			$('#writeApplyEquipmentModal').find('#form1').find('#gwamokNm').val(searchTrainingSubjectModal.returnItem.gwamokNm);
			
			closeModalPopup("searchTrainingSubjectModal");
		});
	},
	
	//---------------------------------------------------
	// 교범 검색
	//---------------------------------------------------
	searchManual : function(all) {
		// 교범검색 입력값 있으면 교범검색창 조회조건 설정
		if ($('#writeApplyEquipmentModal').find('#s_gyobeomNm').val().trim() != "" && all != "all") {
			$("#searchManualModal").find("#s_name").val($('#writeApplyEquipmentModal').find('#s_gyobeomNm').val().trim());
		}
		// 교범 검색 모달 열기
		openModalPopup("searchManualModal");
		
		$("#searchManualModal").find(".confirm").off("click").on("click", function() {
			if (!searchManualModal.setReturnItem()) return;
			
			$('#writeApplyEquipmentModal').find('#form2').find('#deungrokNo').text(searchManualModal.returnItem.deungrokNo);
			$('#writeApplyEquipmentModal').find('#form2').find('#jaryoSangtaeNm').text(searchManualModal.returnItem.jaryoSangtaeNm);
			$('#writeApplyEquipmentModal').find('#form2').find('#gyobeomNm').text(searchManualModal.returnItem.gyobeomNm);
			$('#writeApplyEquipmentModal').find('#form2').find('#balhaengDt').text(searchManualModal.returnItem.balhaengDt);
			$('#writeApplyEquipmentModal').find('#form2').find('#gyobeomGbNm').text(searchManualModal.returnItem.gyobeomGbNm + "/" + searchManualModal.returnItem.gyobeomBunryuNm);
			$('#writeApplyEquipmentModal').find('#form2').find('#tongjeGbNm').text(searchManualModal.returnItem.tongjeGbNm);
			$('#writeApplyEquipmentModal').find('#form2').find('#gyobeomWichi').text(searchManualModal.returnItem.gyobeomWichi);
			$('#writeApplyEquipmentModal').find('#form2').find('#bigo').text(searchManualModal.returnItem.bigo);
			$('#writeApplyEquipmentModal').find('#form2').find('#orgCnt').text(searchManualModal.returnItem.suryang);
			$('#writeApplyEquipmentModal').find('#form2').find('#chulCnt').text(searchManualModal.returnItem.daeyeoCnt);
			$('#writeApplyEquipmentModal').find('#form2').find('#daegiCnt').text(searchManualModal.returnItem.daegiCnt);
			$('#writeApplyEquipmentModal').find('#form2').find('#janyeoCnt').text(searchManualModal.returnItem.janyeoCnt);
			$('#writeApplyEquipmentModal').find('#form2').find('#inputDt').text(searchManualModal.returnItem.inputDt);
			
			closeModalPopup("searchManualModal");
		});
	},
	
	//---------------------------------------------------
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// Form 초기화
		$('#writeApplyEquipmentModal').find('#form1').clearForm();
		$('#writeApplyEquipmentModal').find('#form2').clearForm();
		
		writeApplyEquipmentModal.paramItem = null;
		writeApplyEquipmentModal.returnItem = null;
	}
};
	
</script>
