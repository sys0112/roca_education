<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교관/훈육관 권한 부여 모달 -->
<div class="modal fade" id="copyRegisterTaskInstructorModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered" style="max-width: 1200px;">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" id="copyRegisterTaskInstructorModalTitle"></h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form class="form-valid" name="copyRegisterTaskInstructorForm" id="copyRegisterTaskInstructorForm">
					<input type="hidden" name="g_year" id="g_year" />
					<input type="hidden" name="g_gwajeongGb" id="g_gwajeongGb" />
					<input type="hidden" name="g_hunryeonChasu" id="g_hunryeonChasu" />
					<input type="hidden" name="g_gwamokCd" id="g_gwamokCd" />
					<input type="hidden" name="g_gwamokNm" id="g_gwamokNm" />
					<input type="hidden" name="g_jungdaeGb" id="g_jungdaeGb" />
					<!-- 상단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row mb-2">
								<div class="col-sm-auto">
									<input type="number" size="4" maxlength="4" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="훈련년도 선택" />
								</div>
								<div class="col-sm-auto">
									<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
								</div>
								<div class="col-sm-auto">
									<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="기수 선택"></select>
								</div>
								<div class="col-sm-auto">
									<select class="form-select form-select-sm" name="s_hunryeonGb" id="s_hunryeonGb" title="교육대 선택"></select>
								</div>
								<div class="col-sm-auto">
									<select class="form-select form-select-sm" name="s_jungdaeGb" id="s_jungdaeGb" title="중대 선택"></select>
								</div>
								<div class="col-sm-auto">
									<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSearch" id="btnSearch">조회</button>	
								</div>
							</div>
						</div>
					</div>
					
					<!-- 하단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<div class="row mb-1">
								<div class="col-sm-12">
									<div class="row align-items-center mb-2">
										<div class="col-sm-6 d-flex">
											<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
											<div class="ms-1">과정별 평가과목</div>
										</div>
										<div class="col text-end" id="rowCnt">총 0 건</div>
									</div>
									<div class="row align-items-center">
										<div class="col-12 d-flex" id="copyRegisterTaskInstructorModal-myContainer">
											<div id="copyRegisterTaskInstructorModal-myGrid" class="slick-container alpine-theme w-100"></div>
										</div>
										<div id="copyRegisterTaskInstructorModal-pagination" class="tui-pagination"></div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</form>

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-primary confirm">과제 및 점검표 복사</button>
			</div>
		</div>
	</div>
</div>

