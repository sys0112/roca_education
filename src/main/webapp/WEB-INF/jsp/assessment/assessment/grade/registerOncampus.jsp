<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" />
</c:set>

<div class="page-content gap-2" id="registerOncampus"
	style="padding: 10px 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i
						class="bx bx-home-alt"></i></li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm1}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm2}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm3}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm}</li>
				</ol>
			</nav>
		</div>
	</div>
	<!--end breadcrumb-->

	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div
						class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
							</select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_userId" id="s_userId" placeholder="사용자 아이디" title="사용자 아이디">
							<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect01">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_userNm" id="s_userNm" placeholder="사용자 이름" title="사용자 이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-sm-4">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택">
						</select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드" >
						<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect02">
							<i class="bx bx-search"></i>
						</button>
						<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" placeholder="과목 이름" title="과목 이름" readonly disabled tabindex="-1">
					</div>
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect03">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
	</div>
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body d-flex flex-row gap-2" style="padding: 8px;">
			<div class="card col-sm-6 overflow-scroll gap-2"
				style="height: 200px; padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-item-center">
					<div class="d-flex flex-row w-60">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div>
							과목별 세부과제 <span class="text-danger">( 성적입력할 과제를 더블클릭하세요 )</span>
						</div>
					</div>
					<div class="col-sm text-end" id="rowCnt01" style="width:100px;">총 0 건</div>
				</div>
				<div class="row align-items-center">
					<div class="col-sm-12" id="registerOncampus-myContainer01">
						<div id="registerOncampus-myGrid01"
							class="slick-container alpine-theme"></div>
					</div>
				</div>
			</div>

			<div class="card col-sm-6 overflow-scroll gap-2"
				style="height: 200px; padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-items-center">
					<div class="col-sm-6 d-flex">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div class="ms-1">등급조회</div>
					</div>
				</div>
				<div class="row align-items-center">
					<div class="col-sm-12" id="registerOncampus-myContainer02">
						<div id="registerOncampus-myGrid02"
							class="slick-container alpine-theme"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- 평가상세 -->
	<div class="card mb-1 w-100" style="height: 120px;">
		<div class="card-body d-flex align-items-center justify-content-center" style="padding:0;">
			<div class="row g-0 w-100 h-100">
				<!-- 왼쪽 열 -->
				<div class="col-4 pe-2 d-flex flex-column gap-1">
					<!-- 평가세부 라벨 -->
					<div class="row g-0 h-100">
						<div
							class="col-4 fw-bold d-flex align-items-center justify-content-center"
							style="background-color: #cfe2ff;">평가내용</div>
						<div class="col-8 d-flex align-items-start ps-2 py-1" style="height: 100px;">
							<div
								id="pyeonggaNaeyong"
								class="w-100 h-100"
								style="overflow-y: auto; white-space: pre-wrap; padding: 5px; box-sizing: border-box;">
							</div>
						</div>
					</div>
				</div>

				<!-- 오른쪽 열 -->
				<div class="col-8 ps-2 d-flex flex-column flex-fill">
					<!-- 과제특성 -->
					<div class="d-flex flex-column h-100">
						<!-- 과제특성 행 -->
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div
								class="col-12 d-flex align-items-center h-100 flex-nowrap gap-2">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100 gap-2"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">과제특성</label>
								<div class="d-flex align-items-center flex-grow-1">
									<div class="d-flex gap-4  flex-ROW">
										<div class="form-check">
											<input type="checkbox" class="form-check-input" style="box-sizing: border-box;">
											<label class="form-check-label ms-2">L&T</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input" style="box-sizing: border-box;">
											<label class="form-check-label ms-2">행동화</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input" style="box-sizing: border-box;">
											<label class="form-check-label ms-2">토의</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input" style="box-sizing: border-box;">
											<label class="form-check-label ms-2">과제물</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input" style="box-sizing: border-box;">
											<label class="form-check-label ms-2">요약</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input" style="box-sizing: border-box;">
											<label class="form-check-label ms-2">후행평가</label>
										</div>
									</div>
								</div>
							</div>
						</div>

						<!-- 평가제명 / 평가방법/ 가감점 사용 -->
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가배점</label>
								<div class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id = "baejeom" class="ms-2"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가방법</label>
								<div class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id = "panjeongMethod" style="border: none; box-sizing: border-box;"> </span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100 gap-2"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">가감점사용</label>
								<div class="d-flex align-items-center justify-content-center flex-grow-1 gap-2">
									<input type="checkbox" class="form-check-input"
										id="gamjeomUse" style="box-sizing: border-box;">
									<span id = "gamjeomUseNm" style="box-sizing: border-box;"></span>
								</div>
							</div>
						</div>

						<!-- 평가구분 / 입력방법 / 가감점 기준-->
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가구분</label>
								<div class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="pyeonggaGb"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">입력방법</label>
								<div class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="inputMethodNm"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">가감점기준</label>
									<div class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="gamjeomScore"></span>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- todo id name s_gwajeongGb-->
	<div
		class="card card-body d-flex flex-row align-items-center justify-content-center gap-4 mb-2 w-100">
		<div class="col-md-1 d-flex align-items-center gap-2">
			<label class="form-label text-nowrap" style="margin-bottom: 0;">권역구분</label>
			<select class="form-select form-select-sm" name="s_gunyeokGb" id="s_gunyeokGb"
				title="권역구분" style="max-width: 300px;">
				
			</select>
		</div>
		<div class="col-md-1 d-flex align-items-center gap-2">
			<label class="form-label text-nowrap" style="margin-bottom: 0;">학군단</label>
			<select class="form-select form-select-sm" style="max-width: 300px;" name="s_hakgundanCd" id="s_hakgundanCd"
				title="학군단" >
				
			</select>
		</div>
		<div class="col-md-1 d-flex align-items-center gap-2">
			<label class="form-label text-nowrap" style="margin-bottom: 0;">분리학군단</label>
			<select class="form-select form-select-sm" style="max-width: 300px;" name="s_bunriHakgundanCd" id="s_bunriHakgundanCd"
				title="분리학군단">
				
			</select>
		</div>
		<div class="col-md-1 d-flex align-items-center gap-2">
			<label class="form-label text-nowrap" style="margin-bottom: 0;">제출여부</label>
			<select class="form-select form-select-sm" style="max-width: 300px;" name="s_submitYn" id="s_submitYn" title="제출여부">
			</select>
		</div>
		<div class="col-auto">
			<button type="button" class="btn btn-sm btn-outline-primary w-10"
				id="btnCandidator">
				<i class="bx bx-search"></i> 조회
			</button>
		</div>
	</div>
	<div class="card mb-1 flex-fill">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-1 d-flex">
					<div class="font-14 text-primary">
						<i class="bx bx-right-arrow"></i>
					</div>
					<div class="ms-1">후보생별 성적입력</div>
				</div>
				<div class="col-sm-6 d-flex">
					<div class="d-flex align-items-center gap-4">
						<div class=" col-sm-auto d-flex align-items-center gap-2 font-14 text-primary" id="scoreForm">
							<div class="font-14 text-warning"><i class="bx bx-radio-circle"></i></div>
							<label class="form-label" style="width:250px; margin-bottom: 0; text-align:center; color:black;">점수입력</label>
							<input type="text" class="form-control form-control-sm" placeholder="" name="standartInput" id="standartInput" title="점수 입력" />
							<div class="col-sm-auto text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id=""><i class="bx bx-layer-plus"></i>일괄적용</button>
							</div>
							<div class="font-14 text-warning"><i class="bx bx-radio-circle"></i></div>
							<label class="form-label" style="width:200px; margin-bottom: 0; text-align:center; color:black;">가감점</label>
							<input type="text" class="form-control form-control-sm" placeholder="" name="" id="" title="" />
							<div class="col-sm-auto text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id=""><i class="bx bx-layer-plus"></i>일괄적용</button>
							</div>
							<div class="col-sm-auto text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" style="width:120px" id=""><i class="bx bx-layer-plus"></i>점수재계산</button>
							</div>
						</div>
 						
						<div class=" col-sm-auto d-flex align-items-center gap-2 font-14 text-primary" id="gradeForm">
							<div class="font-14 text-warning"><i class="bx bx-radio-circle"></i></div>
							<label class="form-label" style="width:200px; margin-bottom: 0; text-align:center; color:black;">등급입력</label>
							<select class="form-select form-select-sm" name="gradeInput" id="gradeInput">
							</select>
							<div class="col-sm-auto text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id=""><i class="bx bx-layer-plus"></i>일괄적용</button>
							</div>
							<div class="font-14 text-warning"><i class="bx bx-radio-circle"></i></div>
							<label class="form-label" style="width:150px; margin-bottom: 0; text-align:center; color:black;">가감점</label>
							<input type="text" class="form-control form-control-sm" placeholder="" name="" id="" />
							<div class="col-sm-auto text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id=""><i class="bx bx-layer-plus"></i>일괄적용</button>
							</div>
						</div>
						
						<div class=" col-sm-auto d-flex align-items-center gap-2 font-14 text-primary" id="standardForm">
							<div class="font-14 text-warning"><i class="bx bx-radio-circle"></i></div>
							<label class="form-label" style="width:200px; margin-bottom: 0; text-align:center; color:black;">기준 입력</label>
							<input type="text" class="form-control form-control-sm" placeholder="" name="standartInput" id="standartInput" title="기준 입력" />
							<div class="col-sm-auto text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id=""><i class="bx bx-layer-plus"></i>일괄적용</button>
							</div>
							<div class="font-14 text-warning"><i class="bx bx-radio-circle"></i></div>
							<label class="form-label" style="width:200px; margin-bottom: 0; text-align:center; color:black;">가감점</label>
							<input type="text" class="form-control form-control-sm" placeholder="" name="" id="" />
							<div class="col-sm-auto text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id=""><i class="bx bx-layer-plus"></i>일괄적용</button>
							</div>
							<div class="col-sm-auto text-end">
								<button type="button" class="font-14 btn btn-sm btn-outline-primary" id=""><i class="bx bx-layer-plus"></i>점수재계산</button>
							</div>
						</div>
					</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnPubilc01"><i class="bx bx-book-add"></i>공개</button>
					<label class="col-sm text-end" id="rowCnt01" style="margin-left :20px">총 0 건</label>
				</div>
			</div>
			
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="registerOncampus-myContainer03">
					<div id="registerOncampus-myGrid03" class="slick-container alpine-theme"></div>
				</div>
				<div id="registerOncampus-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>
