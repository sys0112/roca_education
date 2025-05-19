<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교관/훈육관 권한 부여 모달 -->
<div class="modal fade" id="searchScoreMngModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">배점등록</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form class="form-valid" name="grantInstructorForm" id="grantInstructorForm">
					<input type="hidden" name="gwajeongGb" id="gwajeongGb" />
					<input type="hidden" name="chasu" id="chasu" />
					<!-- 상단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row mb-2">
								<div class="col-sm-4">
									<label for="nyeondo" class="form-label">평가년도</label>
									<input type="text" class="form-control form-control-sm text-center" name="nyeondo" id="nyeondo" readonly />
								</div>
								<div class="col-sm-8">
									<label for="s_gwajeongGbNm" class="form-label">과정구분</label>
									<input type="text" class="form-control form-control-sm text-center" name="gwajeongGbNm" id="gwajeongGbNm" readonly />
									<input type="hidden" class="form-control form-control-sm text-center" name="gwajeongGb" id="gwajeongGb" readonly />									
								</div>
							</div>
							<div class="row mb-1">
								<div class="col-sm-12">
									<label for="s_chasuNm" class="form-label">훈련명</label>
									<input type="text" class="form-control form-control-sm text-center" name="hunryeonNm" id="hunryeonNm" readonly />
									<input type="hidden" class="form-control form-control-sm text-center" name="chasu" id="chasu" readonly />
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
									<div class="ms-1">평가과목 및 배점관리 </div>
								</div>
								<div class="col-sm-5 text-end">
									</div>
							</div>
						<!-- 그리드와 동기화할 폼 영역 -->
						<div class="row align-items-center" id="detailArea">
							<form class="col-sm-12" name="detailForm" id="detailForm">
								<input type="hidden" name="id" id="id" />
								<input type="hidden" name="stat" id="stat" />
								<!-- SQL 모든 컬럼 존재해야 함 -->
								<input type="hidden" name="orgSangwiBuseo" id="orgSangwiBuseo" />
								<table class="table table-bordered border-secondary-subtle text-center align-middle">
									<tr>
										<td class="table-primary">평가과목</td>
										<td><input type="text" class="form-control form-control-sm text-center" name="gwamokCd" id="gwamokCd" readonly />
										</td>
										<td class="table-primary">평가배점</td>
										<td><input type="text" class="form-control form-control-sm text-center" name="baejeom" id="baejeom" readonly /></td>										
									</tr>
									<tr>
										<td class="table-primary">판정구분</td>
										<td>
											<input class="form-check-input" type="checkbox" id="panjeongMethod" name="panjeongMethod" value="N">
										</td>										
									</tr>
								  </table>	
							   </form>
						    </div>
							<div class="col-sm-6 d-flex">
								<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
								<div class="ms-1">전술행군 점수 비율 </div>
							</div>						    

							<div class="row align-items-center">
								<div class="col-12 d-flex" id="searchScoreMngModal-myContainer">
									<div id="searchScoreMngModal-myGrid" class="slick-container alpine-theme w-100"></div>
								</div>
							</div>
						</div>
					</div>
				</form>

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-primary " id="btnSave01">저장</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#searchScoreMngModal").on('shown.bs.modal', function() {
		// input 포맷 설정
		setInputFormat();
		
		// Form flatpickr 설정
		flatpickr($('#searchScoreMngModal').find('.flatpickr'), {dateFormat: "Y-m-d", allowInput: true});
		
		var pm = $("#searchScoreMngModal").find("#panjeongMethod").val();
	   	if (pm == null || pm == 0 ) {
	   		$("#searchScoreMngModal").find("#panjeongMethod").val("N");
	   	}
		
		// 파라미터값 할당
		$('#searchScoreMngModal').find('#grantInstructorForm').setDataToFormModal(searchScoreMngModal.paramItem);
		
		// 배점 관리 타이틀 값 조회
		searchScoreMngModal.selectList02();
	});	
		
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchScoreMngModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchScoreMngModal').on('hidden.bs.modal', function() {
    	searchScoreMngModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 초기화
	$("#searchScoreMngModal").find(".clear").on("click", function() {
		searchScoreMngModal.clear();
	});
	// 저장
	$("#searchScoreMngModal").find("#btnSave01").on("click", function() {
		searchScoreMngModal.btnSave01();
	});
	
	
	$("#searchScoreMngModal").find("#panjeongMethod").on('change', function() {
	    //sndMap.panJeongMethod = $(this).val(); // 선택된 값 저장
	    //console.log("panJeongMethod 값: ", sndMap.panJeongMethod); // 콘솔 로그 출력
	    
	   	var pm = $("#searchScoreMngModal").find("#panjeongMethod").val();
	    
	   	if (pm == null || pm == 0 || pm == "N") {
	   		$("#searchScoreMngModal").find("#panjeongMethod").val("Y");
	   	} else {
	   		$("#searchScoreMngModal").find("#panjeongMethod").val("N");	   		
	   	}
	   	
	   	console.log("panjeongMethod : ", $("#searchScoreMngModal").find("#panjeongMethod").val());	   	
	    
		searchScoreMngModal.selectList02();
	});
});