<script>
$(function() {
	// 모달 팝업 열림 이벤트
	$("#copyRegisterTaskInstructorModal").on('shown.bs.modal', function() {
		const param = copyRegisterTaskInstructorModal.paramItem;
		// 1. input 값 세팅
		setInputFormat();
		// 현재 활성화된 탭의 DOM이 완전히 렌더링된 후 모달 처리
		$('#copyRegisterTaskInstructorModal').find('#s_year').val(param.g_year);
		$('#copyRegisterTaskInstructorModal').find('#s_gwajeongGb').val(param.g_gwajeongGb).trigger('change');
		
		setTimeout(() => {
			
			$('#copyRegisterTaskInstructorModal').find('#s_hunryeonChasu').val(param.g_hunryeonChasu);
		}, 300);
		console.log("년도 : ",$('#copyRegisterTaskInstructorModal').find('#s_year').val());
		// 모달 타이틀 설정
		let titleHtml = 
			"<span style='color: blue; font-weight: bold;'>평가과제 및 평가점검표 복사</span>" +
			"<span style='color: blue;'>  -  " + param.g_gwamokNm + "</span>" +
			"<br>" +
			"<span style='font-size: 0.9em; color: #5a5a5a;'>선택하신 평가과제, 세부과제, 평가점검표가 모두 복사됩니다.</span>";
		$("#copyRegisterTaskInstructorModalTitle").html(titleHtml);
		$('#g_year').val(param.g_year);
		$('#g_gwajeongGb').val(param.g_gwajeongGb);
		$('#g_hunryeonChasu').val(param.g_hunryeonChasu);
		$('#g_gwamokNm').val(param.g_gwamokNm);
		$('#g_gwamokCd').val(param.g_gwamokCd);
		$('#g_jungdaeGb').val(param.g_jungdaeGb);
		// 그리드 초기화
		copyRegisterTaskInstructorModal.initGrid();

		// 조회
		copyRegisterTaskInstructorModal.selectList();
	});
	
	// 과정구분
    $('#copyRegisterTaskInstructorModal').find('#s_gwajeongGb').setCommonCodeList({
	     daeCd  	 : 'DC010'
	    ,sayongYn 	 : "Y"
	    ,item02		 : "Y"
	    ,callbackFunc : function() {
	    	// 훈련명 조회
		    $('#copyRegisterTaskInstructorModal').find('#s_hunryeonChasu').setCommonCodeList({
		        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
		        ,valueField  : 'chasu'
		        ,labelField  : 'gisu'
	        	,s_year      : $('#copyRegisterTaskInstructorModal').find("#s_year").val()
		        ,s_gwajeongGb: $('#copyRegisterTaskInstructorModal').find("#s_gwajeongGb").val()
		        ,optionLabel : "기수 선택"
			});
   		}
	});
	 // 검색조건: 기준 연도 변경
	$('#copyRegisterTaskInstructorModal').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
	    $('#copyRegisterTaskInstructorModal').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
        	,labelField  : 'gisu'
           	,s_year      : $('#copyRegisterTaskInstructorModal').find("#s_year").val()
   	        ,s_gwajeongGb: $('#copyRegisterTaskInstructorModal').find("#s_gwajeongGb").val()
   	        ,optionLabel : "기수 선택"
		});
	});
	// 검색조건: 기준 과정구분 변경
	$('#copyRegisterTaskInstructorModal').find("#s_gwajeongGb").on("change", function(e) {
		// 훈련명 select 설정
	    $('#copyRegisterTaskInstructorModal').find('#s_hunryeonChasu').setCommonCodeList({
	        url  	     : contextRoot + "/cadet/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
	        ,valueField  : 'chasu'
       		,labelField  : 'gisu'
        	,s_year      : $('#copyRegisterTaskInstructorModal').find("#s_year").val()
	        ,s_gwajeongGb: $('#copyRegisterTaskInstructorModal').find("#s_gwajeongGb").val()
	        ,optionLabel : "기수 선택"
		});
	});
 	// 훈련구분
    $('#copyRegisterTaskInstructorModal').find('#s_hunryeonGb').setCommonCodeList({
	     daeCd       : 'EE020'
	    ,sayongYn	 : 'Y'
	    ,optionLabel : "교육대 선택"
    	,callbackFunc : function() {
	    	// 중대 조회
		    $('#copyRegisterTaskInstructorModal').find('#s_jungdaeGb').setCommonCodeList({
		    	daeCd       : 'EE160'
	    	    ,sayongYn	 : 'Y'
    	    	,item01      : $('#copyRegisterTaskInstructorModal').find("#s_hunryeonGb").val()
	    	    ,optionLabel : "중대 선택"
			});
   		}
	});
 	
	// 검색조건: 교육대 변경
	$('#copyRegisterTaskInstructorModal').find("#s_hunryeonGb").on("change", function(e) {
		// 중대 select 설정
	    $('#copyRegisterTaskInstructorModal').find('#s_jungdaeGb').setCommonCodeList({
	    	daeCd       : 'EE160'
    	    ,sayongYn	 : 'Y'
   	    	,item01      : $('#copyRegisterTaskInstructorModal').find("#s_hunryeonGb").val()
    	    ,optionLabel : "중대 선택"
		});
	});
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#copyRegisterTaskInstructorModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#copyRegisterTaskInstructorModal').on('hidden.bs.modal', function() {
    	copyRegisterTaskInstructorModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회 버튼
    $("#copyRegisterTaskInstructorModal").find("#btnSearch").on('click', function() {
    	copyRegisterTaskInstructorModal.selectList();
    });
 	// 복사 버튼
    $("#copyRegisterTaskInstructorModal").find(".confirm").on('click', function() {
    	copyRegisterTaskInstructorModal.confirm();
    });
});

