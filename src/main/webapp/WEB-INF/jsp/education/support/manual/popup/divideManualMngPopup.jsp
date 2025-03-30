<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교범 분할처리 모달 -->
<div class="modal fade" id="divideManualMngModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">교범 분할처리</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onClick="closeModalPopup('divideManualMngModal');"></button>
			</div>
			<div class="modal-body">
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="form1" id="form1" onSubmit="return false;">
							<input type="hidden" name="stat" id="stat" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary" style="width: 100px;">등록번호</td>
									<td colspan="3">
										<span id="deungrokNo"></span>
									</td>
									<td class="table-primary" style="width: 100px;">교범상태</td>
									<td>
										<span id="jaryoSangtaeNm"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">교범명</td>
									<td colspan="3">
										<span id="gyobeomNm"></span>
									</td>
									<td class="table-primary">발행일자</td>
									<td>
										<span id="balhaengDt"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">교범번호</td>
									<td>
										<span id="gyobeomNo"></span>
									</td>
									<td class="table-primary" style="width: 60px;">수량</td>
									<td>
										<span class="text-end"id="suryang" style="width: 80px;"></span>
									</td>
									<td class="table-primary">발행형태</td>
									<td>
										<span id="balhaengHyeongtaeNm"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">교범위치</td>
									<td colspan="3">
										<span id="gyobeomWichi"></span>
									</td>
									<td class="table-primary">최초등록일</td>
									<td>
										<span id="inputDt"></span>
									</td>
								</tr>
								<tr>
									<td class="table-primary">비고</td>
									<td colspan="5">
										<span id="bigo"></span>
									</td>
								</tr>
							</table>
						</form>
						
						<div class="row align-items-center mb-2">
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">교범 분할내역</div>
							</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-plus"></i>행추가</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-minus"></i>행삭제</button>									
						</div>
						</div>
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="divideManualMngModal-myContainer01">
								<div id="divideManualMngModal-myGrid01" class="slick-container alpine-theme w-100"></div>
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal" onClick="closeModalPopup('divideManualMngModal');">닫기</button>
				<button type="button" class="btn btn-primary divide">분할처리</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 모달 팝업 열림 이벤트
	$("#divideManualMngModal").on('shown.bs.modal', function() {
	 	// 폼에 파라미터값 할당
		$('#divideManualMngModal').find('#form1').setDataToForm(divideManualMngModal.paramItem);
	 	// 교범 분할내역 조회
		divideManualMngModal.selectList01();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#divideManualMngModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#divideManualMngModal').on('hidden.bs.modal', function() {
    	divideManualMngModal.reset();
    });
    
	// 행추가
	$('#divideManualMngModal').find("#btnAdd01").on("click", function() {
		divideManualMngModal.rowAdd01();
	});
	// 행삭제
	$('#divideManualMngModal').find("#btnDelete01").on("click", function() {
		divideManualMngModal.rowDelete01();
	});

    // 분할처리 버튼
    $("#divideManualMngModal").find(".divide").on('click', function() {
    	divideManualMngModal.divide();
    });
});

