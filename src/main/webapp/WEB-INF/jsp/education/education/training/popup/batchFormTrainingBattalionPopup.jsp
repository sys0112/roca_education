<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 전국단위 교육대대 일괄생성 모달 -->
<div class="modal fade" id="batchFormTrainingBattalionModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">전국단위 교육대대 편성</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form class="form-valid" name="searchForm" id="searchForm">
					<input type="hidden" name="s_gwajeongGb" id="s_gwajeongGb" />
					<input type="hidden" name="s_chasu" id="s_chasu" />
					<!-- 상단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row mb-2">
								<div class="col-sm-4">
									<label for="s_year" class="form-label">훈련년도</label>
									<input type="text" class="form-control form-control-sm text-center" name="s_year" id="s_year" readonly />
								</div>
								<div class="col-sm-8">
									<label for="gwajeongGbNm" class="form-label">과정구분</label>
									<input type="text" class="form-control form-control-sm text-center" name="gwajeongGbNm" id="gwajeongGbNm" readonly />
								</div>
							</div>
							<div class="row mb-1">
								<div class="col-sm-12">
									<label for="hunryeonNm" class="form-label">훈련명</label>
									<input type="text" class="form-control form-control-sm text-center" name="hunryeonNm" id="hunryeonNm" readonly />
								</div>
							</div>
						</div>
					</div>
					
					<!-- 하단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row">
								<div class="col-sm-12">
									<table class="table table-bordered border-secondary-subtle text-center align-middle">
										<tr>
											<td class="table-primary w-50">분대별 기본인원</td>
											<td>
												<input type="number" maxlength="2" value="9" class="form-control form-control-sm text-center" name="s_inwon" id="s_inwon" />
											</td>
										</tr>
									</table>
								</div>
							</div>
							<div class="row align-items-center mb-1">
								<div class="col-12 d-flex" id="batchFormTrainingBattalionModal-myContainer">
									<div id="batchFormTrainingBattalionModal-myGrid" class="slick-container alpine-theme w-100"></div>
								</div>
							</div>
						</div>
					</div>
				</form>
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
	$("#batchFormTrainingBattalionModal").on('shown.bs.modal', function() {
		// 파라미터값 할당
		$('#batchFormTrainingBattalionModal').find('#searchForm').setDataToForm(batchFormTrainingBattalionModal.paramItem);
		
		// 조회
		batchFormTrainingBattalionModal.selectList();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#batchFormTrainingBattalionModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#batchFormTrainingBattalionModal').on('hidden.bs.modal', function() {
    	batchFormTrainingBattalionModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 일괄생성
	$("#batchFormTrainingBattalionModal").find(".confirm").on("click", function() {
		batchFormTrainingBattalionModal.batchCreate();
	});
});