//==================================================
// 교관/훈육관 권한 부여 모달 인스턴스 변수
//==================================================
var searchScoreMngModal = {
	resizer01 : null,
	pagination01 : null,
	grid01 : null,
	dataView01 : null,
	data01 : {},
	columns01 : [],		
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
		searchScoreMngModal.paramItem = item;
	},

	//---------------------------------------------------
	// 그리드 초기화
	//---------------------------------------------------
	initGrid : function() {
		
		var optionsCommon = {
				editable: true,
				enableAddRow: false,
				enableCellNavigation: true,
				enableColumnReorder: false,
				forceFitColumns: true,
				rowHeight: 30,
				headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
				createPreHeaderPanel: true,	        // 그리드 편집 가능 여부
			};
		
		if (dataViewCommon) dataViewCommon.destroy();
		if (gridCommon) gridCommon.destroy();

		columnsCommon = [
		  	{id: "no"			,name: "SEQ."		,field: "no"			,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "codeNm"		,name: "평가과목"	,field: "codeNm"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "baejeomBiyul"	,name: "배점비(%)"	,field: "baejeomBiyul"	,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Integer	},
		  	{id: "hsJeomsu"		,name: "환산점수"	,field: "hsJeomsu"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchScoreMngModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		searchScoreMngModal.grid01 = gridCommon; 
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
		
		var resizer = new Slick.Plugins.Resizer({
	    	container: '#searchScoreMngModal-myContainer', // DOM element selector, can be an ID or a class name

	        // optionally define some padding and dimensions
	        rightPadding: 0,    // defaults to 0
	        bottomPadding: 90,  // defaults to 20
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
		gridCommon.registerPlugin(resizer);
	  	
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
		});
		
		// 클릭 이벤트 처리
		gridCommon.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			gridCommon.getEditController().commitCurrentEdit();

			var item = dataViewCommon.getItem(args.row);
			
			//console.log("choice : ", item);
			searchScoreMngModal.choiceRow = item;
	    	    	
			// 신규(C) 아니면 return
			if (item.stat != "C") return;

		});		
		
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	
	selectList02 : function() {
		
		console.log("call.selectList02");
		
		var sndMap = {} ;

		sndMap.nyeondo 			= $("#searchScoreMngModal").find("#nyeondo").val();
		sndMap.gwajeongGb 		= $("#searchScoreMngModal").find("#gwajeongGb").val();
		sndMap.chasu 			= $("#searchScoreMngModal").find("#chasu").val();
		sndMap.gwamokCd 		= $("#searchScoreMngModal").find("#gwamokCd").val();
		sndMap.panjeongMethod 	= $("#searchScoreMngModal").find("#panjeongMethod").val();
		
		var rv = mgr.fc("/assessment/assessment/traininggrade/selectScoreMngModalList.do", sndMap, searchScoreMngModal.selectModalListCallback);
		
	},	
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectInstructorAuthList.do",
				data : {},
				success : searchScoreMngModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectModalListCallback : function(responseData) {
		// 그리드 초기화
		searchScoreMngModal.initGrid();
		
		var data = responseData.resultList;
		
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
	
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		return true;
	},
	btnSave01 : async function() {
		
		gridCommon.getEditController().commitCurrentEdit();
		// traininggradeBasicMng.choiceRow;		
		
		var sndMap 	= {};
		var data 	= [];
		
		sndMap.nyeondo 			= $("#searchScoreMngModal").find("#nyeondo").val();
		sndMap.gwajeongGb 		= $("#searchScoreMngModal").find("#gwajeongGb").val();
		sndMap.chasu 			= $("#searchScoreMngModal").find("#chasu").val();
		sndMap.gwamokCd 		= $("#searchScoreMngModal").find("#gwamokCd").val();
		sndMap.panjeongMethod 	= $("#searchScoreMngModal").find("#panjeongMethod").val();

		if (!searchScoreMngModal.checkValidBtnSave02(data)) return;
		
		sndMap.dataList = data ;

		confirmModal.show("저장확인", "저장 하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", async function() {
			
			var rv = mgr.fc("/assessment/assessment/traininggrade/saveScoringMngModal.do", sndMap, searchScoreMngModal.btnSave01Callback);
			
		});
	},
	btnSave01Callback : function(responseData) {
		
		var data 	= [];
		
		console.log("btnSave01Callback : ", responseData);
		
		if (!searchScoreMngModal.checkValidBtnSave02(data)) return;
		
		if (responseData.resultCode > "0") {
			//alertModal.show("확인", responseData.resultMsg);
			
			var rv = mgr.fc("/assessment/assessment/traininggrade/saveScoringMngModalList.do", {"dataList": JSON.stringify(data)}, searchScoreMngModal.btnSave02Callback);
			
			
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	btnSave02Callback : function(responseData) {
		
		if (responseData.resultCode > "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
	},
	
	checkValidBtnSave02 : function(data) {
		var items = gridCommon.data.items;
		var overCnt = 0; 
		console.log("Send ~~~~1 ");

		for (var i = 0; i < items.length; i++) {
			
			
			items[i].nyeondo 		= $("#searchScoreMngModal").find("#nyeondo").val();
			items[i].gwajeongGb 	= $("#searchScoreMngModal").find("#gwajeongGb").val();
			items[i].chasu 			= $("#searchScoreMngModal").find("#chasu").val();
			
			// 차수값이 없으면 수정되지 않음. 
			if (items[i].baejeomBiyul == null || items[i].baejeomBiyul == 0) {
				continue;
			}
			if (items[i].baejeomBiyul == null || items[i].baejeomBiyul == 0) {
				warningModal.show("확인", "배점비(%) 값을 입력 하십시오.");
				return false;
			}
			
			//if (items[i].hsJeomsu == null || items[i].hsJeomsu == 0) {			
			//	warningModal.show("확인", "환산점수 값을 입력 하십시오.");
			//	return false;
			//}
			
			data.push(items[i]);
			overCnt++;
			
			console.log("items[i] : ", items[i]);
		}
		if ( overCnt < 1 ) {
			warningModal.show("확인", "배점비(%) 값을 입력 하십시오.");
		}
		return true;
		
	},		
	
	checkValid01 : function(data) {
		var items = gridCommon.data.items;
		var overCnt = 0; 
		for (var i = 0; i < items.length; i++) {
			data.push(items[i]);
		}
		return true;
	},	
	
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchScoreMngModal.initGrid();

		searchScoreMngModal.returnItem = null;
	},
	
	//---------------------------------------------------
	// 초기화
	//---------------------------------------------------
	clear : function() {
		confirmModal.show("확인", "권한을 해제하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/createTrainingSchedule/clearInstructorAuth.do",
				data : $('#searchScoreMngModal').find('#grantInstructorForm').serializeFormData(),
				success : searchScoreMngModal.clearCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	clearCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("searchScoreMngModal");
	},
	
	//---------------------------------------------------
	// 권한부여
	//---------------------------------------------------
	grant : function() {
		// 시작일자
		if ($("#searchScoreMngModal").find("#startDt").val().trim() === "") {
			warningModal.show("확인", "시작일자를 입력 하십시오.");
			$("#searchScoreMngModal").find("#startDt").focus();
			return;
		}
		// 시작시간
		if ($("#searchScoreMngModal").find("#startTime").val().trim() === "") {
			warningModal.show("확인", "시작시간를 입력 하십시오.");
			$("#searchScoreMngModal").find("#startTime").focus();
			return;
		}
		// 종료일자
		if ($("#searchScoreMngModal").find("#endDt").val().trim() === "") {
			warningModal.show("확인", "종료일자를 입력 하십시오.");
			$("#searchScoreMngModal").find("#endDt").focus();
			return;
		}
		// 종료시간
		if ($("#searchScoreMngModal").find("#endTime").val().trim() === "") {
			warningModal.show("확인", "종료시간를 입력 하십시오.");
			$("#searchScoreMngModal").find("#endTime").focus();
			return;
		}
		
		confirmModal.show("확인", "권한 기간 설정하시겠습니까?\n일정이 변경되는 경우 재부여가 필요합니다.");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var ajaxOption = {
				url : contextRoot + "/education/education/basicinfo/createTrainingSchedule/grantInstructorAuth.do",
				data : $('#searchScoreMngModal').find('#grantInstructorForm').serializeFormData(),
				success : searchScoreMngModal.grantCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	grantCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("searchScoreMngModal");
	},
};
	
</script>
