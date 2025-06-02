<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교범 대여신청 모달 -->
<div class="modal fade" id="writeApplyBorrowManualModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교범 대여신청</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('writeApplyBorrowManualModal');"></button>
			</div>
			<div class="modal-body">
				<!-- 상단 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-2 text-end" style="padding-right: 0px;">신청번호</div>
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm text-center d-inline w-25" name="s_sincheongDt" id="s_sincheongDt" disabled />
								&nbsp;-&nbsp;
								<input type="text" class="form-control form-control-sm text-center d-inline w-25" name="s_sunbeon" id="s_sunbeon" disabled />
								<span id="s_title">(자동생성)</span>
							</div>
						</div>
					</div>
				</div>
					
				<!-- 하단 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">대여 정보</div>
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
									<td class="table-primary" rowspan="4" style="width: 40px;">신청자</td>
									<td class="table-primary" style="width: 80px;">*성명</td>
									<td class="text-start input-group input-group-sm">
										<input type="text" class="form-control form-control-sm" style="width: 100px;" name="sincheongId" id="sincheongId" readonly />
										<!--  
										<button type="button" class="font-14 btn btn-outline-info px-1" style="padding-top: 4px; padding-bottom: 4px;" name="btnSearchOrganization" id="btnSearchOrganization" disabled>검색</button>
										-->
										<input type="text" class="form-control form-control-sm" style="width: 100px;" name="sincheongNm" id="sincheongNm" disabled />
									</td>
									<td class="table-primary">대여상태</td>
									<td>
										<span id="daeyeoSangtaeNm"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">계급</td>
									<td>
										<span id="suryeongGyegeupNm"></span>
									</td>
									<td class="table-primary">*대여일시</td>
									<td class="text-start input-group input-group-sm">
										<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 100px;" name="daeyeoDt" id="daeyeoDt" />
										<input type="text" class="form-control form-control-sm time-num text-center" placeholder="00:00" style="width: 55px;" name="daeyeoTime" id="daeyeoTime" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">소속</td>
									<td>
										<span id="suryeongSosokNm"></span>
									</td>
									<td class="table-primary">*반납예정일시</td>
									<td class="text-start input-group input-group-sm">
										<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 100px;" name="yejeongDt" id="yejeongDt" />
										<input type="text" class="form-control form-control-sm time-num text-center" placeholder="00:00" style="width: 55px;" name="yejeongTime" id="yejeongTime" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">*연락처</td>
									<td>
										<input type="text" class="form-control form-control-sm" name="suryeongTel" id="suryeongTel" />
									</td>
									<td class="table-primary">훈련과정</td>
									<td>
										<select class="form-select form-select-sm" name="hunryeonGwajeong" id="hunryeonGwajeong"></select>
									</td>
								</tr>
								<tr>
									<td class="table-primary" colspan="2" style="width: 120px;">*대여사유</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="daeyeoSayu" id="daeyeoSayu" />
									</td>
								</tr>
								<!--  
								<tr>
									<td class="table-primary" colspan="2">훈련차수</td>
									<td>
										<input type="text" class="form-control form-control-sm" name="hunryeonChasuNm" id="hunryeonChasuNm" readonly />
									</td>
									<td class="table-primary" style="width: 120px;">훈련과목</td>
									<td class="text-start input-group input-group-sm">
										<input type="text" class="form-control form-control-sm" name="gwamokNm" id="gwamokNm" readonly />
										<button type="button" class="font-14 btn btn-outline-info px-1" style="padding-top: 4px; padding-bottom: 4px;" name="btnSearchTrainingSubject" id="btnSearchTrainingSubject">검색</button>
									</td>
								</tr>
								-->
							</table>
						</form>
						
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">대여교범 선택</div>
							</div>
						</div>
						<form class="form-valid" name="form2" id="form2" onSubmit="return false;">
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary" style="width: 120px;">*교범검색</td>
									<td class="text-start input-group input-group-sm">
										<input type="text" class="form-control form-control-sm" name="s_gyobeomNm" id="s_gyobeomNm" />
										<button type="button" class="font-14 btn btn-outline-info px-1" style="padding-top: 4px; padding-bottom: 4px;" name="btnSearchManual" id="btnSearchManual">검색</button>
									</td>
									<td class="table-primary" style="width: 120px;">*대여수량</td>
									<td>
										<input type="text" class="form-control form-control-sm text-end only-num" name="daeyeoCnt" id="daeyeoCnt" />
									</td>
									<td class="table-primary" colspan="2" style="width: 120px;">수량정보</td>
								</tr>
								<tr>
									<td class="table-primary">등록번호</td>
									<td>
										<span id="deungrokNo"></span>
									</td>
									<td class="table-primary">교범상태</td>
									<td>
										<span id="jaryoSangtaeNm"></span>
									</td>
									<td class="table-primary" style="width: 60px;">보유</td>
									<td class="text-end">
										<span id="orgCnt"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">교범명</td>
									<td>
										<span id="gyobeomNm"></span>
									</td>
									<td class="table-primary">발행일자</td>
									<td>
										<span id="balhaengDt"></span>
									</td>
									<td class="table-primary">대여</td>
									<td class="text-end">
										<span id="chulCnt"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">교범구분</td>
									<td>
										<span id="gyobeomGbNm"></span>
									</td>
									<td class="table-primary">통제구분</td>
									<td>
										<span id="tongjeGbNm"></span>
									</td>
									<td class="table-primary">잔여</td>
									<td class="text-end">
										<span id="janyeoCnt"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">교범위치</td>
									<td>
										<span id="gyobeomWichi"></span>
									</td>
									<td class="table-primary">최초등록일</td>
									<td>
										<span id="inputDt"></span>
									</td>
									<td class="table-primary">대기</td>
									<td class="text-end">
										<span id="daegiCnt"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">비고</td>
									<td class="text-start" colspan="5">
										<span id="bigo"></span>
									</td>
								</tr>
							</table>
						</form>
						
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">연체 정보</div>
							</div>
						</div>
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="writeApplyBorrowManualModal-myContainer01">
								<div id="writeApplyBorrowManualModal-myGrid01" class="slick-container alpine-theme w-100"></div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('writeApplyBorrowManualModal');">닫기</button>
				<button type="button" class="btn btn-primary save">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 훈련과정 selectBox 설정
    $('#writeApplyBorrowManualModal').find('#hunryeonGwajeong').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
      	,optionLabel : '선택'
	});

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 훈련과정 변경
	$('#writeApplyBorrowManualModal').find("#hunryeonGwajeong").on("change", function(e) {
		$('#writeApplyBorrowManualModal').find('#hunryeonNyeondo').val("");
		$('#writeApplyBorrowManualModal').find('#hunryeonChasu').val("");
		$('#writeApplyBorrowManualModal').find('#hunryeonChasuNm').val("");
		$('#writeApplyBorrowManualModal').find('#gwamokCd').val("");
		$('#writeApplyBorrowManualModal').find('#gwamokNm').val("");
	});
	// 과목 검색 버튼
	$('#writeApplyBorrowManualModal').find("#btnSearchTrainingSubject").on("click", function(e) {
		// 훈련별 개설과목 검색 실행
		writeApplyBorrowManualModal.searchTrainingSubject();
	});
	// 교범검색 input 엔터키
	$('#writeApplyBorrowManualModal').find("#s_gyobeomNm").on("keydown", function(e) {
		// 교범 검색 실행
		if (e.keyCode == 13) writeApplyBorrowManualModal.searchManual();
	});
	// 교범 검색 버튼
	$('#writeApplyBorrowManualModal').find("#btnSearchManual").on("click", function(e) {
		// 교범 검색 실행
		writeApplyBorrowManualModal.searchManual("all");
	});
	
	// 모달 팝업 열림 이벤트
	$("#writeApplyBorrowManualModal").on('shown.bs.modal', function() {
		// input 포맷 설정
		setInputFormat();

		// flatpickr 설정
	    flatpickr($('#writeApplyBorrowManualModal').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true}); 

		//---------------------------------------------------
		// stat 값에 따라 설정
		//---------------------------------------------------
		if (writeApplyBorrowManualModal.paramItem.stat == "C") {
			// 신규
			$("#writeApplyBorrowManualModal").find("#stat").val(writeApplyBorrowManualModal.paramItem.stat);				// 상태
			$("#writeApplyBorrowManualModal").find("#s_sincheongDt").val(writeApplyBorrowManualModal.paramItem.sincheongDt);
			$("#writeApplyBorrowManualModal").find("#s_sunbeon").val(writeApplyBorrowManualModal.paramItem.sunbeon);
			$("#writeApplyBorrowManualModal").find("#s_title").text("(자동생성)");
			$("#writeApplyBorrowManualModal").find("#suryeongTel").focus();
			
			// 대여 정보 Form에 데이터 할당
			$('#writeApplyBorrowManualModal').find('#form1').setDataToForm(writeApplyBorrowManualModal.paramItem);

			// Form2 조회
			writeApplyBorrowManualModal.selectForm2();
			
			// 저장버튼 활성화
			$("#writeApplyBorrowManualModal").find(".save").attr("disabled", false);
		} else {
			// 수정
			$("#writeApplyBorrowManualModal").find("#stat").val(writeApplyBorrowManualModal.paramItem.stat);				// 상태
			$("#writeApplyBorrowManualModal").find("#s_sincheongDt").val(writeApplyBorrowManualModal.paramItem.sincheongDt);
			$("#writeApplyBorrowManualModal").find("#s_sunbeon").val(writeApplyBorrowManualModal.paramItem.sunbeon);
			$("#writeApplyBorrowManualModal").find("#s_title").text("");
			
			// 조회
			writeApplyBorrowManualModal.selectForm1();
			writeApplyBorrowManualModal.selectForm2();
		}
		
		// 연체리스트 조회
		writeApplyBorrowManualModal.selectList01();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#writeApplyBorrowManualModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#writeApplyBorrowManualModal').on('hidden.bs.modal', function() {
    	writeApplyBorrowManualModal.reset();
    });
    
    // 저장 버튼
    $("#writeApplyBorrowManualModal").find(".save").on('click', function() {
    	writeApplyBorrowManualModal.save();
    });

    // 삭제 버튼
    $("#writeApplyBorrowManualModal").find(".delete").on('click', function() {
    	// 삭제함수 호출
    	supervisorDataroom.rowDelete01();
    	
    });
});