//==================================================
// 전국단위 교육대대 일괄생성 모달 인스턴스 변수
//==================================================
var batchFormTrainingBattalionModal = {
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
		batchFormTrainingBattalionModal.paramItem = item;
	},

	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow : function() {
		var header = gridCommon.getHeader();
	    var headerColumnWidthDiff = gridCommon.getHeaderColumnWidthDiff();
	    const columns = gridCommon.getColumns();

		var preHeaderPanelElm = gridCommon.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${gridCommon.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#batchFormTrainingBattalionModal").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#batchFormTrainingBattalionModal").find("#" + m.id + "_colspan")[0]);
	    	}
	    	
    		if (m) {
        		if (lastColumnGroup === m.columnGroup && i>0) {
          			widthTotal += m.width;
          			headerElm.style.width = `\${widthTotal - headerColumnWidthDiff}px`;
        		} else {
            		widthTotal = m.width;
		            headerElm = document.createElement("div");
		            headerElm.className = "slick-group-header-span slick-group-header-cell slick-header-column";
		            headerElm.style.width = `\${m.width - headerColumnWidthDiff}px`;
		            headerElm.dataset.group = m.columnGroup || "";
	
		            const spanElm = document.createElement("span");
		            spanElm.className = "slick-column-name";
		            spanElm.textContent = m.columnGroupText || "";
		            headerElm.appendChild(spanElm);
		            if (spanElm.textContent == "") headerElm.classList.remove("slick-group-header-span");
		            preHeaderPanelElm.appendChild(headerElm);
		        }
		        
        		// 헤더 Merge 처리 시작
		        if (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ gridCommon.getHeaderColumn(m.id).id).position().left};
		        	mergeStartInfo.push(info);
		        }
		        
		        if (m.headerColspan && (i == (columns.length-1) || m.columnGroup != columns[i+1].columnGroup)) {
		        	var mergeCol = headerElm.cloneNode(true);
		        	mergeCol.id = m.id + "_colspan";
		        	//mergeCol.classList.remove("slick-group-header-span");
		        	mergeCol.style.position = "absolute";
		        	//mergeCol.style.backgroundColor = "var(--alpine-header-bg-color,#f8f8f8)";
		        	mergeCol.style.left = mergeStartInfo.pop().left + "px";
		        	header.appendChild(mergeCol);
		        }
		        
		        if (m.headerColspan) {
		        	// 헤더 Merge 대상 컬럼인 경우  height, top 조정
		        	$("#"+ gridCommon.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ gridCommon.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	
	//---------------------------------------------------
	// 그리드 초기화
	//---------------------------------------------------
	initGrid : function() {
		if (dataViewCommon) dataViewCommon.destroy();
		if (gridCommon) gridCommon.destroy();

		// 헤더 높이 조절
		optionsCommon.headerHeight = headerHeight*2;	// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널

		columnsCommon = [
		  	{id: "daedaeCnt"	,name: "교육대대"	,field: "daedaeCnt"		,minWidth: 100	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "jungdaeCnt"	,name: "교육중대"	,field: "jungdaeCnt"	,minWidth: 100	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "inwonA"		,name: "전체"		,field: "inwonA"		,minWidth:  80	,resizable: true	,sortable: false	,cssClass: 'text-center'	,columnGroup: "훈련대상자 인원"	,columnGroupText: "훈련대상자 인원"		,headerColspan: true},
		  	{id: "inwonM"		,name: "남"		,field: "inwonM"		,minWidth:  80	,resizable: true	,sortable: false	,cssClass: 'text-center'	,columnGroup: "훈련대상자 인원"	,columnGroupText: "훈련대상자 인원"		,headerColspan: true},
		  	{id: "inwonW"		,name: "여"		,field: "inwonW"		,minWidth:  80	,resizable: true	,sortable: false	,cssClass: 'text-center'	,columnGroup: "훈련대상자 인원"	,columnGroupText: "훈련대상자 인원"		,headerColspan: true},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#batchFormTrainingBattalionModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	    // 헤더 grouping 함수 있는 경우 실행
	    if (searchManualModal.createHeaderRow) searchManualModal.createHeaderRow();	    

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
		
		// 헤더 grouping 관련 다시 그리기
		gridCommon.onRendered.subscribe(function (e, args) {
			batchFormTrainingBattalionModal.createHeaderRow();
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/education/education/training/formTrainingBattalion/selectPersonList.do",
				data : batchFormTrainingBattalionModal.paramItem,
				success : batchFormTrainingBattalionModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		batchFormTrainingBattalionModal.initGrid();
		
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
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		batchFormTrainingBattalionModal.initGrid();

		batchFormTrainingBattalionModal.paramItem = {};
		batchFormTrainingBattalionModal.returnItem = {};
	},
	
	//---------------------------------------------------
	// 일괄생성
	//---------------------------------------------------
	batchCreate : async function() {
		var item = $('#batchFormTrainingBattalionModal').find('#searchForm').serializeFormData()	// 검색조건 데이터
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
				data : $('#batchFormTrainingBattalionModal').find('#searchForm').serializeFormData(),
				success : batchFormTrainingBattalionModal.batchCreateCallback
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

		closeModalPopup("batchFormTrainingBattalionModal");
	},
	
};
	
</script>