//커스텀 confirm 유틸
function showConfirmAsync(title, message) {
	return new Promise((resolve, reject) => {
		const $confirmModal = $("#confirmModal");

		// 항상 기존 이벤트 제거
		$confirmModal.find(".confirm").off("click");
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").off("click");

		// 텍스트 세팅
		$confirmModal.find(".modal-title").text(title);
		$confirmModal.find(".modal-body").html(message);

		// 이벤트 등록
		$confirmModal.find(".confirm").on("click", function () {
			$confirmModal.modal("hide");
			resolve(true);
		});
		$confirmModal.find(".cancel, .btn-close, .btn-secondary").on("click", function () {
			$confirmModal.modal("hide");
			reject(false);
		});

		// 모달 열기
		$confirmModal.modal("show");
	});
}

//==================================================
// 교관/훈육관 권한 부여 모달 인스턴스 변수
//==================================================
var copyRegisterTaskInstructorModal = {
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
		copyRegisterTaskInstructorModal.paramItem = item;
	},
	// 체크박스 행 선택기 할당 변수
	checkboxSelector01 : null,
	
	//---------------------------------------------------
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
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
	    	
	    	if ($("#copyRegisterTaskInstructorModal").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#copyRegisterTaskInstructorModal").find("#" + m.id + "_colspan")[0]);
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
		optionsCommon.headerHeight = headerHeight*2;		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널
		
		// checkboxSelector 생성
		checkboxSelector01 = new Slick.CheckboxSelectColumn({ cssClass: "text-center" });
		
		columnsCommon = [
		  	{id: "nyeondo"				,name: "연도"		,field: "nyeondo"			,minWidth:  80	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "hunryeonNm"			,name: "훈련명"	,field: "hunryeonNm"		,minWidth: 140	,resizable: true	,sortable: false},
		  	{id: "startDt"				,name: "시작기간"	,field: "startDt"			,minWidth: 80	,resizable: true	,sortable: false	,columnGroup: "훈련기간"	,columnGroupText: "훈련기간"	,headerColspan: true},
		  	{id: "endDt"				,name: "종료기간"	,field: "endDt"				,minWidth: 80	,resizable: true	,sortable: false	,columnGroup: "훈련기간"	,columnGroupText: "훈련기간"	,headerColspan: true},
		  	checkboxSelector01.getColumnDefinition(),
		  	{id: "gwajeNo"				,name: "과제"		,field: "gwajeNo"			,minWidth: 60	,resizable: true	,sortable: false},
		  	{id: "sebugwajeNmF"			,name: "세부과제"	,field: "sebugwajeNmF"		,minWidth: 140	,resizable: true	,sortable: false},
		  	{id: "baejeom"				,name: "배점"		,field: "baejeom"			,minWidth: 100	,resizable: true	,sortable: false},
		  	{id: "inputMethodNm"		,name: "입력방법"	,field: "inputMethodNm"		,minWidth: 100	,resizable: true	,sortable: false},
		  	{id: "pyeonggaMethodNm"		,name: "평가방법"	,field: "pyeonggaMethodNm"	,minWidth: 100	,resizable: true	,sortable: false},
		  	{id: "pyeonggaGbNm"			,name: "평가구분"	,field: "pyeonggaGbNm"		,minWidth: 100	,resizable: true	,sortable: false},
		  	{id: "gamjeomYn"			,name: "가감점"	,field: "gamjeomYn"			,minWidth: 100	,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#copyRegisterTaskInstructorModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
		gridCommon.registerPlugin(checkboxSelector01);
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		// 페이징 처리
	    paginationCommon = new tui.Pagination('#copyRegisterTaskInstructorModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 5
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	 	// 헤더 grouping 함수 있는 경우 실행
	    if (copyRegisterTaskInstructorModal.createHeaderRow01) copyRegisterTaskInstructorModal.createHeaderRow01();	
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#copyRegisterTaskInstructorModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
		});
		// 헤더 grouping 관련 다시 그리기
		gridCommon.onRendered.subscribe(function (e, args) {
			copyRegisterTaskInstructorModal.createHeaderRow01();
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		
		var ajaxOption = {
				url : contextRoot + "/assessment/cadet/standard/registerTaskInstructor/selectCopyRegisterTaskInstructorList.do",
				data : {
					s_year			: $("#copyRegisterTaskInstructorModal").find("#s_year").val(),
					s_gwajeongGb	: $("#copyRegisterTaskInstructorModal").find("#s_gwajeongGb").val(),
					s_hunryeonChasu	: $("#copyRegisterTaskInstructorModal").find("#s_hunryeonChasu").val(),
					s_jungdaeGb		: $("#copyRegisterTaskInstructorModal").find("#s_jungdaeGb").val(),
					g_year			: $("#copyRegisterTaskInstructorModal").find("#g_year").val(),
					g_gwajeongGb	: $("#copyRegisterTaskInstructorModal").find("#g_gwajeongGb").val(),
					g_chasu			: $("#copyRegisterTaskInstructorModal").find("#g_hunryeonChasu").val(),
					g_gwamokNm		: $("#copyRegisterTaskInstructorModal").find("#g_gwamokNm").val(),
					g_gwamokCd		: $("#copyRegisterTaskInstructorModal").find("#g_gwamokCd").val()
				},
				success : copyRegisterTaskInstructorModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		copyRegisterTaskInstructorModal.initGrid();
		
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
	
	//---------------------------------------------------
	// 복사 버튼
	//---------------------------------------------------
	confirm : async function() {
		// 변경사항 반영
		gridCommon.getEditController().commitCurrentEdit();
		var items = gridCommon.data.items;
		var selctedIdx = gridCommon.getSelectedRows();
		const selectedCount = selctedIdx.length;
		if (gridCommon.data.items.length == 0) {
			warningModal.show("확인", "복사할 평가과제 및 평가점검표가 없습니다.");
			return;
		}
		if (selectedCount <= 0) {
			warningModal.show("확인", "선택된 평가과제 및 평가점검표가 없습니다.");
			return;
		}
		var data = [];
		// 선택된 파일 데이터 추가
		for (var i = 0; i < selctedIdx.length; i++) {
			const idx = selctedIdx[i];  // 선택된 인덱스 값
			if (idx >= 0 && items[idx]) {
				data.push(items[idx]);
				console.log("items[idx]",items[idx]);
			}
		}
		if (data.length == 0) {
			warningModal.show("확인", "복사할 평가과제 및 평가점검표가 없습니다.");
			return;
		}
		const $modal = $('#copyRegisterTaskInstructorModal');
		
		try {
			// 첫 번째 확인 모달
			await showConfirmAsync("확인", "선택하신 평가과제 및 평가점검표를 복사하시겠습니까?");
			var param = $modal.find('#copyRegisterTaskInstructorForm').serializeFormData();
			
			param.dataList = JSON.stringify(data);
			// 1차 체크 요청
			const result = await $.ajax({
				url: contextRoot + "/assessment/cadet/standard/registerTaskInstructor/copyRegisterTaskInstructor.do",
				data: param,
				type: "post",
				dataType: "json"
			});
			//$("#confirmModal").modal("hide");
			setTimeout(async () => {
				await copyRegisterTaskInstructorModal.copyRegisterTaskInstructorCallback(result);
			}, 100);
			    
		} catch (error) {
			console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }
	},
	copyRegisterTaskInstructorCallback : async function(responseData) {
		try {
	        if (responseData.resultCode == "0") {
	            await alertModal.show("확인", responseData.resultMsg);
	            
	        } else {
	            await dangerModal.show("확인", responseData.resultMsg);
	        }
	    } catch (error) {
	    	console.error("복사 생성 실패:", error);
	        dangerModal.show("오류", "복사 중 오류가 발생했습니다.");
	    }

		closeModalPopup("copyRegisterTaskInstructorModal");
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
		copyRegisterTaskInstructorModal.initGrid();

		copyRegisterTaskInstructorModal.returnItem = null;
	},
	
};
	
</script>