</div>
<script>	
	var registerOncampus = {
		menuInfo : null,
		panjeongMethod : null,
		gwamokCd: null,
		gwajeCd: null,
		sebuGwajeCd: null,
		candidatorType: 'not rank',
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
		columns03 : [],
		options01 : {
			editable: false,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			headerHeight: headerHeight,		// 헤더 높이 (멀티라인 헤더인 경우 headerHeight*2)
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
		
		damdangGbList : [],
		sodaeCdList : [],
		inputMethod: null,

		initGrid01 : function() {
			if (registerOncampus.dataView01) registerOncampus.dataView01.destroy();
			if (registerOncampus.grid01) registerOncampus.grid01.destroy();

			registerOncampus.columns01 = [
				{id: "no", name: "No.", field: "no", maxWidth: 40, cssClass: "text-center", resizable: false, sortable: false},

				// 과목명 - 그룹핑
				{id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, formatter: mergeFormatter},

				// 세부과제명으로 두 번째 열 변경
				{id: "gwajeNm", name: "세부과제명", field: "gwajeNm", minWidth: 150, cssClass: "", resizable: true, sortable: false},

				// 평가방법
				{id: "panjeongMethod", name: "평가", field: "panjeongMethod", minWidth: 60, cssClass: "text-center", resizable: true, sortable: false,
					formatter: function(row, cell, value, columnDef, dataContext) {
						if(value == "01") return "절대평가";
						else if(value == "02") return "상대평가";
						else return "";
					}
				},
				// 배점
				{id: "baejeom", name: "점수", field: "baejeom", minWidth: 60, cssClass: "text-center", resizable: true, sortable: false}
			];

			// instantiate SlickGrid and SlickDataView
			registerOncampus.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			registerOncampus.grid01 = new Slick.Grid(
				"#registerOncampus-myGrid01", 
				registerOncampus.dataView01, 
				registerOncampus.columns01, 
				registerOncampus.options01
			);
			registerOncampus.grid01.setSelectionModel(new Slick.RowSelectionModel());

			registerOncampus.resizer01 = new Slick.Plugins.Resizer({
				container: '#registerOncampus-myContainer01',
				rightPadding: 0,
				bottomPadding: 30,
				minHeight: 180,
				minWidth: 300
			});
			registerOncampus.grid01.registerPlugin(registerOncampus.resizer01);

			// 총 건수 초기화
			$('#registerOncampus').find('#rowCnt01').text("총 0 건");

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			registerOncampus.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				registerOncampus.grid01.updateRowCount();
				registerOncampus.grid01.render();
				$('#registerOncampus').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});

			registerOncampus.dataView01.onRowsChanged.subscribe(function (e, args) {
				registerOncampus.grid01.invalidateRows(args.rows);
				registerOncampus.grid01.render();
			});

			// registerOncampus.grid01.onCellChange.subscribe(function (e, args) {
			// 	registerOncampus.gwamokCd = item.gwamokCd;
			// 	registerOncampus.gwajeCd = item.gwajeCd;
			// 	registerOncampus.sebuGwajeCd = item.sebuGwajeCd;
			// });

			registerOncampus.grid01.onDblClick.subscribe(function (e, args) {
				var item = registerOncampus.dataView01.getItem(args.row);
				if (item) {
					registerOncampus.gwamokCd = item.gwamokCd;
					registerOncampus.gwajeCd = item.gwajeCd;
					registerOncampus.sebuGwajeCd = item.sebuGwajeCd;
					registerOncampus.drawRank(item);
					registerOncampus.drawSebu(item);	

					// 권역구분 설정
					$('#registerOncampus').find('#s_gunyeokGb').empty();
					$('#registerOncampus').find('#s_gunyeokGb').setCommonCodeList({
						daeCd: 'RA010',
						valueField: 'code',
						labelField: 'name',
						defaultValue: '',
						callbackFunc: function() {
							// 권역구분이 설정된 후 학군단 설정
							$('#registerOncampus').find('#s_hakgundanCd').empty();
							$('#registerOncampus').find('#s_hakgundanCd').sethakgunCodeList({
								url: contextRoot + "/assessment/assessment/grade/selectHakgundanList.do",
								gubun: 'HAKGUNDAN',
								gwonyeok_gb: $('#registerOncampus').find('#s_gunyeokGb').val(),
								valueField: 'hakgundanCd',
								labelField: 'hakgundanNm',
								defaultValue: '',
								callbackFunc: function() {
									// 학군단이 설정된 후 분리학군단 설정
									$('#registerOncampus').find('#s_bunriHakgundanCd').empty();
									$('#registerOncampus').find('#s_bunriHakgundanCd').sethakgunCodeList({
										url: contextRoot + "/assessment/assessment/grade/selectHakgundanList.do",
										gubun: 'BUNRI',
										hakgundan_cd: $('#registerOncampus').find('#s_hakgundanCd').val(),
										gwonyeok_gb: $('#registerOncampus').find('#s_gunyeokGb').val(),
										valueField: 'hakgundanCdSub',
										labelField: 'hakgundanNmSub',
										defaultValue: '',
										callbackFunc: function() {
											// 모든 셀렉터가 설정된 후 제출여부를 "미제출"로 설정
											$('#registerOncampus').find("#s_submitYn").prop('selectedIndex', 2);
										}
									});
								}
							});
						}
					});
				}
			});
		},
		
		initGrid02 : function(resultList) {
			if (registerOncampus.dataView02) registerOncampus.dataView02.destroy();
			if (registerOncampus.grid02) registerOncampus.grid02.destroy();
			
			registerOncampus.columns02 = [
				{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
				{id: "rankCd"		,name: "등급코드"		,field: "rankCd"		,minWidth:  80	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "rankNm"		,name: "등급명"		,field: "rankNm"		,minWidth: 100	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				{id: "rankNaeyong"	,name: "등급별 평가기준"	,field: "rankNaeyong"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				{id: "baejeomBiyul"	,name: "배점비율"		,field: "baejeomBiyul"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
			];

			// instantiate SlickGrid and SlickDataView
			registerOncampus.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			registerOncampus.grid02 = new Slick.Grid("#registerOncampus-myGrid02", registerOncampus.dataView02, registerOncampus.columns02, registerOncampus.options02);
			registerOncampus.grid02.setSelectionModel(new Slick.RowSelectionModel());

			var detailAreaHeight = $('#registerOncampus').find('#detailArea').height();
			registerOncampus.resizer02 = new Slick.Plugins.Resizer({
				container: '#registerOncampus-myContainer02', // DOM element selector, can be an ID or a class name
			
				// optionally define some padding and dimensions
				rightPadding: 0,    // defaults to 0
				bottomPadding: 30,  // defaults to 20
				minHeight: 100,     // defaults to 180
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
			registerOncampus.grid02.registerPlugin(registerOncampus.resizer02);
			
			// 총 건수 초기화
			$('#registerOncampus').find('#rowCnt02').text("총 0 건");
			
			// 헤더 grouping 함수 있는 경우 실행
			if (registerOncampus.createHeaderRow03) registerOncampus.createHeaderRow03();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			registerOncampus.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				registerOncampus.grid02.updateRowCount();
				registerOncampus.grid02.render();
				
				// 총 건수 표시
				$('#registerOncampus').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			registerOncampus.dataView02.onRowsChanged.subscribe(function (e, args) {
				registerOncampus.grid02.invalidateRows(args.rows);
				registerOncampus.grid02.render();
			});
			
			registerOncampus.grid02.onSort.subscribe(function (e, args) {
				sortCol = args.sortCol.field;
				
				// using native sort with comparer
				registerOncampus.dataView02.sort(comparer, args.sortAsc);
			});

			registerOncampus.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") registerOncampus.dataView02.items[args.row].stat = "U";
			});
			
			registerOncampus.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = registerOncampus.dataView02.getItem(args.rows[0]);
			});

			// registerOncampus.grid02.onDblClick.subscribe(function (e, args) {
			// 	var item = registerOncampus.dataView02.getItem(args.rows[0]);
			// 	if (item) {
			// 		// registerOncampus.selectList04(item);
			// 	}
			// });
		},
		initGrid03 : function() {
			if (registerOncampus.dataView03) registerOncampus.dataView03.destroy();
			if (registerOncampus.grid03) registerOncampus.grid03.destroy();

			// 체크박스 선택기 formatter 정의
			function CheckboxFormatter(row, cell, value, columnDef, dataContext) {
				return '<input type="checkbox" class="slick-cell-checkbox" ' + (value ? 'checked="checked"' : '') + '/>';
			}

			registerOncampus.columns03 = [
				{
					id: "selector", 
					name: "", 
					field: "selected",
					width: 30, 
					minWidth: 30,
					maxWidth: 30,
					cssClass: "text-center",
					resizable: false,
					formatter: CheckboxFormatter,
					editor: Slick.Editors.Checkbox
				},
				{id: "no", name: "No", field: "no", width: 40, cssClass: "text-center"},
				{id: "joGb", name: "조구분", field: "joGb", width: 60, cssClass: "text-center"},
				{id: "sagwanNo", name: "후보생번호", field: "sagwanNo", width: 100, cssClass: "text-center"},
				{id: "kname", name: "성명", field: "kname", width: 80, cssClass: "text-center"},
				{id: "orgYeoloeYn", name: "대상제한", field: "orgYeoloeYn", width: 150, cssClass: "text-center", formatter: function(row, cell, value, columnDef, dataContext) {
					return '<input type="checkbox" ' + (value === 'Y' ? 'checked' : '') + '  />';
				}},
				{id: "yeoloeYn", name: "열외", field: "yeoloeYn", width: 150, cssClass: "text-center", formatter: function(row, cell, value, columnDef, dataContext) {
					return '<input type="checkbox" ' + (value === 'Y' ? 'checked' : '') + '  />';
				}},
				{
					id: "rankCd", 
					name: function() {
						switch(registerOncampus.inputMethod) {  // inputMethod 값에 따라 동적으로 헤더 텍스트 변경
							case "01": return "점수";
							case "02": return "등급";
							case "03": return "기준값";
							default: return "점수";
						}
					}(), 
					field: "rankCd", 
					width: 60, 
					cssClass: "text-center",
					formatter: function(row, cell, value, columnDef, dataContext) {
						if(registerOncampus.inputMethod == "02"){
							switch(value) {
								case "01":
									return "합격";
								case "02":
									return "불합격";
								case "03":
									return "재평가합격/참관";
								default:
									return value || "";
							}
						}
					}
				},
				{id: "rankJeomsu", name: "환산점수", field: "rankJeomsu", width: 80, cssClass: "text-right"},
				{
					id: "rankHwansan", 
					name: "환산등급", 
					field: "rankHwansan", 
					width: 80, 
					cssClass: "text-center",
					formatter: function(row, cell, value, columnDef, dataContext) {
						switch(value) {
							case "01":
								return "합격";
							case "02":
								return "불합격";
							case "03":
								return "재평가합격/참관";
							default:
								return value || "";
						}
					}
				},
				{id: "gajeomCd", name: "구분", field: "gajeomCd", width: 60, cssClass: "text-center",
				formatter: function(row, cell, value, columnDef, dataContext) {
						switch(value) {
							case "x":
								return "";
							case "01":
								return "가감점";
							case "02":
								return "환산점수";
							default:
								return value || "";
						}
					}
				},
				{id: "gajeomJeomsu", name: "가감점", field: "gajeomJeomsu", width: 60, cssClass: "text-right"},
				{id: "hwansanJeomsu", name: "환산점수", field: "hwansanJeomsu", width: 80, cssClass: "text-right"},
				{id: "bigo", name: "비고", field: "bigo", width: 150, cssClass: "text-left"}
			];

			// Grid 옵션 설정
			registerOncampus.options03 = {
				editable: true,
				enableAddRow: false,
				enableCellNavigation: true,
				enableColumnReorder: false,
				forceFitColumns: false,
				rowHeight: 25,
				headerHeight: 25,
				explicitInitialization: true  // 명시적 초기화 옵션 추가
			};

			// Grid 초기화
			registerOncampus.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
			registerOncampus.grid03 = new Slick.Grid(
				"#registerOncampus-myGrid03", 
				registerOncampus.dataView03, 
				registerOncampus.columns03, 
				registerOncampus.options03
			);

			// 체크박스 클릭 이벤트 처리
			registerOncampus.grid03.onClick.subscribe(function(e, args) {
				if ($(e.target).hasClass("slick-cell-checkbox")) {
					var item = registerOncampus.dataView03.getItem(args.row);
					item.selected = !item.selected;
					registerOncampus.dataView03.updateItem(item.id, item);
					e.stopPropagation();
				}
			});

			// Resizer 설정
			registerOncampus.resizer03 = new Slick.Plugins.Resizer({
				container: '#registerOncampus-myContainer03',
				rightPadding: 0,
				bottomPadding: 30,
				minHeight: 180,
				minWidth: 300
			});
			registerOncampus.grid03.registerPlugin(registerOncampus.resizer03);

			// 이벤트 핸들러
			registerOncampus.dataView03.onRowsChanged.subscribe(function (e, args) {
				registerOncampus.grid03.invalidateRows(args.rows);
				registerOncampus.grid03.render();
			});

			registerOncampus.dataView03.onRowCountChanged.subscribe(function (e, args) {
				registerOncampus.grid03.updateRowCount();
				registerOncampus.grid03.render();
				$('#registerOncampus').find('#rowCnt03').text("총 " + args.current + " 건");
			});

			// Grid 초기화 완료
			registerOncampus.grid03.init();
		},
		initGridAll : function() {
			this.initGrid01();
			this.initGrid02();
			this.initGrid03();
		},

		//---------------------------------------------------
		// 리스트 조회
		//---------------------------------------------------
		selectList01 : function() {
			openModalPopup('searchUserModal');
			$("#searchUserModal").find(".confirm").on("click", function(e) {
				if (searchUserModal.setReturnItem()) {
					var returnItem = searchUserModal.returnItem;
					
					// 사용자 ID와 이름 설정
					$('#registerOncampus').find("#s_userId").val(returnItem.userId);
					$('#registerOncampus').find("#s_userNm").val(returnItem.userNm);
					closeModalPopup('searchUserModal');
				}
			});
		},
		selectList02 : function() {
			openModalPopup('searchSubjectModal');
			$("#searchSubjectModal").find(".confirm").on("click", function(e) {
				if (searchSubjectModal.setReturnItem()) {
					var returnItem = searchSubjectModal.returnItem;
					
					// 과목 코드와 과목명 설정
					$('#registerOncampus').find("#s_gwamokCd").val(returnItem.gwamokCd);
					$('#registerOncampus').find("#s_gwamokNm").val(returnItem.gwamokNm);
					closeModalPopup('searchSubjectModal');
				}
			});
		},
		selectList03 : function() {
			var hunryeonChasu = $('#registerOncampus').find("#s_hunryeonChasu").val();
			var gwamokCd = $('#registerOncampus').find("#s_gwamokCd").val();

			if (!hunryeonChasu) {
				alert("훈련명을 선택하세요.");
				$('#registerOncampus').find("#s_hunryeonChasu").focus();
				return;
			}
			// 조회 실행
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectSubjectList.do",
				data : {
					s_year: $('#registerOncampus').find("#s_year").val(),
					s_gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val(),
					s_hunryeonChasu: hunryeonChasu,
					adminYn: "${LoginUserVO.assessmentAdminYn}",
					userId: "${LoginUserVO.userId}"
				},
				success : function(responseData) {
					if (responseData && responseData.resultList) {
						var resultList = responseData.resultList;
						registerOncampus.selectList03Callback(responseData, resultList);
					}
				}
			};
			ajaxRequest(ajaxOption);
		},
		//resultList 데이터에 맞춰 그리드 행을 추가하는 콜백 함수
		selectList03Callback : function(responseData, resultList) {
			registerOncampus.initGrid01();
			var count = 0;

			for (var i = 0; i < resultList.length; i++) {
				(function(item, idx) {
					var ajaxOption = {
						url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectSubjectDetailList.do",
						data : {
							nyeondo   : $('#registerOncampus').find("#s_year").val(),
							gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val(),
							chasu     : $('#registerOncampus').find("#s_hunryeonChasu").val(),
							gwamokCd  : item.gwamokCd,
							gwajeCd   : item.gwajeCd
						},
						success : function(responseData) {
							item.subList = responseData.resultList || [];
							if(item.subList.length > 0){
								item.sebuGwajeCd = item.subList[0].sebuGwajeCd;
								item.subList.forEach(function(subItem) {
									for (var key in subItem) {
										if (subItem.hasOwnProperty(key)) {
											item[key] = subItem[key];
										}
									}
								});
							} else {
								item.sebuGwajeCd = "";  // 없을 경우 공백 처리
							}
							count++;

							// 모든 세부과제가 다 불러졌을 때만 grid 갱신
							if (count === resultList.length) {
								for (var j = 0; j < resultList.length; j++){
									resultList[j].stat = "R";	
									resultList[j].id = "id_" + j;
									resultList[j].no = j + 1;
									resultList[j].sort = resultList[j].sort ? resultList[j].sort + "" : "";
								}

								registerOncampus.dataView01.beginUpdate();
								registerOncampus.dataView01.setItems(resultList);
								registerOncampus.dataView01.endUpdate();
								registerOncampus.grid01.setFocus();
								registerOncampus.grid01.invalidate();
								registerOncampus.grid01.setActiveCell(0, 0);
							}
						}
					};
					ajaxRequest(ajaxOption);
				})(resultList[i], i);
			}
		},
		selectList04 : function() {
			// 테스트 데이터
			// and SS.NYEONDO = '2020'
			// and SS.GWAJEONG_GB = '111'
			// and SS.CHASU = '1'
			// and SS.GWAMOK_CD = '00016'
			// and SS.GWAJE_CD = '04'
			// and SS.SEBU_GWAJE_CD = '04002'
			// and HD.GWONYEOK_GB = '02'
			// and HD.HAKGUNDAN_NM = '서울대(101)'
			// and SS.HWAKJEONG_YN = 'Y'
			
			// var param ={
			// 	nyeondo: $('#registerOncampus').find("#s_year").val(),
			// 	gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val(),
			// 	gwamokCd: registerOncampus.gwamokCd,
			// 	gwajeCd: registerOncampus.gwajeCd,
			// 	sebuGwajeCd: registerOncampus.sebuGwajeCd,
			// 	chasu: $('#registerOncampus').find("#s_hunryeonChasu").val(),
			// 	gunyeokGb: $('#registerOncampus').find("#s_gunyeokGb").val(),
			// 	hakgundanCd: $('#registerOncampus').find("#s_hakgundanCd").val(),
			// 	bunriHakgundanCd: $('#registerOncampus').find("#s_bunriHakgundanCd").val(),
			// 	sJeChulYn: $('#registerOncampus').find("#s_submitYn").val()
			// }

			// var param = {
			// 	nyeondo: '2020',
			// 	gwaJeongGb: '111',
			// 	chasu: '1',
			// 	gwamokCd: '00016',
			// 	gwajeCd: '04',
			// 	sebuGwajeCd: '04002',
			// 	gunyeokGb: '02',
			// 	hakgundanCd: '서울대(101)',
			// 	sJeChulYn: 'Y',
			// 	type: registerOncampus.candidatorType
			// }

			// console.log("테스트:",param);

			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/grade/registerOncampus/selectCandidatorList.do",
				data : {
					nyeondo: $('#registerOncampus').find("#s_year").val(),
					gwaJeongGb: $('#registerOncampus').find("#s_gwajeongGb").val(),
					gwamokCd: registerOncampus.gwamokCd,
					gwajeCd: registerOncampus.gwajeCd,
					sebuGwajeCd: registerOncampus.sebuGwajeCd,
					chasu: $('#registerOncampus').find("#s_hunryeonChasu").val(),
					gunyeokGb: $('#registerOncampus').find("#s_gunyeokGb").val(),
					hakgundanCd: $('#registerOncampus').find("#s_hakgundanCd").val(),
					sJeChulYn: $('#registerOncampus').find("#s_submitYn").val(),
					type: registerOncampus.candidatorType
					// nyeondo: '2020',
					// gwaJeongGb: '111',
					// chasu: '1',
					// gwamokCd: '00016',
					// gwajeCd: '04',
					// sebuGwajeCd: '04002',
					// gunyeokGb: '02',
					// hakgundanCd: '서울대(101)',
					// sJeChulYn: 'Y',
					// type: 'norank'
				},
				success : function(responseData) {
					console.log("responseData", responseData);
					registerOncampus.selectList04Callback(responseData, responseData.resultList);
				},
				error : function(error) {
					console.log(error);
				},callbackFunc(){
					registerOncampus.initGrid03()
				}
			};
			ajaxRequest(ajaxOption);
		},
		selectList04Callback : function(responseData, resultList) {
			registerOncampus.initGrid03();
			
			// 데이터 전처리
			for (var j = 0; j < resultList.length; j++) {
				resultList[j].stat = "R";    
				resultList[j].id = "id_" + j;
				resultList[j].no = j + 1;
				resultList[j].sort = resultList[j].sort ? resultList[j].sort + "" : "";
				resultList[j].selected = false;  // 체크박스 초기 상태
			}

			// DataView 업데이트
			registerOncampus.dataView03.beginUpdate();
			registerOncampus.dataView03.setItems(resultList);
			registerOncampus.dataView03.endUpdate();
			
			// Grid 업데이트
			registerOncampus.grid03.invalidate();
		},
		drawSebu : function(item) {
			// 기존 텍스트 설정
			$('#registerOncampus').find("#pyeonggaNaeyong").text(item.pyeonggaNaeyong);
			$('#registerOncampus').find("#panjeongMethod").text(item.panjeongMethod == "01" ? "절대평가" : item.panjeongMethod == "02" ? "상대평가" : item.inputMethod);
			$('#registerOncampus').find("#baejeom").text(item.baejeom);
			$('#registerOncampus').find("#pyeonggaGbNm").prop("checked", item.pyeonggaGbNm === 'Y');
			$('#registerOncampus').find("#pyeonggaGb").text(item.pyeonggaGbNm === 'Y' ? '사용' : '미사용');
			$('#registerOncampus').find("#gamjeomScore").text(item.gamjeomJeomsu ? item.gamjeomJeomsu + "점" : '');
			$('#registerOncampus').find("#inputMethodNm").text(item.inputMethodNm);
			$('#registerOncampus').find("#gamjeomUse").prop("checked", item.gamjeomUse === 'Y');
			$('#registerOncampus').find("#gamjeomUseNm").text(item.gamjeomUse === 'Y' ? '사용' : '미사용');


			// 모든 체크박스 초기화
			const checkboxes = $('#registerOncampus').find(".form-check-input");
			checkboxes.prop('checked', false);

			// gwajeTeukseong 값에 따라 해당 체크박스 체크
			if (item.gwajeTeukseong) {
				const checkboxMap = {
					'01': 0, // L&T
					'02': 1, // 행동화
					'03': 2, // 토의
					'04': 3, // 과제물
					'05': 4  // 요약
					// 후행평가는 별도 처리 필요시 '06': 5 추가
				};

				const index = checkboxMap[item.gwajeTeukseong];
				if (index !== undefined) {
					checkboxes.eq(index).prop('checked', true);
				}
			}
			registerOncampus.panjeongMethod = item.panjeongMethod;
			showInputForm(item.panjeongMethod)

			// inputMethod 값 저장
			registerOncampus.inputMethod = item.inputMethod;
			
			// grid03 다시 초기화하여 헤더 텍스트 업데이트
			if (registerOncampus.grid03) {
				registerOncampus.initGrid03();
				// 만약 데이터가 이미 있다면 다시 렌더링
				if (registerOncampus.dataView03 && registerOncampus.dataView03.getItems().length > 0) {
					registerOncampus.grid03.invalidate();
				}
			}
		},
		drawRank : function(item) {
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectRankList.do",
				data : {
					nyeondo   : $('#registerOncampus').find("#s_year").val(),
					gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val(),
					chasu     : $('#registerOncampus').find("#s_hunryeonChasu").val(),
					gwamokCd  : item.gwamokCd,
					gwajeCd   : item.gwajeCd,
					sebuGwajeCd : item.sebuGwajeCd
				},
				success : function(responseData) {
					registerOncampus.drawRankCallback(responseData, responseData.resultList || []);
				}
			};
			ajaxRequest(ajaxOption);
		},
		drawRankCallback : function(responseData, resultList) {
			// console.log("rank item:", resultList);
			registerOncampus.initGrid02(resultList);   // resultList를 넘겨야 함

			for (var j = 0; j < resultList.length; j++){
				resultList[j].stat = "R";	
				resultList[j].id = "id_" + j;
				resultList[j].no = j + 1;
			}

			registerOncampus.dataView02.beginUpdate();
			registerOncampus.dataView02.setItems(resultList);
			registerOncampus.dataView02.endUpdate();
			registerOncampus.grid02.setFocus();
			registerOncampus.grid02.invalidate();
			registerOncampus.grid02.setActiveCell(0, 0);
		},
	}

	var registerOncampusFunction = {
		mergeFormatter(row, cell, value, columnDef, dataContext) {
			// 첫 번째 행이 아니고, 이전 행의 gwamokNm과 동일하면 빈 문자열 반환
			if (row > 0) {
				var prevItem = registerOncampus.dataView01.getItem(row - 1);
				if (prevItem && prevItem.gwamokNm === value) {
					return "";
				}
			}
			// 첫 번째 행이거나 이전 행과 값이 다르면, 중앙 정렬하여 표시
			return '<div style="text-align:center; vertical-align:middle;">' + value + '</div>';
		},
		subScribeEvent(){
			$('#registerOncampus').find("#s_year").trigger('change');
			$('#registerOncampus').find("#s_gwajeongGb").trigger('change');
			$('#registerOncampus').find("#s_hunryeonChasu").trigger('change');
			$('#registerOncampus').find("#s_gunyeokGb").trigger('change');
			$('#registerOncampus').find("#s_hakgundanCd").trigger('change');
			$('#registerOncampus').find("#s_bunriHakgundanCd").trigger('change');
		},
		loadTraining(){
			$('#registerOncampus').find('#s_hunryeonChasu').empty()
			$('#registerOncampus').find('#s_hunryeonChasu').setCommonCodeList({
				url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
			,valueField  : 'chasu'
			,labelField  : 'hunryeonNm'
			,s_year      : $('#registerOncampus').find("#s_year").val()
			,s_gwajeongGb: $('#registerOncampus').find("#s_gwajeongGb").val()
			});
		},

		loadGunyeokGb(){
			$('#registerOncampus').find('#s_gunyeokGb').empty();
			$('#registerOncampus').find('#s_gunyeokGb').setCommonCodeList({
				daeCd  	 : 'RA010',
				valueField  : 'code',
				labelField  : 'name',
				defaultValue: '',
			});
		},

		loadHakgundanCd(){
			$('#registerOncampus').find('#s_hakgundanCd').empty();
			$('#registerOncampus').find('#s_hakgundanCd').sethakgunCodeList({
				url: contextRoot + "/assessment/assessment/grade/selectHakgundanList.do",  
				gubun		 : 'HAKGUNDAN',
				gwonyeok_gb : $('#registerOncampus').find('#s_gunyeokGb').val(),
				valueField  : 'hakgundanCd',
				labelField  : 'hakgundanNm',
				defaultValue: '',
			});
		},
		loadBunriHakgundanCd(){
			$('#registerOncampus').find('#s_bunriHakgundanCd').empty();
			$('#registerOncampus').find('#s_bunriHakgundanCd').sethakgunCodeList({
				url: contextRoot + "/assessment/assessment/grade/selectHakgundanList.do",
				gubun		 : 'BUNRI',
				hakgundan_cd : $('#registerOncampus').find('#s_hakgundanCd').val(),
				gwonyeok_gb : $('#registerOncampus').find('#s_gunyeokGb').val(),
				valueField  : 'hakgundanCdSub',
				labelField  : 'hakgundanNmSub',
				defaultValue: ''
			});
		},
		setOnchangeListner(registerOncampus,registerOncampusFunction){
			//---------------------------------------------------
			// 이벤트 핸들러
			//---------------------------------------------------
			$('#registerOncampus').find("#s_year").on("change", function(e) {
				registerOncampusFunction.loadTraining()
				// loadGunyeokGb()
			});	

			$('#registerOncampus').find('#s_gwajeongGb').setCommonCodeList({
				daeCd  	 : 'DC010'
				,item02		 : "Y"
				,sayongYn 	 : "Y"
				,item03		 : "110"
				,callbackFunc : function() {
					//훈련명 조회
					registerOncampusFunction.loadTraining()
				}
			});

			$('#registerOncampus').find("#s_hunryeonChasu").on("change", function(e){
				// 권역구분 select 설정
				registerOncampusFunction.loadGunyeokGb()
				registerOncampusFunction.loadHakgundanCd()
				registerOncampusFunction.loadBunriHakgundanCd()
			})

			$('#registerOncampus').find('#s_gunyeokGb').on("change", function(e) {
				registerOncampusFunction.loadHakgundanCd()
				registerOncampusFunction.loadBunriHakgundanCd()
			});

			$('#registerOncampus').find('#s_hakgundanCd').on("change", function(e) {
				registerOncampusFunction.loadBunriHakgundanCd()
			});
		},
		setClickBtnEnent(registerOncampus){
			// 조회
			$('#registerOncampus').find("#btnSelect01").on("click", function() {
			registerOncampus.selectList01();
			});
			$('#registerOncampus').find("#btnSelect02").on("click", function() {
			registerOncampus.selectList02();
			});
			$('#registerOncampus').find("#btnSelect03").on("click", function() {
			registerOncampus.selectList03();
			});
			$('#registerOncampus').find("#btnCandidator").on("click", function() {
			registerOncampus.selectList04();
			});
		},
		hideInputForm(){
			$('#registerOncampus').find("#scoreForm, #gradeForm, #standardForm, #plusMinusForm")
			.css("visibility", "hidden")
			.find("*")
			.css("visibility", "hidden");
		},
		showInputForm(panjeongMethod){
			// 먼저 모든 폼 숨기기
			registerOncampusFunction.hideInputForm();

			// 선택된 폼만 보이기
			if(panjeongMethod == "01"){
			registerOncampus.candidatorType = 'not rank';
			$('#registerOncampus').find("#scoreForm")
			.css("visibility", "visible")
			.find("*")
			.css("visibility", "visible")
			}else if(panjeongMethod == "02"){
			registerOncampus.candidatorType = 'rank';
			$('#registerOncampus').find("#gradeForm")
			.css("visibility", "visible")
			.find("*")
			.css("visibility", "visible")
			}else if(panjeongMethod == "03"){
			registerOncampus.candidatorType = 'not rank';
			$('#registerOncampus').find("#standardForm")
			.css("visibility", "visible")
			.find("*")
			.css("visibility", "visible")
		}
		}
	}
	//진입점
	$(document).ready(function() {
		registerOncampusFunction.subScribeEvent() // 이벤트 감지 등록
		registerOncampusFunction.setOnchangeListner(registerOncampus,registerOncampusFunction) // 데이터 변화 처리
		registerOncampusFunction.setClickBtnEnent(registerOncampus) // 버튼 클릭 이벤트 등록

		registerOncampusFunction.hideInputForm();

		// // 제출여부 select 설정
		$('#registerOncampus').find("#s_submitYn").empty(); // 기존 옵션 제거
		$('#registerOncampus').find("#s_submitYn").append(new Option("", ""));
		$('#registerOncampus').find("#s_submitYn").append(new Option("제출", "Y"));
		$('#registerOncampus').find("#s_submitYn").append(new Option("미제출", "N"));
	})
</script>