//==================================================
// 교범 대여신청 모달 인스턴스 변수
//==================================================
var writeApplyBorrowManualModal = {
	//---------------------------------------------------
	// 페이지 변수
	//---------------------------------------------------
	resizer01 : null,
	grid01 : null,
	dataView01 : null,
	data01 : [],
	columns01 : [],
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

	//---------------------------------------------------
	// 전체 그리드 초기화 
	//---------------------------------------------------
	initGridAll : function() {
		writeApplyBorrowManualModal.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (writeApplyBorrowManualModal.dataView01) writeApplyBorrowManualModal.dataView01.destroy();
		if (writeApplyBorrowManualModal.grid01) writeApplyBorrowManualModal.grid01.destroy();

		writeApplyBorrowManualModal.columns01 = [
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "sincheongDt"	,name: "신청일자"	,field: "sincheongDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "goybeomNm"	,name: "교범명"	,field: "goybeomNm"		,minWidth: 200	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "daeyeoDt"		,name: "대출일자"	,field: "daeyeoDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yejeongDt"	,name: "반납예정일",field: "yejeongDt"		,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "yeongcheIlsu"	,name: "연체일수"	,field: "yeongcheIlsu"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false},
		];
		
		// instantiate SlickGrid and SlickDataView
		writeApplyBorrowManualModal.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		writeApplyBorrowManualModal.grid01 = new Slick.Grid("#writeApplyBorrowManualModal-myGrid01", writeApplyBorrowManualModal.dataView01, writeApplyBorrowManualModal.columns01, writeApplyBorrowManualModal.options01);
		writeApplyBorrowManualModal.grid01.setSelectionModel(new Slick.RowSelectionModel());
		
		writeApplyBorrowManualModal.resizer01 = new Slick.Plugins.Resizer({ 
	    	container: '#writeApplyBorrowManualModal-myContainer01', // DOM element selector, can be an ID or a class name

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
		writeApplyBorrowManualModal.grid01.registerPlugin(writeApplyBorrowManualModal.resizer01);
	  	
	    // 헤더 grouping 함수 있는 경우 실행
	    if (writeApplyBorrowManualModal.createHeaderRow01) writeApplyBorrowManualModal.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		writeApplyBorrowManualModal.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			writeApplyBorrowManualModal.grid01.updateRowCount();
			writeApplyBorrowManualModal.grid01.render();
		});
		
		writeApplyBorrowManualModal.dataView01.onRowsChanged.subscribe(function (e, args) {
			writeApplyBorrowManualModal.grid01.invalidateRows(args.rows);
			writeApplyBorrowManualModal.grid01.render();
			
		});
		
		writeApplyBorrowManualModal.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    writeApplyBorrowManualModal.dataView01.sort(comparer, args.sortAsc);
		});

		writeApplyBorrowManualModal.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = writeApplyBorrowManualModal.dataView01.getItem(args.rows[0]);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/manual/applyBorrowManual/selectLateInfoList.do",
			data : {
				s_sincheongId: $("#writeApplyBorrowManualModal").find("#sincheongId").val(),
			},
			success : writeApplyBorrowManualModal.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		writeApplyBorrowManualModal.initGrid01();
		
		writeApplyBorrowManualModal.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < writeApplyBorrowManualModal.data01.length; i++){
			writeApplyBorrowManualModal.data01[i].stat 	= "R";
			writeApplyBorrowManualModal.data01[i].id 	= "id_" + i;
			writeApplyBorrowManualModal.data01[i].no 	= i + 1;
			writeApplyBorrowManualModal.data01[i].sort 	= (writeApplyBorrowManualModal.data01[i].sort) ? writeApplyBorrowManualModal.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		writeApplyBorrowManualModal.dataView01.beginUpdate();
		writeApplyBorrowManualModal.dataView01.setItems(writeApplyBorrowManualModal.data01);
		writeApplyBorrowManualModal.dataView01.endUpdate();
		
		writeApplyBorrowManualModal.grid01.setFocus();
		writeApplyBorrowManualModal.grid01.invalidate();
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
		writeApplyBorrowManualModal.paramItem = item;
	},

	//---------------------------------------------------
	// 대여 정보 Form 조회
	//---------------------------------------------------
	selectForm1 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/manual/applyBorrowManual/selectBorrowInfo.do",
			data : {
				s_sincheongDt	: $("#writeApplyBorrowManualModal").find("#s_sincheongDt").val(),
				s_sunbeon		: $("#writeApplyBorrowManualModal").find("#s_sunbeon").val(),
			},
			success : writeApplyBorrowManualModal.selectForm1Callback
		};
		ajaxRequest(ajaxOption);
	},
	selectForm1Callback : function(responseData, resultList) {
		// 대여상태 '01'(대출신청) 아니면 저장버튼 비활성화
		if (resultList.daeyeoSangtae != "01") {
			$("#writeApplyBorrowManualModal").find(".save").attr("disabled", true);
		} else {
			$("#writeApplyBorrowManualModal").find(".save").attr("disabled", false);
		}
	
		// 파라미터 stat = 'V'인 경우 저장버튼 비활성화
		if (writeApplyBorrowManualModal.paramItem.stat == "V") $("#writeApplyBorrowManualModal").find(".save").attr("disabled", true);
		
		// 대여 정보 Form에 데이터 할당
		$('#writeApplyBorrowManualModal').find('#form1').setDataToForm(resultList);
	},
	
	//---------------------------------------------------
	// 대여교범 정보 Form 조회
	//---------------------------------------------------
	selectForm2 : function() {
		var ajaxOption = {
				url : contextRoot + "/support/support/manual/applyBorrowManual/selectManualInfo.do",
				data : {
					s_sincheongDt	: $("#writeApplyBorrowManualModal").find("#s_sincheongDt").val(),
					s_sunbeon		: $("#writeApplyBorrowManualModal").find("#s_sunbeon").val(),
				},
				success : writeApplyBorrowManualModal.selectForm2Callback
			};
			ajaxRequest(ajaxOption);
		},
		selectForm2Callback : function(responseData, resultList) {
			// stat="U"이면 잔여수량 계산
			if (writeApplyBorrowManualModal.paramItem.stat == "U") {
				resultList.janyeoCnt = resultList.orgCnt - resultList.chulCnt;
			}
			
			// 대여교범 정보 Form에 데이터 할당
			$('#writeApplyBorrowManualModal').find('#form2').setDataToForm(resultList);
		},
	
	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : async function() {
		// 입력폼 체크전 서버 체크로직 호출
		var result = await $.ajax({
			url : contextRoot + "/support/support/manual/applyBorrowManual/checkLimit.do",
			data : {
				sincheongId: $('#writeApplyBorrowManualModal').find('#form1').find('#sincheongId').val(),
			},
			type : "post",
			dataType : "json"
		});

		if (result.resultCode != "0") {
			dangerModal.show("확인", result.resultMsg);
			return;
		}
		
		var items = $('#writeApplyBorrowManualModal').find('#form1').serializeFormData();
		// 상태
		items.stat = writeApplyBorrowManualModal.paramItem.stat;	// 화면 오픈시 파라미터로 받은 값
		// 등록번호, 대여수량, 잔여수량 추가
		items.daeyeoCnt = $('#writeApplyBorrowManualModal').find('#form2').find('#daeyeoCnt').val();
		items.deungrokNo = $('#writeApplyBorrowManualModal').find('#form2').find('#deungrokNo').text();
		items.janyeoCnt = $('#writeApplyBorrowManualModal').find('#form2').find('#janyeoCnt').text();
		
		// 신청자 연락처
		if (items.suryeongTel.trim() === "") {
			warningModal.show("확인", "신청자 연락처를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#suryeongTel').focus();
			});
			return;
		}
		// 대여일자
		if (items.daeyeoDt.trim() === "") {
			warningModal.show("확인", "대여일자를 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#daeyeoDt').focus();
			});
			return;
		}
		// 대여시간
		if (items.daeyeoTime.trim() === "" || items.daeyeoTime.trim().length != 5) {
			warningModal.show("확인", "대여시간을 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#daeyeoTime').focus();
			});
			return false;
		}
		// 반납예정일자
		if (items.yejeongDt.trim() === "") {
			warningModal.show("확인", "반납예정일를 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#yejeongDt').focus();
			});
			return;
		}
		// 반납예정시간
		if (items.yejeongTime.trim() === "" || items.yejeongTime.trim().length != 5) {
			warningModal.show("확인", "반납예정시간을 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#yejeongTime').focus();
			});
			return false;
		}
		// 반납예정일시 < 대여일시 체크
		if (items.yejeongDt.replace(/-/g, "")+items.yejeongTime.replace(/:/g, "") < items.daeyeoDt.replace(/-/g, "")+items.daeyeoTime.replace(/:/g, "")) {
			warningModal.show("확인", "대여일시, 반납예정일시를 확인 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#yejeongDt').focus();
			});
			return ;
		}
		// 대여사유
		if (items.daeyeoSayu.trim() === "") {
			warningModal.show("확인", "대여사유를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#daeyeoSayu').focus();
			});
			return;
		}
		// 등록번호
		if (items.deungrokNo.trim() === "") {
			warningModal.show("확인", "대여교범을 반드시 선택 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#s_gyobeomNm').focus();
			});
			return;
		}
		// 대여수량
		if (items.daeyeoCnt.trim() === "" || items.daeyeoCnt <= 0) {
			warningModal.show("확인", "대여수량을 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#daeyeoCnt').focus();
			});
			return;
		}
		// 대여수량 > 잔여수량
		if (items.daeyeoCnt.trim() > items.janyeoCnt) {
			warningModal.show("확인", "대여가능수량을 초과하여 신청할 수 없습니다.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyBorrowManualModal').find('#daeyeoCnt').focus();
			});
			return;
		}
		
		confirmModal.show("저장확인", "교범 대여신청서를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var data = [];
			data.push(items);

			var ajaxOption = {
				url : contextRoot + "/support/support/manual/applyBorrowManual/saveBorrow.do",
				data : {"dataList": JSON.stringify(data)},
				success : writeApplyBorrowManualModal.saveCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			supportApplyBorrowManual.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("writeApplyBorrowManualModal");
	},

	//---------------------------------------------------
	// 훈련별 개설과목 검색
	//---------------------------------------------------
	searchTrainingSubject : function() {
		// 훈련별 개설과목 모달 열기
		openModalPopup("searchTrainingSubjectModal");
		
		$("#searchTrainingSubjectModal").find(".confirm").off("click").on("click", function() {
			if (!searchTrainingSubjectModal.setReturnItem()) return;
			
			$('#writeApplyBorrowManualModal').find('#form1').find('#hunryeonNyeondo').val(searchTrainingSubjectModal.returnItem.nyeondo);
			$('#writeApplyBorrowManualModal').find('#form1').find('#hunryeonGwajeong').val(searchTrainingSubjectModal.returnItem.gwajeongGb);
			$('#writeApplyBorrowManualModal').find('#form1').find('#hunryeonChasu').val(searchTrainingSubjectModal.returnItem.chasu);
			$('#writeApplyBorrowManualModal').find('#form1').find('#hunryeonChasuNm').val(searchTrainingSubjectModal.returnItem.hunryeonNm);
			$('#writeApplyBorrowManualModal').find('#form1').find('#gwamokCd').val(searchTrainingSubjectModal.returnItem.gwamokCd);
			$('#writeApplyBorrowManualModal').find('#form1').find('#gwamokNm').val(searchTrainingSubjectModal.returnItem.gwamokNm);
			
			closeModalPopup("searchTrainingSubjectModal");
		});
	},
	
	//---------------------------------------------------
	// 교범 검색
	//---------------------------------------------------
	searchManual : function(all) {
		// 교범검색 입력값 있으면 교범검색창 조회조건 설정
		if ($('#writeApplyBorrowManualModal').find('#s_gyobeomNm').val().trim() != "" && all != "all") {
			$("#searchManualModal").find("#s_name").val($('#writeApplyBorrowManualModal').find('#s_gyobeomNm').val().trim());
		}
		// 교범 검색 모달 열기
		openModalPopup("searchManualModal");
		
		$("#searchManualModal").find(".confirm").off("click").on("click", function() {
			if (!searchManualModal.setReturnItem()) return;
			
			$('#writeApplyBorrowManualModal').find('#form2').find('#deungrokNo').text(searchManualModal.returnItem.deungrokNo);
			$('#writeApplyBorrowManualModal').find('#form2').find('#jaryoSangtaeNm').text(searchManualModal.returnItem.jaryoSangtaeNm);
			$('#writeApplyBorrowManualModal').find('#form2').find('#gyobeomNm').text(searchManualModal.returnItem.gyobeomNm);
			$('#writeApplyBorrowManualModal').find('#form2').find('#balhaengDt').text(searchManualModal.returnItem.balhaengDt);
			$('#writeApplyBorrowManualModal').find('#form2').find('#gyobeomGbNm').text(searchManualModal.returnItem.gyobeomGbNm + "/" + searchManualModal.returnItem.gyobeomBunryuNm);
			$('#writeApplyBorrowManualModal').find('#form2').find('#tongjeGbNm').text(searchManualModal.returnItem.tongjeGbNm);
			$('#writeApplyBorrowManualModal').find('#form2').find('#gyobeomWichi').text(searchManualModal.returnItem.gyobeomWichi);
			$('#writeApplyBorrowManualModal').find('#form2').find('#bigo').text(searchManualModal.returnItem.bigo);
			$('#writeApplyBorrowManualModal').find('#form2').find('#orgCnt').text(searchManualModal.returnItem.suryang);
			$('#writeApplyBorrowManualModal').find('#form2').find('#chulCnt').text(searchManualModal.returnItem.daeyeoCnt);
			$('#writeApplyBorrowManualModal').find('#form2').find('#daegiCnt').text(searchManualModal.returnItem.daegiCnt);
			$('#writeApplyBorrowManualModal').find('#form2').find('#janyeoCnt').text(searchManualModal.returnItem.janyeoCnt);
			$('#writeApplyBorrowManualModal').find('#form2').find('#inputDt').text(searchManualModal.returnItem.inputDt);
			
			closeModalPopup("searchManualModal");
		});
	},
	
	//---------------------------------------------------
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// Form 초기화
		$('#writeApplyBorrowManualModal').find('#form1').clearForm();
		$('#writeApplyBorrowManualModal').find('#form2').clearForm();
		
		writeApplyBorrowManualModal.paramItem = null;
		writeApplyBorrowManualModal.returnItem = null;
	}
};
	
</script>