//==================================================
// 교범 분할처리 모달 인스턴스 변수
//==================================================
var divideManualMngModal = {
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
		divideManualMngModal.initGrid01();
	},

	//---------------------------------------------------
	// grid01, dataView01 초기화 
	//---------------------------------------------------
	initGrid01 : function() {
		if (divideManualMngModal.dataView01) divideManualMngModal.dataView01.destroy();
		if (divideManualMngModal.grid01) divideManualMngModal.grid01.destroy();

		divideManualMngModal.columns01 = [
		  	{id: "sunbeon"		,name: "순번"		,field: "sunbeon"	,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "deungrokNo"	,name: "등록번호"	,field: "deungrokNo",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "bunCnt"		,name: "*분할수량"	,field: "bunCnt"	,minWidth: 100	,cssClass: "text-end"	,resizable: true	,sortable: false	,editor: Slick.Editors.Integer},
		  	{id: "bigo"			,name: "비고"		,field: "bigo"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
		];
		
		// instantiate SlickGrid and SlickDataView
		divideManualMngModal.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
		divideManualMngModal.grid01 = new Slick.Grid("#divideManualMngModal-myGrid01", divideManualMngModal.dataView01, divideManualMngModal.columns01, divideManualMngModal.options01);
		divideManualMngModal.grid01.setSelectionModel(new Slick.RowSelectionModel());
		
		divideManualMngModal.resizer01 = new Slick.Plugins.Resizer({
	    	container: '#divideManualMngModal-myContainer01', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 30,  // defaults to 20
	        minHeight: 300,     // defaults to 180
	        minWidth: 150,      // defaults to 300

	        // you can also add some max values (none by default)
	        maxHeight: 150,
	        // maxWidth: 2000,
	    }
	    // the 2nd argument is an object and is optional
	    // you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
	    // for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
	    // { height: 300 }
	  	);
		divideManualMngModal.grid01.registerPlugin(divideManualMngModal.resizer01);
	  	
	    // 헤더 grouping 함수 있는 경우 실행
	    if (divideManualMngModal.createHeaderRow01) divideManualMngModal.createHeaderRow01();	    

		//---------------------------------------------------
		// 그리드 이벤트 처리
		//---------------------------------------------------
		divideManualMngModal.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
			divideManualMngModal.grid01.updateRowCount();
			divideManualMngModal.grid01.render();
		});
		
		divideManualMngModal.dataView01.onRowsChanged.subscribe(function (e, args) {
			divideManualMngModal.grid01.invalidateRows(args.rows);
			divideManualMngModal.grid01.render();
			
		});
		
		divideManualMngModal.grid01.onSort.subscribe(function (e, args) {
		    sortCol = args.sortCol.field;
		    
		 	// using native sort with comparer
		    divideManualMngModal.dataView01.sort(comparer, args.sortAsc);
		});

		divideManualMngModal.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = divideManualMngModal.dataView01.getItem(args.rows[0]);
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/education/support/manual/manualMng/selectDivideManualList.do",
			data : {
				deungrokNo: $("#divideManualMngModal").find("#deungrokNo").text(),
			},
			success : divideManualMngModal.selectListCallback01
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback01 : function(responseData, resultList) {
		// 그리드 초기화
		divideManualMngModal.initGrid01();
		
		divideManualMngModal.data01 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < divideManualMngModal.data01.length; i++){
			divideManualMngModal.data01[i].stat	= "R";
			divideManualMngModal.data01[i].id 	= "id_" + i;
			divideManualMngModal.data01[i].no 	= i + 1;
			divideManualMngModal.data01[i].sort	= (divideManualMngModal.data01[i].sort) ? divideManualMngModal.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		divideManualMngModal.dataView01.beginUpdate();
		divideManualMngModal.dataView01.setItems(divideManualMngModal.data01);
		divideManualMngModal.dataView01.endUpdate();
		
		divideManualMngModal.grid01.setFocus();
		divideManualMngModal.grid01.invalidate();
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
		divideManualMngModal.paramItem = item;
	},

	//---------------------------------------------------
	// 행 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 그리드01 변경사항 반영
		divideManualMngModal.grid01.getEditController().commitCurrentEdit();

		// 그리드01 현재 Row
		var activeRow01 = divideManualMngModal.grid01.activeRow;
		
		// 순번 최대값 찾기
		var items = divideManualMngModal.dataView01.items;
		var data = items.map(function(p) {
			return p.sunbeon;
		});
		var maxVal = Math.max.apply(null, data);

		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			sunbeon			: maxVal + 1,
			deungrokNo		: "(자동생성)",
			bunCnt			: 0,
			bigo			: "분할처리",
			orgYn			: "N",
		};
		divideManualMngModal.dataView01.beginUpdate();
		divideManualMngModal.dataView01.addItem(item);
		divideManualMngModal.dataView01.endUpdate();

		divideManualMngModal.grid01.setFocus();
		divideManualMngModal.grid01.invalidate();
		
		// 마지막 Row로 이동
		divideManualMngModal.grid01.scrollRowIntoView(divideManualMngModal.dataView01.items.length - 1);
		divideManualMngModal.grid01.setActiveCell(divideManualMngModal.dataView01.items.length - 1, 2);
	},

	//---------------------------------------------------
	// 행 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		if (divideManualMngModal.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (divideManualMngModal.grid01.activeRow === undefined || divideManualMngModal.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			divideManualMngModal.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = divideManualMngModal.grid01.activeRow;
			
			// 원 교범내역은 삭제불가
			if (divideManualMngModal.grid01.data.items[activeRow].stat == "R") {
				warningModal.show("확인", "원 교범내역은 삭제할 수 없습니다.");
				return;
			}

			// 삭제
			divideManualMngModal.dataView01.deleteItem(divideManualMngModal.grid01.data.items[activeRow].id);
			divideManualMngModal.grid01.invalidate();
		}
	},

	//---------------------------------------------------
	// 분할처리 버튼
	//---------------------------------------------------
	divide : function() {
		// 그리드01 변경사항 반영
		divideManualMngModal.grid01.getEditController().commitCurrentEdit();
		
		var data, dataDetail = [];
		data = divideManualMngModal.paramItem;	// 파라미터로 받은 값 설정
		
		var items = divideManualMngModal.grid01.data.items;
		
		// 분할건수 확인
		if (items.length == 1) {
			warningModal.show("확인", "분할내역이 1건일 경우 분할 처리할 수 없습니다.");
			return;
		}
		
		// 분할수량 합계 구하기
		var count = items.map(function(p) {
			return p.bunCnt;
		});
		var sumVal = count.reduce((a, b) => (a + b));
		
		// 수량 체크
		if (data.suryang != sumVal) {
			warningModal.show("확인", "분할수량의 합과 원 교범의 수량이 동일해야합니다.");
			return;
		}
		
		// 대여중 수량 체크
		if (data.suryang < items[0].daeyeoCnt) {
			warningModal.show("확인", "대여중인 교범수량(" + items[0].daeyeoCnt + ")이 원 교범분할수량보다 많습니다.");
			return;
		}
		
		for (var i = 0; i < items.length; i++) {
			divideManualMngModal.grid01.scrollRowIntoView(items.length - 1);
			divideManualMngModal.grid01.setActiveCell(items.length - 1, 0);
			
			// 분할수량
			if (items[i].bunCnt <= 0) {
				warningModal.show("확인", "분할수량을 입력 하십시오.");
				$("#warningModal").find(".confirm").off("click").on("click", function() {
					divideManualMngModal.grid01.scrollRowIntoView(i);
					divideManualMngModal.grid01.setActiveCell(i, 2);
				});
				return false;
			}
		}
		
		confirmModal.show("확인", "교범을 분할처리하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var param = data;						// 마스터 데이터
			param.dataList = JSON.stringify(items);	// 디테일 데이터
			var ajaxOption = {
				url : contextRoot + "/education/support/manual/manualMng/divideManual.do",
				data : param,
				success : divideManualMngModal.divideCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	divideCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			educationManualMng.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("divideManualMngModal");
	},

	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// Form 초기화
		$('#divideManualMngModal').find('#form1').clearForm();
		
		divideManualMngModal.paramItem = null;
		divideManualMngModal.returnItem = null;
	}
};
	
</script>
