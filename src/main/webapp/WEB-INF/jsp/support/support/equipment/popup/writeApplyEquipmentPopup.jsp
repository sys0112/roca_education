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
							<input type="hidden" name="sincheongNo" id="sincheongNo" />
							<input type="hidden" name="jakseongId" id="jakseongId" />
							<input type="hidden" name="gwamokCd" id="gwamokCd" />
							<input type="hidden" name="hunryeonNyeondo" id="hunryeonNyeondo" />
							<input type="hidden" name="hunryeonGwajeong" id="hunryeonGwajeong" />
							<input type="hidden" name="hunryeonChasu" id="hunryeonChasu" />
							<input type="hidden" name="jakseongBuseoCd" id="jakseongBuseoCd" />
							<table class="table table-bordered border-secondary-subtle text-center align-middle">
								<tr>
									<td class="table-primary" style="width: 100px;">신청번호</td>
									<td colspan="2">
										<span class="sincheongNo" id="sincheongNo"></span>
									</td>
									<td class="table-primary" style="width: 100px;">신청일자</td>
									<td colspan="3" class="text-start">
										<input type="text" class="form-control form-control-sm flatpickr date-num text-center" name="sincheongDt" id="sincheongDt" />
									</td>
								</tr>
								<tr>
									<td class="table-primary">작성자</td>
									<td style="width: 80px;">
										<span class="jakseongId" id="jakseongId"></span>
									</td>
									<td style="width: 120px;">
										<span class="jakseongNm" id="jakseongNm"></span>
									</td>
									<td class="table-primary">*사용기간</td>
									<td colspan="3">
										<div class="d-flex">
											<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 100px;" name="sayongStartDt" id="sayongStartDt" />
											<input type="text" class="form-control form-control-sm time-num text-center" placeholder="00:00" style="width: 55px;" name="sayongStartTime" id="sayongStartTime" />
											&nbsp;~&nbsp;
											<input type="text" class="form-control form-control-sm flatpickr date-num text-center" style="width: 100px;" name="sayongEndDt" id="sayongEndDt" />
											<input type="text" class="form-control form-control-sm time-num text-center" placeholder="00:00" style="width: 55px;" name="sayongEndTime" id="sayongEndTime" />
										</div>
									</td>
								</tr>
								<tr>
									<td class="table-primary">작성부서</td>
									<td colspan="2">
										<span class="jakseongBuseoNm" id="jakseongBuseoNm"></span>
									</td>
									<td class="table-primary">*사용용도</td>
									<td colspan="3">
										<input type="text" class="form-control form-control-sm" name="yongdo" id="yongdo" />
									</td>
								</tr>
								<!--  
								<tr>
									<td class="table-primary">훈련과정</td>
									<td colspan="2">
										<span class="hunryeonGwajeongNm" id="hunryeonGwajeongNm"></span>
									</td>
									<td colspan="2">
										<span class="hunryeonChasuNm" id="hunryeonChasuNm"></span>
									</td>
									<td class="table-primary" style="width: 100px;">훈련과목</td>
									<td style="width: 150px;">
										<div class="input-group input-group-sm">
											<input type="text" class="form-control form-control-sm" name="gwamokNm" id="gwamokNm" readonly />
											<button type="button" class="font-14 btn btn-outline-info px-1" style="padding-top: 4px; padding-bottom: 4px;" name="btnSearchTrainingSubject" id="btnSearchTrainingSubject">검색</button>
										</div>
									</td>
								</tr>
								-->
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
							<div class="col-sm-8 text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnAdd01"><i class="bx bx-plus"></i>행추가</button>
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-minus"></i>행삭제</button>									
								<span id="rowCnt01">총 0 건</span>
							</div>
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
	/*
	// 훈련과정 selectBox 설정
    $('#writeApplyEquipmentModal').find('#hunryeonGwajeong').setCommonCodeList({
	     daeCd       : 'DC010'
	    ,sayongYn	 : 'Y'
	    ,item02	 	 : 'Y'
      	,optionLabel : '선택'
	});
	*/

	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 과목 검색 버튼
	$('#writeApplyEquipmentModal').find("#btnSearchTrainingSubject").on("click", function(e) {
		// 훈련별 개설과목 검색 실행
		writeApplyEquipmentModal.searchTrainingSubject();
	});
	
    // 행추가 버튼
    $("#writeApplyEquipmentModal").find("#btnAdd01").on('click', function() {
    	// 행추가함수 호출
    	writeApplyEquipmentModal.rowAdd01();
    	
    });

    // 행삭제 버튼
    $("#writeApplyEquipmentModal").find("#btnDelete01").on('click', function() {
    	// 행삭제함수 호출
    	writeApplyEquipmentModal.rowDelete01();    	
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
			$("#writeApplyEquipmentModal").find("#form1").find("#stat").val(writeApplyEquipmentModal.paramItem.stat);				// 상태
			$("#writeApplyEquipmentModal").find("#form1").find("#sincheongDt").val(writeApplyEquipmentModal.paramItem.sincheongDt);
			$("#writeApplyEquipmentModal").find("#form1").find("#jakseongId").val(writeApplyEquipmentModal.paramItem.jakseongId);
			$("#writeApplyEquipmentModal").find("#form1").find("#jakseongBuseoCd").val(writeApplyEquipmentModal.paramItem.jakseongBuseoCd);
			$("#writeApplyEquipmentModal").find("#form1").find("#jakseongBuseoNm").text(writeApplyEquipmentModal.paramItem.jakseongBuseoNm);
			$("#writeApplyEquipmentModal").find("#form1").find("#sayongStartDt").val(writeApplyEquipmentModal.paramItem.sincheongDt);
			$("#writeApplyEquipmentModal").find("#form1").find("#sayongEndDt").val(writeApplyEquipmentModal.paramItem.sincheongDt);

			// span 태그 영역 설정
			$("#writeApplyEquipmentModal").find("#form1").find(".jakseongNm").text(writeApplyEquipmentModal.paramItem.jakseongNm);
			$("#writeApplyEquipmentModal").find("#form1").find(".jakseongId").text(writeApplyEquipmentModal.paramItem.jakseongId);
			$("#writeApplyEquipmentModal").find("#form1").find(".sincheongNo").text("(자동생성)");
			
			// 행추가, 행삭제, 저장버튼 활성화 
			$("#writeApplyEquipmentModal").find("#btnAdd01").attr("disabled", false);
			$("#writeApplyEquipmentModal").find("#btnDelete01").attr("disabled", false);
			$("#writeApplyEquipmentModal").find(".save").attr("disabled", false);
		} else {
			// 수정
			$("#writeApplyEquipmentModal").find("#stat").val(writeApplyEquipmentModal.paramItem.stat);				// 상태
			
			// 조회
			writeApplyEquipmentModal.selectForm1();
			writeApplyEquipmentModal.selectList01();
			writeApplyEquipmentModal.selectList02();
			writeApplyEquipmentModal.selectList03();
		}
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
	// 헤더 Grouping 함수
	//---------------------------------------------------
	createHeaderRow01 : function() {
		var header = writeApplyEquipmentModal.grid01.getHeader();
	    var headerColumnWidthDiff = writeApplyEquipmentModal.grid01.getHeaderColumnWidthDiff();
	    const columns = writeApplyEquipmentModal.grid01.getColumns();

		var preHeaderPanelElm = writeApplyEquipmentModal.grid01.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${writeApplyEquipmentModal.grid01.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#writeApplyEquipmentModal").find("#writeApplyEquipmentModal-myGrid01").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#writeApplyEquipmentModal").find("#writeApplyEquipmentModal-myGrid01").find("#" + m.id + "_colspan")[0]);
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
		        if ( (i==0 && m.headerColspan) || (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup)) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ writeApplyEquipmentModal.grid01.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ writeApplyEquipmentModal.grid01.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ writeApplyEquipmentModal.grid01.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	createHeaderRow02 : function() {
		var header = writeApplyEquipmentModal.grid02.getHeader();
	    var headerColumnWidthDiff = writeApplyEquipmentModal.grid02.getHeaderColumnWidthDiff();
	    const columns = writeApplyEquipmentModal.grid02.getColumns();

		var preHeaderPanelElm = writeApplyEquipmentModal.grid02.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${writeApplyEquipmentModal.grid02.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#writeApplyEquipmentModal").find("#writeApplyEquipmentModal-myGrid02").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#writeApplyEquipmentModal").find("#writeApplyEquipmentModal-myGrid02").find("#" + m.id + "_colspan")[0]);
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
		        if ( (i==0 && m.headerColspan) || (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup)) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ writeApplyEquipmentModal.grid02.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ writeApplyEquipmentModal.grid02.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ writeApplyEquipmentModal.grid02.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
	},
	createHeaderRow03 : function() {
		var header = writeApplyEquipmentModal.grid03.getHeader();
	    var headerColumnWidthDiff = writeApplyEquipmentModal.grid03.getHeaderColumnWidthDiff();
	    const columns = writeApplyEquipmentModal.grid03.getColumns();

		var preHeaderPanelElm = writeApplyEquipmentModal.grid03.getPreHeaderPanel();
	    preHeaderPanelElm.innerHTML = "";
	    preHeaderPanelElm.className = "slick-header-columns";
	    preHeaderPanelElm.style.left = "-1000px";
	    preHeaderPanelElm.style.width = `\${writeApplyEquipmentModal.grid03.getHeadersWidth()}px`;
	    preHeaderPanelElm.parentElement.classList.add("slick-header");
	    preHeaderPanelElm.parentElement.classList.add("slick-group-header");
	    preHeaderPanelElm.parentElement.classList.remove("slick-preheader-panel");
	    
	    var m, headerElm, lastColumnGroup = '', widthTotal = 0, mergeStartInfo = [];

	    for (var i = 0; i < columns.length; i++) {
	    	m = columns[i];
	    	
	    	if ($("#writeApplyEquipmentModal").find("#writeApplyEquipmentModal-myGrid03").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#writeApplyEquipmentModal").find("#writeApplyEquipmentModal-myGrid03").find("#" + m.id + "_colspan")[0]);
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
		        if ( (i==0 && m.headerColspan) || (i>0 && m.headerColspan && lastColumnGroup != m.columnGroup)) {
		        	// 병합 대상 첫번째 컬럼 정보
		        	var info = {"id": m.id, "left": $("#"+ writeApplyEquipmentModal.grid03.getHeaderColumn(m.id).id).position().left};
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
		        	$("#"+ writeApplyEquipmentModal.grid03.getHeaderColumn(m.id).id)[0].style.height = headerHeight + "px";
		        	$("#"+ writeApplyEquipmentModal.grid03.getHeaderColumn(m.id).id)[0].style.top = headerHeight + "px";
		        }
		        // 헤더 Merge 처리 끝

		        lastColumnGroup = m.columnGroup;
    		}
    	}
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
		  	{id: "no"				,name: "No."	,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "deungrokNo"		,name: "등록번호"	,field: "deungrokNo"	,minWidth: 120	,cssClass: "text-center",resizable: true	,sortable: false	,editor: Slick.Editors.Text						,columnGroup: "*등록번호"	,columnGroupText: "*등록번호"	,headerColspan: true	},
		  	{id: "btnSearch"		,name: "검색"		,field: "btnSearch"		,maxWidth: 	50	,cssClass: "text-center",resizable: false	,sortable: false	,formatter: Slick.Formatters.ButtonSearch		,columnGroup: "*등록번호"	,columnGroupText: "*등록번호"	,headerColspan: true	},
		  	{id: "jangbiNm"			,name: "장비명"	,field: "jangbiNm"		,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false},
		  	{id: "jangbiGbNm"		,name: "장비구분"	,field: "jangbiGbNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "boyuSuryang"		,name: "보유수량"	,field: "boyuSuryang"	,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false},
		  	{id: "suryang"			,name: "*신청수량"	,field: "suryang"		,minWidth:  60	,cssClass: "text-end"	,resizable: true	,sortable: false	,editor: Slick.Editors.Integer	,inputFormat: "only-num"},
		  	{id: "seunginGbNm"		,name: "승인구분"	,field: "seunginGbNm"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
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

		writeApplyEquipmentModal.grid01.onCellChange.subscribe(function (e, args) {
	    	// 해당 Row의 stat="R" 이면 "U"로 변경
			if (args.item.stat == "R") writeApplyEquipmentModal.dataView01.items[args.row].stat = "U";
		});
		
		writeApplyEquipmentModal.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
	    	var item = writeApplyEquipmentModal.dataView01.getItem(args.rows[0]);
		});

		// 헤더 grouping 관련 다시 그리기
		writeApplyEquipmentModal.grid01.onRendered.subscribe(function (e, args) {
			writeApplyEquipmentModal.createHeaderRow01();
		});
		
		// KeyDown 이벤트 처리
		writeApplyEquipmentModal.grid01.onKeyDown.subscribe(function (e, args) {
			if (e.keyCode == 13) {
				// 변경사항 반영
				writeApplyEquipmentModal.grid01.getEditController().commitCurrentEdit();
				var item = writeApplyEquipmentModal.dataView01.getItem(args.row);
				
				// 교육장비/교보재 현황 검색 실행
				if (args.cell == 1) writeApplyEquipmentModal.searchEquipment01(item);
			}
		});
		
		// 클릭 이벤트 처리
		writeApplyEquipmentModal.grid01.onClick.subscribe(function (e, args) {
			// 변경사항 반영
			writeApplyEquipmentModal.grid01.getEditController().commitCurrentEdit();

			var item = writeApplyEquipmentModal.dataView01.getItem(args.row);
	    	    	
			// 교육장비/교보재 현황 검색 버튼
	    	if (args.cell == 2) {
			  	if (e.getNativeEvent().target.classList.contains("btnSearch")) {
			  		// 버튼 클릭인 경우는 전체 검색
			  		writeApplyEquipmentModal.searchEquipment01(item, "all");
			  	}
	    	}
		});
	},
	
	//---------------------------------------------------
	// grid02, dataView02 초기화 
	//---------------------------------------------------
	initGrid02 : function() {
		if (writeApplyEquipmentModal.dataView02) writeApplyEquipmentModal.dataView02.destroy();
		if (writeApplyEquipmentModal.grid02) writeApplyEquipmentModal.grid02.destroy();

		writeApplyEquipmentModal.columns02 = [
		  	{id: "titleNm"	,name: ""	,field: "titleNm"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "수 령 정 보"	,columnGroupText: "수 령 정 보"	,headerColspan: true	},
		  	{id: "nm"		,name: ""	,field: "nm"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "수 령 정 보"	,columnGroupText: "수 령 정 보"	,headerColspan: true	},
		  	{id: "cheoriNm"	,name: ""	,field: "cheoriNm"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "수 령 정 보"	,columnGroupText: "수 령 정 보"	,headerColspan: true	},
		  	{id: "dt"		,name: ""	,field: "dt"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "수 령 정 보"	,columnGroupText: "수 령 정 보"	,headerColspan: true	},
		  	{id: "cheoriDt"	,name: "*"	,field: "cheoriDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "수 령 정 보"	,columnGroupText: "수 령 정 보"	,headerColspan: true	},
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
	        minHeight: 124,     // defaults to 180
	        minWidth: 100,      // defaults to 300

	        // you can also add some max values (none by default)
	        maxHeight: 124,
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
		
		// 헤더 grouping 관련 다시 그리기
		writeApplyEquipmentModal.grid02.onRendered.subscribe(function (e, args) {
			writeApplyEquipmentModal.createHeaderRow02();
		});
	},
	
	//---------------------------------------------------
	// grid03, dataView03 초기화 
	//---------------------------------------------------
	initGrid03 : function() {
		if (writeApplyEquipmentModal.dataView03) writeApplyEquipmentModal.dataView03.destroy();
		if (writeApplyEquipmentModal.grid03) writeApplyEquipmentModal.grid03.destroy();

		writeApplyEquipmentModal.columns03 = [
		  	{id: "titleNm"	,name: ""	,field: "titleNm"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "반 납 정 보"	,columnGroupText: "반 납 정 보"	,headerColspan: true	},
		  	{id: "nm"		,name: ""	,field: "nm"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "반 납 정 보"	,columnGroupText: "반 납 정 보"	,headerColspan: true	},
		  	{id: "cheoriNm"	,name: ""	,field: "cheoriNm"	,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "반 납 정 보"	,columnGroupText: "반 납 정 보"	,headerColspan: true	},
		  	{id: "dt"		,name: ""	,field: "dt"		,minWidth:  60	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "반 납 정 보"	,columnGroupText: "반 납 정 보"	,headerColspan: true	},
		  	{id: "cheoriDt"	,name: "*"	,field: "cheoriDt"	,minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false	,columnGroup: "반 납 정 보"	,columnGroupText: "반 납 정 보"	,headerColspan: true	},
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
	        minHeight: 124,     // defaults to 180
	        minWidth: 100,      // defaults to 300

	        // you can also add some max values (none by default)
	        maxHeight: 122,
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
		
		// 헤더 grouping 관련 다시 그리기
		writeApplyEquipmentModal.grid03.onRendered.subscribe(function (e, args) {
			writeApplyEquipmentModal.createHeaderRow03();
		});
	},
	
	//---------------------------------------------------
	// 리스트 조회
	//---------------------------------------------------
	// 교육장비/교보재 상세내역
	selectList01 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentDetailInfo.do",
			data : {
				sincheongNo	: writeApplyEquipmentModal.paramItem.sincheongNo,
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
			writeApplyEquipmentModal.data01[i].id 		= "id_" + i;
			writeApplyEquipmentModal.data01[i].no 		= i + 1;
			writeApplyEquipmentModal.data01[i].sort 	= (writeApplyEquipmentModal.data01[i].sort) ? writeApplyEquipmentModal.data01[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
			writeApplyEquipmentModal.data01[i].btnSearch= "검색";		// 버튼의 텍스트로 사용할 문구 설정
		}
		
		writeApplyEquipmentModal.dataView01.beginUpdate();
		writeApplyEquipmentModal.dataView01.setItems(writeApplyEquipmentModal.data01);
		writeApplyEquipmentModal.dataView01.endUpdate();
		
		writeApplyEquipmentModal.grid01.setFocus();
		writeApplyEquipmentModal.grid01.invalidate();
	},
	// 수령정보
	selectList02 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/applyEquipment/selectReceiveInfo.do",
			data : {
				sincheongNo	: writeApplyEquipmentModal.paramItem.sincheongNo,
			},
			success : writeApplyEquipmentModal.selectListCallback02
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback02 : function(responseData, resultList) {
		// 그리드 초기화
		writeApplyEquipmentModal.initGrid02();
		
		writeApplyEquipmentModal.data02 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < writeApplyEquipmentModal.data02.length; i++){
			writeApplyEquipmentModal.data02[i].stat 	= "R";
			writeApplyEquipmentModal.data02[i].id 		= "id_" + i;
			writeApplyEquipmentModal.data02[i].no 		= i + 1;
			writeApplyEquipmentModal.data02[i].sort 	= (writeApplyEquipmentModal.data02[i].sort) ? writeApplyEquipmentModal.data02[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		
		writeApplyEquipmentModal.dataView02.beginUpdate();
		writeApplyEquipmentModal.dataView02.setItems(writeApplyEquipmentModal.data02);
		writeApplyEquipmentModal.dataView02.endUpdate();
		
		writeApplyEquipmentModal.grid02.setFocus();
		writeApplyEquipmentModal.grid02.invalidate();
	},
	// 반납정보
	selectList03 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/applyEquipment/selectReturnInfo.do",
			data : {
				sincheongNo	: writeApplyEquipmentModal.paramItem.sincheongNo,
			},
			success : writeApplyEquipmentModal.selectListCallback03
		};
		ajaxRequest(ajaxOption);
	},
	selectListCallback03 : function(responseData, resultList) {
		// 그리드 초기화
		writeApplyEquipmentModal.initGrid03();
		
		writeApplyEquipmentModal.data03 = resultList;
		
		// stat, id, No. 설정
		for (var i = 0; i < writeApplyEquipmentModal.data03.length; i++){
			writeApplyEquipmentModal.data03[i].stat 	= "R";
			writeApplyEquipmentModal.data03[i].id 		= "id_" + i;
			writeApplyEquipmentModal.data03[i].no 		= i + 1;
			writeApplyEquipmentModal.data03[i].sort 	= (writeApplyEquipmentModal.data03[i].sort) ? writeApplyEquipmentModal.data03[i].sort + "" : "";	// 숫자형 컬럼값 문자형으로 변환
		}
		
		writeApplyEquipmentModal.dataView03.beginUpdate();
		writeApplyEquipmentModal.dataView03.setItems(writeApplyEquipmentModal.data03);
		writeApplyEquipmentModal.dataView03.endUpdate();
		
		writeApplyEquipmentModal.grid03.setFocus();
		writeApplyEquipmentModal.grid03.invalidate();
	},

	//---------------------------------------------------
	// 행 추가
	//---------------------------------------------------
	rowAdd01 : function() {
		// 그리드01 변경사항 반영
		writeApplyEquipmentModal.grid01.getEditController().commitCurrentEdit();

		var item = {
			stat			: "C",
			id				: "id_" + (new Date()).getTime(),
			btnSearch		: "검색",		// 버튼의 텍스트로 사용할 문구 설정
		};
		writeApplyEquipmentModal.dataView01.beginUpdate();
		writeApplyEquipmentModal.dataView01.addItem(item);
		writeApplyEquipmentModal.dataView01.endUpdate();

		writeApplyEquipmentModal.grid01.setFocus();
		writeApplyEquipmentModal.grid01.invalidate();
		
		// 마지막 Row로 이동
		writeApplyEquipmentModal.grid01.scrollRowIntoView(writeApplyEquipmentModal.dataView01.items.length - 1);
		writeApplyEquipmentModal.grid01.setActiveCell(writeApplyEquipmentModal.dataView01.items.length - 1, 1);
	},

	//---------------------------------------------------
	// 행 삭제
	//---------------------------------------------------
	rowDelete01 : function() {
		// 그리드01 변경사항 반영
		writeApplyEquipmentModal.grid01.getEditController().commitCurrentEdit();

		if (writeApplyEquipmentModal.grid01.data.items.length == 0) {
			warningModal.show("확인", "삭제할 데이터가 없습니다.");
		} else if (writeApplyEquipmentModal.grid01.activeRow === undefined || writeApplyEquipmentModal.grid01.activeRow === null) {
			warningModal.show("확인", "삭제할 데이터를 선택하십시오.");
		} else {
			// 변경사항 반영
			writeApplyEquipmentModal.grid01.getEditController().commitCurrentEdit();
			
			var activeRow = writeApplyEquipmentModal.grid01.activeRow;
			
			// 신규  Row이면 바로 삭제
			if (writeApplyEquipmentModal.grid01.data.items[activeRow].stat == "C") {
				writeApplyEquipmentModal.dataView01.deleteItem(writeApplyEquipmentModal.grid01.data.items[activeRow].id);
				writeApplyEquipmentModal.grid01.invalidate();
				return;
			}
			
			confirmModal.show("삭제확인", "[" + writeApplyEquipmentModal.grid01.data.items[activeRow].jangbiNm + "] 삭제 하시겠습니까?");
			$("#confirmModal").find(".confirm").off("click").on("click", function() {
				var ajaxOption = {
					url : contextRoot + "/support/support/equipment/applyEquipment/deleteApplyEquipmentDetail.do",
					data : writeApplyEquipmentModal.grid01.data.items[activeRow],
					success : writeApplyEquipmentModal.deleteCallback01
				};
				ajaxRequest(ajaxOption);
			});
		}
	},
	deleteCallback01 : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 삭제 성공이므로 재조회
			writeApplyEquipmentModal.selectList01();
			// 리스트 재조회
			supportApplyEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}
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
	// 교육장비/교보재 사용신청서 Form 조회
	//---------------------------------------------------
	selectForm1 : function() {
		var ajaxOption = {
			url : contextRoot + "/support/support/equipment/applyEquipment/selectApplyEquipmentInfo.do",
			data : {
				sincheongNo	: writeApplyEquipmentModal.paramItem.sincheongNo,
			},
			success : writeApplyEquipmentModal.selectForm1Callback
		};
		ajaxRequest(ajaxOption);
	},
	selectForm1Callback : function(responseData, resultList) {
		// 진행상태 '01'(신청) 아니면 행추가, 행삭제, 저장버튼 비활성화
		if (resultList.jinhaengSangtae != "01") {
			$("#writeApplyEquipmentModal").find("#btnAdd01").attr("disabled", true);
			$("#writeApplyEquipmentModal").find("#btnDelete01").attr("disabled", true);
			$("#writeApplyEquipmentModal").find(".save").attr("disabled", true);
		} else {
			$("#writeApplyEquipmentModal").find("#btnAdd01").attr("disabled", false);
			$("#writeApplyEquipmentModal").find("#btnDelete01").attr("disabled", false);
			$("#writeApplyEquipmentModal").find(".save").attr("disabled", false);
		}
	
		// 파라미터 stat = 'V'인 경우 행추가, 행삭제, 저장버튼 비활성화
		if (writeApplyEquipmentModal.paramItem.stat == "V") {
			$("#writeApplyEquipmentModal").find("#btnAdd01").attr("disabled", true);
			$("#writeApplyEquipmentModal").find("#btnDelete01").attr("disabled", true);
			$("#writeApplyEquipmentModal").find(".save").attr("disabled", true);
		}
		
		// 교육장비/교보재 사용신청서 Form에 데이터 할당
		$('#writeApplyEquipmentModal').find('#form1').setDataToForm(resultList);
	},

	//---------------------------------------------------
	// 저장 버튼
	//---------------------------------------------------
	save : function() {
		// 그리드01 변경사항 반영
		writeApplyEquipmentModal.grid01.getEditController().commitCurrentEdit();
		
		var data = [], dataDetail = [];
		if (!writeApplyEquipmentModal.checkValidForm1(data)) return;
		if (!writeApplyEquipmentModal.checkValid01(dataDetail)) return;
		
		confirmModal.show("저장확인", "교육장비/교보재 사용 신청서를 저장하시겠습니까?");
		$("#confirmModal").find(".confirm").off("click").on("click", function() {
			var param = data[0];							// 마스터 데이터
			param.dataList = JSON.stringify(dataDetail);	// 디테일 데이터

			var ajaxOption = {
				url : contextRoot + "/support/support/equipment/applyEquipment/saveApplyEquipment.do",
				data : param,
				success : writeApplyEquipmentModal.saveCallback
			};
			ajaxRequest(ajaxOption);
		});
	},
	saveCallback : function(responseData) {
		if (responseData.resultCode == "0") {
			alertModal.show("확인", responseData.resultMsg);
			// 리스트 재조회
			supportApplyEquipment.selectList01();
		} else {
			dangerModal.show("확인", responseData.resultMsg);
		}

		closeModalPopup("writeApplyEquipmentModal");
	},

	//---------------------------------------------------
	// 데이터 유효성 체크
	//---------------------------------------------------
	checkValidForm1 : function(data) {
		var item = $('#writeApplyEquipmentModal').find('#form1').serializeFormData();
		// 상태
		item.stat = writeApplyEquipmentModal.paramItem.stat;	// 화면 오픈시 파라미터로 받은 값
		
		// 사용기간 시작일자
		if (item.sayongStartDt.trim() === "") {
			warningModal.show("확인", "시작일자를 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#sayongStartDt').focus();
			});
			return false;
		}
		// 사용기간 시작시간
		if (item.sayongStartTime.trim() === "" || item.sayongStartTime.trim().length != 5) {
			warningModal.show("확인", "시작시간을 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#sayongStartTime').focus();
			});
			return false;
		}
		// 사용기간 종료일자
		if (item.sayongEndDt.trim() === "") {
			warningModal.show("확인", "종료일자를 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#sayongEndDt').focus();
			});
			return false;
		}
		// 사용기간 종료시간
		if (item.sayongEndTime.trim() === "" || item.sayongEndTime.trim().length != 5) {
			warningModal.show("확인", "종료시간을 올바르게 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#sayongEndTime').focus();
			});
			return false;
		}
		// 용도
		if (item.yongdo.trim() === "") {
			warningModal.show("확인", "용도를 입력 하십시오.");
			$("#warningModal").find(".confirm").off("click").on("click", function() {
				$('#writeApplyEquipmentModal').find('#yongdo').focus();
			});
			return false;
		}
		data.push(item);
		
		return true;
	},
	checkValid01 : function(data) {
		var items = writeApplyEquipmentModal.grid01.data.items;
		
		if (items.length == 0) {
			warningModal.show("확인", "교육장비/교보재 신청내역이 1건 이상이어야 합니다.");
			return false;
		}
		
		for (var i = 0; i < items.length; i++) {
			writeApplyEquipmentModal.grid01.scrollRowIntoView(items.length - 1);
			writeApplyEquipmentModal.grid01.setActiveCell(items.length - 1, 0);

			if (items[i].stat == "C" || items[i].stat == "U") {
				// 교육장비
				if ((items[i].deungrokNo == null || items[i].deungrokNo.trim() === "") || (items[i].jangbiNm == null || items[i].jangbiNm.trim() === "")) {
					warningModal.show("확인", "교육장비를 올바르게 선택 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						writeApplyEquipmentModal.grid01.scrollRowIntoView(i);
						writeApplyEquipmentModal.grid01.setActiveCell(i, 1);
					});
					return false;
				}
				// 교육장비 중복입력 확인
				var count = items.reduce((acc, curr) => {
					if (curr["deungrokNo"] == items[i].deungrokNo) {
						return (acc + 1);
					}
					return acc;
				}, 0);
				if (count > 1) {
					warningModal.show("확인", "이미 선택한 장비/교보재 입니다.");
					return false;
				}
				// 신청수량
				if (!(items[i].suryang) || parseInt(items[i].suryang) == 0) {
					warningModal.show("확인", "신청수량을 입력 하십시오.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						writeApplyEquipmentModal.grid01.scrollRowIntoView(i);
						writeApplyEquipmentModal.grid01.setActiveCell(i, 6);
					});
					return;
				}
				// 신청수량 > 보유수량
				if (items[i].suryang > items[i].boyuSuryang) {
					warningModal.show("확인", "보유수량을 초과하여 신청할 수 없습니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						writeApplyEquipmentModal.grid01.scrollRowIntoView(i);
						writeApplyEquipmentModal.grid01.setActiveCell(i, 6);
					});
					return;
				}
				// 수량 500개 제한
				if (parseInt(items[i].suryang) > 500) {
					warningModal.show("확인", "신청수량은 500개까지 가능합니다.");
					$("#warningModal").find(".confirm").off("click").on("click", function() {
						writeApplyEquipmentModal.grid01.scrollRowIntoView(i);
						writeApplyEquipmentModal.grid01.setActiveCell(i, 6);
					});
					return;
				}
				data.push(items[i]);
			}
		}
		
		return true;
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
			$('#writeApplyEquipmentModal').find('#form1').find('#gwamokCd').val(searchTrainingSubjectModal.returnItem.gwamokCd);
			$('#writeApplyEquipmentModal').find('#form1').find('#gwamokNm').val(searchTrainingSubjectModal.returnItem.gwamokNm);

			// span 태그 영역 설정
			$('#writeApplyEquipmentModal').find('#form1').find('.hunryeonGwajeongNm').text(searchTrainingSubjectModal.returnItem.gwajeongGbNm);
			$('#writeApplyEquipmentModal').find('#form1').find('.hunryeonChasuNm').text(searchTrainingSubjectModal.returnItem.hunryeonNm);

			closeModalPopup("searchTrainingSubjectModal");
		});
	},
	
	//---------------------------------------------------
	// 그리드01 : 교육장비/교보재 현황 검색
	//---------------------------------------------------
	searchEquipment01 : function(item, all) {
		// 코드 입력값 있으면 부서검색창 조회조건 설정
		if (item.deungrokNo && all != "all") {
			$("#searchEquipmentCurrentModal").find("#s_name").val(item.deungrokNo);
		}

		// 교육장비/교보재 현황 모달 열기
		openModalPopup("searchEquipmentCurrentModal");
		
		$("#searchEquipmentCurrentModal").find(".confirm").off("click").on("click", function() {
			if (!searchEquipmentCurrentModal.setReturnItem()) return;
			
			item.deungrokNo = searchEquipmentCurrentModal.returnItem.deungrokNo;
			item.jangbiNm = searchEquipmentCurrentModal.returnItem.jangbiNm;
			item.jangbiGbNm = searchEquipmentCurrentModal.returnItem.jangbiGbNm;
			item.boyuSuryang = searchEquipmentCurrentModal.returnItem.suryang;
			if (item.stat == "R") item.stat = "U";
			writeApplyEquipmentModal.dataView01.updateItem(item.id, item);
			
			var activeRow = writeApplyEquipmentModal.grid01.activeRow;
			writeApplyEquipmentModal.grid01.scrollRowIntoView(activeRow);
			writeApplyEquipmentModal.grid01.setActiveCell(activeRow, 6);	// 신청수량
			
			
			closeModalPopup("searchEquipmentCurrentModal");
		});
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// Form 초기화
		$('#writeApplyEquipmentModal').find('#form1').clearForm();
		
		writeApplyEquipmentModal.paramItem = null;
		writeApplyEquipmentModal.returnItem = null;
	}
};
	
</script>
