<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 사용자검색 모달 (com_user_p) -->
<div class="modal fade" id="searchUserModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">사용자 검색</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-2 text-end" style="padding-right: 0px;">사용자 성명/군번</div>
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm" placeholder="성명/군번 입력..." name="s_userNm" id="s_userNm" />
							</div>
							<div class="col-sm-2 text-end" style="padding-right: 0px;">재직상태</div>
							<div class="col-sm-auto">
								<select class="form-select form-select-sm" name="s_sayongYn" id="s_jaejikGb" title="재직상태 선택"></select>
							</div>
							<div class="col-sm">
								<button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSearch" id="btnSearch">검색</button>	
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
							<div class="col-12 d-flex" id="searchUserModal-myContainer">
								<div id="searchUserModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="searchUserModal-pagination" class="tui-pagination"></div>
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
	$("#searchUserModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		searchUserModal.initGrid();

		//---------------------------------------------------
		// 검색조건 select 설정
		//---------------------------------------------------
		// 재직상태
	    $('#searchUserModal').find('#s_jaejikGb').setCommonCodeList({
		     daeCd       : 'CS080'
	      	,optionLabel : '전체'
		});

		// 검색조건 있으면 조회
		if ($("#searchUserModal").find("input[name=s_userNm]").val()) {
			searchUserModal.selectList();
		} else {
			// 그리드 초기화
			searchUserModal.initGrid();
		}
		$("#searchUserModal").find("input[name=s_userNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#searchUserModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#searchUserModal').on('hidden.bs.modal', function() {
    	searchUserModal.reset();
    });
	
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#searchUserModal").find("#btnSearch").on("click", function() {
		searchUserModal.selectList();
	});
});

//==================================================
// 사용자검색 모달 인스턴스 변수
//==================================================
var searchUserModal = {
	//---------------------------------------------------
	// 파라미터 저장 변수
	//---------------------------------------------------
	paramItem : {},

	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : {},
		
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
	    	
	    	if ($("#searchManualModal").find("#" + m.id + "_colspan")[0]) {
	    		header.removeChild($("#searchManualModal").find("#" + m.id + "_colspan")[0]);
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
		optionsCommon.headerHeight = headerHeight;		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
		optionsCommon.createPreHeaderPanel = true;		// 헤더 grouping 사용하는 경우 사용되는 패널

		columnsCommon = [
		  	{id: "no"			,name: "No."	,field: "no"		,maxWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false},
		  	{id: "userId"		,name: "아이디"	,field: "userId"	,minWidth:  90	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "userNm"		,name: "성명"		,field: "userNm"	,minWidth:  90	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "sexNm"		,name: "성별"		,field: "sexNm"		,minWidth:  40	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "buseoCd"		,name: ""		,field: "buseoCd"	,minWidth:  60	,cssClass: "text-center",resizable: false	,sortable: false	,columnGroup: "소속"	,columnGroupText: "소속"	,headerColspan: true},
		  	{id: "buseoNm"		,name: ""		,field: "buseoNm"	,minWidth: 120	,cssClass: ""			,resizable: false	,sortable: false	,columnGroup: "소속"	,columnGroupText: "소속"	,headerColspan: true},
		  	{id: "jikchaekNm"	,name: "직책"		,field: "jikchaekNm",minWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "gyegeupNm"	,name: "계급"		,field: "gyegeupNm"	,minWidth: 	80	,cssClass: "text-center",resizable: true	,sortable: false},
		  	{id: "jaejikNm"		,name: "재직상태"	,field: "jaejikNm"	,minWidth: 	80	,cssClass: "text-center",resizable: true	,sortable: false},
		];

		// 헤더 병합에 사용할 패널 추가
		optionsCommon.createPreHeaderPanel = true;
		
		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#searchUserModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#searchUserModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 10
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		// 총 건수 초기화
		$('#searchUserModal').find('#rowCnt').text("총 0 건");
		
		// 헤더 grouping 관련 그리기
		searchUserModal.createHeaderRow();

		// wire up model events to drive the grid
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#searchUserModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		// 헤더 grouping 관련 다시 그리기
		gridCommon.onRendered.subscribe(function (e, args) {
			searchUserModal.createHeaderRow();
		});

		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#searchUserModal").find(".confirm").trigger("click");
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		var ajaxOption = {
				url : contextRoot + "/common/selectUserList.do",
				data : {
					s_userNm: $("#searchUserModal").find("#s_userNm").val(),
					s_jaejikGb: $("#searchUserModal").find("#s_jaejikGb").val(),
				},
				success : searchUserModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		// 그리드 초기화
		searchUserModal.initGrid();
		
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
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		if (gridCommon.activeRow === undefined || gridCommon.activeRow === null) {
			warningModal.show("확인", "사용자를 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		searchUserModal.returnItem = {
			userGb 		: gridCommon.data.items[activeRow].userGb,		// 사용자구분
			userGbNm	: gridCommon.data.items[activeRow].userGbNm,	// 사용자구분명
			userId 		: gridCommon.data.items[activeRow].userId,		// 사용자ID
			userNm 		: gridCommon.data.items[activeRow].userNm,		// 사용자명
			gunbeon		: gridCommon.data.items[activeRow].gunbeon,		// 군번
			birthDt		: gridCommon.data.items[activeRow].birthDt,		// 생년월일
			sexCd 		: gridCommon.data.items[activeRow].sexCd,		// 성별코드
			sexNm 		: gridCommon.data.items[activeRow].sexNm,		// 성별명
			htel 		: gridCommon.data.items[activeRow].htel,		// 휴대폰번호
			email 		: gridCommon.data.items[activeRow].email,		// 이메일주소
			buseoCd 	: gridCommon.data.items[activeRow].buseoCd,		// 부서코드
			buseoNm 	: gridCommon.data.items[activeRow].buseoNm,		// 부서명
			jikchaekCd 	: gridCommon.data.items[activeRow].jikchaekCd,	// 직책코드
			jikchaekNm 	: gridCommon.data.items[activeRow].jikchaekNm,	// 직책명
			gyegeupCd 	: gridCommon.data.items[activeRow].gyegeupCd,	// 계급코드
			gyegeupNm 	: gridCommon.data.items[activeRow].gyegeupNm,	// 계급명
			jaejikGb 	: gridCommon.data.items[activeRow].jajikGb,		// 재직상태코드
			jaejikNm 	: gridCommon.data.items[activeRow].jaejikNm,	// 재직상태명
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		searchUserModal.initGrid();
		
		$("#searchUserModal").find("input[name=s_userNm]").val("");
		searchUserModal.paramItem = {};
		searchUserModal.returnItem = {};
	}
};
	
</script>
