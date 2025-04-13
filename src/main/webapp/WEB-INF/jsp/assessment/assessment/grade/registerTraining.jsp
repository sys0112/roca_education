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

<div class="page-content gap-2" id="assessmentRegisterTraining"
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
		<div class="card-body d-flex flex-row gap-4 w-40" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2" style="width: 40%;">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2">
					<div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<label for="s_year" class="form-label d-flex align-items-center justify-content-center" style="width:250px; margin-bottom:0;">훈련연도</label>
							<input type="number" size="4" maxlength="4"
								value="${SYSDATE.substring(0, 4)}"
								class="form-control form-control-sm text-center" name="s_year"
								id="s_year" title="연도 입력" /> 
							<label for="s_gwajeongGb" class="form-label d-flex align-items-center justify-content-center" style="width:250px; margin-bottom:0;">과정구분</label>
							<select
							class="form-select form-select-sm" name="s_gwajeongGb"
							id="s_gwajeongGb" title="과정구분 선택">
							</select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<label for="s_userId" class="form-label d-flex align-items-center justify-content-center" style="width:70px; margin-bottom:0;">사용자</label>
							<input type="text" class="form-control form-control-sm"
								name="s_userId" id="s_userId" placeholder="사용자 아이디" style="width:200px;"
								title="사용자 아이디">
							<button type="button" class="btn btn-sm btn-outline-primary"
								id="btnSelect01">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm"
								name="s_userNm" id="s_userNm" placeholder="사용자 이름" style="width:200px;"
								title="사용자 이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div class="d-flex flex-column gap-2">
					<div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<label for="s_hunryeonChasu" class="form-label d-flex align-items-center justify-content-center" style="width:70px; margin-bottom:0;">훈련명</label>
							<select class="form-select form-select-sm" name="s_hunryeonChasu"
								id="s_hunryeonChasu" title="훈련명 선택">
							</select>
						</div>
						<div class="d-flex flex-row col-4 flex-fill gap-2">
							<label for="s_gwamokCd" class="form-label d-flex align-items-center justify-content-center" style="width:70px; margin-bottom:0;">과목코드</label>
							<input type="text" class="form-control form-control-sm" style="width:200px;"
								name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드">
							<button type="button" class="btn btn-sm btn-outline-primary"
								id="btnSelect02">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" style="width:200px;"
								name="s_gwamokNm" id="s_gwamokNm" placeholder="과목 이름"
								title="과목 이름" readonly disabled tabindex="-1">
						</div>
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
	<div class="card mb-1" style="height: 300px;">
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
					<div class="col-sm text-end w-10" id="rowCnt01">총 0 건</div>
				</div>
				<div class="row align-items-center">
					<div class="col-sm-12"
						id="assessmentRegisterTraining-myContainer01">
						<div id="assessmentRegisterTraining-myGrid01"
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
					<div class="col-sm-12"
						id="assessmentRegisterTraining-myContainer02">
						<div id="assessmentRegisterTraining-myGrid02"
							class="slick-container alpine-theme"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- 평가상세 -->
	<div class="card mb-1 w-100" style="height: 120px;">
		<div
			class="card-body d-flex align-items-center justify-content-center"
			style="padding: 0;">
			<div class="row g-0 w-100 h-100">
				<!-- 왼쪽 열 -->
				<div class="col-4 pe-2 d-flex flex-column gap-1">
					<!-- 평가세부 라벨 -->
					<div class="row g-0 h-100">
						<div
							class="col-4 fw-bold d-flex align-items-center justify-content-center"
							style="background-color: #cfe2ff;">평가내용</div>
						<div class="col-8 d-flex align-items-start ps-2 py-1"
							style="height: 100px;">
							<div id="pyeonggaNaeyong" class="w-100 h-100"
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
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">L&T</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">행동화</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">토의</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">과제물</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">요약</label>
										</div>
										<div class="form-check">
											<input type="checkbox" class="form-check-input"
												style="box-sizing: border-box;"> <label
												class="form-check-label ms-2">후행평가</label>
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
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="baejeom" class="ms-2"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가방법</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="panjeongMethod"
										style="border: none; box-sizing: border-box;"> </span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100 gap-2"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">가감점사용</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1 gap-2">
									<input type="checkbox" class="form-check-input" id="gamjeomUse"
										style="box-sizing: border-box;"> <span
										id="gamjeomUseNm" style="box-sizing: border-box;"></span>
								</div>
							</div>
						</div>

						<!-- 평가구분 / 입력방법 / 가감점 기준-->
						<div class="row g-0 flex-grow-1" style="height: calc(100%/ 3);">
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">평가구분</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="pyeonggaGb"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">입력방법</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
									<span id="inputMethodNm"></span>
								</div>
							</div>
							<div class="col-4 d-flex align-items-center h-100 flex-nowrap">
								<label
									class="fw-bold d-flex align-items-center justify-content-center h-100"
									style="background-color: #cfe2ff; width: 115px; box-sizing: border-box;">가감점기준</label>
								<div
									class="d-flex align-items-center justify-content-center flex-grow-1">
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
		class="card card-body d-flex flex-row align-items-center justify-content-center gap-4 mb-2 w-100"
		style="overflow: visible !important; position: relative !important; z-index: 10;">
		<div class="col-md-1 d-flex align-items-center gap-2">
			<label class="form-label text-nowrap" style="margin-bottom: 0;">교육대대</label>
			<select class="form-select form-select-sm w-100" name="s_psDaedae"
				id="s_psDaedae" title="교육대대">
			</select>
		</div>
		<div class="col-md-1 d-flex align-items-center gap-2">
			<label class="form-label text-nowrap" style="margin-bottom: 0;">중대</label>
			<select class="form-select form-select-sm w-100"
				style="max-width: 300px;" name="s_psJungdae" id="s_psJungdae"
				title="중대">
			</select>
		</div>
		<div class="col-md-1 d-flex align-items-center gap-2">
			<label class="form-label text-nowrap" style="margin-bottom: 0;">소대</label>
			<select class="form-select form-select-sm w-100"
				style="max-width: 300px;" name="s_psSodae" id="s_psSodae" title="소대">
			</select>
		</div>
		<div class="col-md-1 d-flex align-items-center gap-2">
			<label class="form-label text-nowrap" style="margin-bottom: 0;">분대</label>
			<select class="form-select form-select-sm w-100"
				style="max-width: 300px;" name="s_psBundae" id="s_psBundae"
				title="분대">
			</select>
		</div>
		<div class="col-md-1 d-flex align-items-center gap-2"
			style="max-width: 200px;">
			<label class="form-label text-nowrap" style="margin-bottom: 0;"">제출여부</label>
			<select class="form-select form-select-sm w-100"
				style="max-width: 300px;" name="s_jechulYn" id="s_jechulYn"
				title="제출여부">
			</select>
		</div>
		<div class="col-md-1 d-flex align-items-center gap-1"
			style="max-width: 200px;">
			<input type="checkbox" class="form-check-input" id="yeoloeYn"
				name="yeoloeYn"> <label class="form-label text-nowrap"
				style="margin-bottom: 0;">열외자만 보기</label>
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
						<div
							class=" col-sm-auto d-flex align-items-center gap-2 font-14 text-primary"
							id="scoreForm">
							<div class="font-14 text-warning">
								<i class="bx bx-radio-circle"></i>
							</div>
							<label class="form-label"
								style="width: 200px; margin-bottom: 0; text-align: center; color: black;">점수입력</label>
							<input type="text" class="form-control form-control-sm"
								placeholder="" name="standartInput" id="standartInput"
								title="점수 입력" />
							<div class="col-sm-auto text-end">
								<button type="button"
									class="font-14 btn btn-sm btn-outline-primary" id="">
									<i class="bx bx-layer-plus"></i>일괄적용
								</button>
							</div>
							<div class="font-14 text-warning">
								<i class="bx bx-radio-circle"></i>
							</div>
							<label class="form-label"
								style="width: 150px; margin-bottom: 0; text-align: center; color: black;">가감점</label>
							<input type="text" class="form-control form-control-sm"
								placeholder="" name="" id="" title="" />
							<div class="col-sm-auto text-end">
								<button type="button"
									class="font-14 btn btn-sm btn-outline-primary" id="">
									<i class="bx bx-layer-plus"></i>일괄적용
								</button>
							</div>
						</div>

						<div
							class=" col-sm-auto d-flex align-items-center gap-2 font-14 text-primary"
							id="gradeForm">
							<div class="font-14 text-warning">
								<i class="bx bx-radio-circle"></i>
							</div>
							<label class="form-label"
								style="width: 200px; margin-bottom: 0; text-align: center; color: black;">등급입력</label>
							<select class="form-select form-select-sm" name="gradeInput"
								id="gradeInput">
							</select>
							<div class="col-sm-auto text-end">
								<button type="button"
									class="font-14 btn btn-sm btn-outline-primary" id="">
									<i class="bx bx-layer-plus"></i>일괄적용
								</button>
							</div>
							<div class="font-14 text-warning">
								<i class="bx bx-radio-circle"></i>
							</div>
							<label class="form-label"
								style="width: 150px; margin-bottom: 0; text-align: center; color: black;">가감점</label>
							<input type="text" class="form-control form-control-sm"
								placeholder="" name="" id="" />
							<div class="col-sm-auto text-end">
								<button type="button"
									class="font-14 btn btn-sm btn-outline-primary" id="">
									<i class="bx bx-layer-plus"></i>일괄적용
								</button>
							</div>
						</div>

						<div
							class=" col-sm-auto d-flex align-items-center gap-2 font-14 text-primary"
							id="standardForm">
							<div class="font-14 text-warning">
								<i class="bx bx-radio-circle"></i>
							</div>
							<label class="form-label"
								style="width: 200px; margin-bottom: 0; text-align: center; color: black;">기준
								입력</label> <input type="text" class="form-control form-control-sm"
								placeholder="" name="standartInput" id="standartInput"
								title="기준 입력" />
							<div class="col-sm-auto text-end">
								<button type="button"
									class="font-14 btn btn-sm btn-outline-primary" id="">
									<i class="bx bx-layer-plus"></i>일괄적용
								</button>
							</div>
							<div class="font-14 text-warning">
								<i class="bx bx-radio-circle"></i>
							</div>
							<label class="form-label"
								style="width: 200px; margin-bottom: 0; text-align: center; color: black;">가감점</label>
							<input type="text" class="form-control form-control-sm"
								placeholder="" name="" id="" />
							<div class="col-sm-auto text-end">
								<button type="button"
									class="font-14 btn btn-sm btn-outline-primary" id="">
									<i class="bx bx-layer-plus"></i>일괄적용
								</button>
							</div>
						</div>
					</div>
				</div>
				<div class="col-sm-5 text-end">
					<button type="button"
						class="font-14 btn btn-sm btn-outline-primary" id="btnSave01">
						<i class="bx bx-save"></i>저장
					</button>
					<button type="button"
						class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01">
						<i class="bx bx-eraser"></i>삭제
					</button>
					<button type="button"
						class="font-14 btn btn-sm btn-outline-primary" id="btnPubilc01">
						<i class="bx bx-book-add"></i>공개
					</button>
					<label class="col-sm text-end" id="rowCnt01"
						style="margin-left: 20px">총 0 건</label>
				</div>
			</div>

			<div class="row align-items-center">
				<div class="col-sm d-flex"
					id="assessmentRegisterTraining-myContainer03">
					<div id="assessmentRegisterTraining-myGrid03"
						class="slick-container alpine-theme"></div>
				</div>
				<div id="assessmentRegisterTraining-pagination01"
					class="tui-pagination"></div>
			</div>
		</div>
	</div>
</div>
<script>	
	var assessmentRegisterTraining = {
		menuInfo : null,
		panjeongMethod : null,
		gwamokCd: null,
		gwajeCd: null,
		sebuGwajeCd: null,
		candidatorType: 'not rank',
		isRank: false,
		inputMethod: null,
		resizer01 : null,
		resizer02 : null,
		resizer03 : null,
		resizer04 : null,
		grid01 : null,
		grid02 : null,
		grid03 : null,
		grid04 : null,
		dataView01 : null,
		dataView02 : null,
		dataView03 : null,
		dataView04 : null,
		data01 : {},
		data02 : {},
		data03 : {},
		data04 : {},
		columns01 : [],
		columns02 : [],
		columns03 : [],	
		columns04 : [],
		columns05 : [],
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

		mergeFormatter : function(row, cell, value, columnDef, dataContext) {
		// 첫 번째 행이 아니고, 이전 행의 gwamokNm과 동일하면 빈 문자열 반환
			if (row > 0) {
				var prevItem = assessmentRegisterTraining.dataView01.getItem(row - 1);
				if (prevItem && prevItem.gwamokNm === value) {
					return "";
				};
			}
			// 첫 번째 행이거나 이전 행과 값이 다르면, 중앙 정렬하여 표시
			return '<div style="text-align:center; vertical-align:middle">' + value + '</div>';
		},
		initGrid01 : function() {
			if (assessmentRegisterTraining.dataView01) assessmentRegisterTraining.dataView01.destroy();
			if (assessmentRegisterTraining.grid01) assessmentRegisterTraining.grid01.destroy();

			assessmentRegisterTraining.columns01 = [
				{id: "no", name: "No.", field: "no", maxWidth: 40, cssClass: "text-center", resizable: false, sortable: false},

				// 과목명 - 그룹핑
				{id: "gwamokNm", name: "과목명", field: "gwamokNm", minWidth: 100, cssClass: "text-center", resizable: true, sortable: false, formatter: assessmentRegisterTraining.mergeFormatter},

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
			assessmentRegisterTraining.dataView01 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid01 = new Slick.Grid(
				"#assessmentRegisterTraining-myGrid01", 
				assessmentRegisterTraining.dataView01, 
				assessmentRegisterTraining.columns01, 
				assessmentRegisterTraining.options01
			);
			assessmentRegisterTraining.grid01.setSelectionModel(new Slick.RowSelectionModel());

			assessmentRegisterTraining.resizer01 = new Slick.Plugins.Resizer({
				container: '#assessmentRegisterTraining-myContainer01',
				rightPadding: 0,
				bottomPadding: 30,
				minHeight: 180,
				minWidth: 300
			});
			assessmentRegisterTraining.grid01.registerPlugin(assessmentRegisterTraining.resizer01);

			// 총 건수 초기화
			$('#assessmentRegisterTraining').find('#rowCnt01').text("총 0 건");

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView01.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid01.updateRowCount();
				assessmentRegisterTraining.grid01.render();
				$('#assessmentRegisterTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
			});

			assessmentRegisterTraining.dataView01.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid01.invalidateRows(args.rows);
				assessmentRegisterTraining.grid01.render();
			});

			assessmentRegisterTraining.grid01.onDblClick.subscribe(function (e, args) {
				var item = assessmentRegisterTraining.dataView01.getItem(args.row);
				if (item) {
					assessmentRegisterTraining.gwamokCd = item.gwamokCd;
					assessmentRegisterTraining.gwajeCd = item.gwajeCd;
					assessmentRegisterTraining.sebuGwajeCd = item.sebuGwajeCd;
					assessmentRegisterTraining.inputMethod = item.inputMethod;
					assessmentRegisterTraining.selectListBiyul02(item,assessmentRegisterTraining);
					assessmentRegisterTraining.selectFormData(assessmentRegisterTraining);
					$('#assessmentRegisterTraining').find("#s_submitYn").prop('selectedIndex', 2);

				}
			});
		},
		initGrid02 : function(resultList) {
			if (assessmentRegisterTraining.dataView02) assessmentRegisterTraining.dataView02.destroy();
			if (assessmentRegisterTraining.grid02) assessmentRegisterTraining.grid02.destroy();
			
			assessmentRegisterTraining.columns02 = [
				{id: "no"			,name: "No."		,field: "no"			,maxWidth:  40	,cssClass: "text-center",resizable: false	,sortable: false},
				{id: "rankCd"		,name: "등급코드"		,field: "rankCd"	 , minWidth:  100, maxWidth: 100	,cssClass: "text-center",resizable: true	,sortable: false},
				{id: "rankNm"		,name: "등급명"		,field: "rankNm"		,	minWidth:  100, maxWidth: 100		,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text,				formatter: function(row, cell, value, columnDef, dataContext) {
					if(value == "01") return "절대평가";
					else if(value == "02") return "상대평가";
					else return value;
				}},
				{id: "rankNaeyong"	,name: "등급별 평가기준"	,field: "rankNaeyong"	,minWidth: 200	,cssClass: ""			,resizable: true	,sortable: false	,editor: Slick.Editors.Text},
				{id: "baejeomBiyul"	,name: "배점비율"		,field: "baejeomBiyul"	,minWidth:  80	,cssClass: "text-center",resizable: false	,sortable: false	,editor: Slick.Editors.Float	,inputFormat: "num-dot"},
			];

			// instantiate SlickGrid and SlickDataView
			assessmentRegisterTraining.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid02 = new Slick.Grid("#assessmentRegisterTraining-myGrid02", assessmentRegisterTraining.dataView02, assessmentRegisterTraining.columns02, assessmentRegisterTraining.options02);
			assessmentRegisterTraining.grid02.setSelectionModel(new Slick.RowSelectionModel());

			var detailAreaHeight = $('#assessmentRegisterTraining').find('#detailArea').height();
			assessmentRegisterTraining.resizer02 = new Slick.Plugins.Resizer({
				container: '#assessmentRegisterTraining-myContainer02', // DOM element selector, can be an ID or a class name
			
				// optionally define some padding and dimensions
				rightPadding: 0,    // defaults to 0
				bottomPadding: 30,  // defaults to 20
				minHeight: 100,     // defaults to 180
				minWidth: 300,      // defaults to 300
			
				// you can also add some max values (none by default)
				maxHeight: 300
			}
			// the 2nd argument is an object and is optional
			// you could pass fixed dimensions, you can pass both height/width or a single dimension (passing both would obviously disable the auto-resize completely)
			// for example if we pass only the height (as shown below), it will use a fixed height but will auto-resize only the width
			// { height: 300 }
			);
			assessmentRegisterTraining.grid02.registerPlugin(assessmentRegisterTraining.resizer02);
			
			// 총 건수 초기화
			$('#assessmentRegisterTraining').find('#rowCnt02').text("총 0 건");
			
			// 헤더 grouping 함수 있는 경우 실행
			if (assessmentRegisterTraining.createHeaderRow03) assessmentRegisterTraining.createHeaderRow03();	    

			//---------------------------------------------------
			// 그리드 이벤트 처리
			//---------------------------------------------------
			assessmentRegisterTraining.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid02.updateRowCount();
				assessmentRegisterTraining.grid02.render();
				
				// 총 건수 표시
				$('#assessmentRegisterTraining').find('#rowCnt02').text("총 " + args.itemCount + " 건");
			});
			
			assessmentRegisterTraining.dataView02.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid02.invalidateRows(args.rows);
				assessmentRegisterTraining.grid02.render();
			});
			
			assessmentRegisterTraining.grid02.onSort.subscribe(function (e, args) {
				sortCol = args.sortCol.field;
				
				// using native sort with comparer
				assessmentRegisterTraining.dataView02.sort(comparer, args.sortAsc);
			});

			assessmentRegisterTraining.grid02.onCellChange.subscribe(function (e, args) {
				// 해당 Row의 stat="R" 이면 "U"로 변경
				if (args.item.stat == "R") assessmentRegisterTraining.dataView02.items[args.row].stat = "U";
			});
			
			assessmentRegisterTraining.grid02.onSelectedRowsChanged.subscribe(function (e, args) {
				var item = assessmentRegisterTraining.dataView02.getItem(args.rows[0]);
			});

		},
		initGrid03 : function(responseData) {
			if (assessmentRegisterTraining.dataView03) assessmentRegisterTraining.dataView03.destroy();
			if (assessmentRegisterTraining.grid03) assessmentRegisterTraining.grid03.destroy();

			// 체크박스 선택기 formatter 정의
			function CheckboxFormatter(row, cell, value, columnDef, dataContext) {
				return '<input type="checkbox" class="slick-cell-checkbox" ' + (value ? 'checked="checked"' : '') + '/>';
			}

			let columns = [
					{ id: "selector", name: "", field: "selected", width: 30, minWidth: 30, maxWidth: 30, cssClass: "text-center", resizable: false, formatter: CheckboxFormatter, editor: Slick.Editors.Checkbox },
					{ id: "no", name: "No", field: "no", minWidth: 40, cssClass: "text-center" },
					{ id: "joGb", name: "조구분", field: "joGb", minWidth: 60, cssClass: "text-center" },
					{ id: "daedae_cd", name: "소속", field: "daedae_cd", minWidth: 60, cssClass: "text-center" },
					{ id: "gyobeon", name: "교번", field: "gyobeon", minWidth: 60, cssClass: "text-center" },
					{ id: "sagwanNo", name: "후보생번호", field: "sagwanNo", minWidth: 100, cssClass: "text-center" },
					{ id: "kname", name: "성명", field: "kname", minWidth: 80, cssClass: "text-center" },
					{
						id: "orgYeoloeYn", name: "대상제외", field: "orgYeoloeYn", minWidth: 150, cssClass: "text-center",
						formatter: function(row, cell, value) {
						return '<input type="checkbox" ' + (value === 'Y' ? 'checked' : '') + ' />';
						}
					},
					{
						id: "yeoloeYn", name: "열외여부", field: "yeoloeYn", minWidth: 150, cssClass: "text-center",
						formatter: function(row, cell, value) {
						return '<input type="checkbox" ' + (value === 'Y' ? 'checked' : '') + ' />';
						}
					}
				];
			// ✅ inputMethod에 따라 다른 컬럼 추가
			switch (assessmentRegisterTraining.inputMethod) {
				case "01": // 점수
					columns.push({
						id: "jeomsu",
						name: "점수",
						field: "jeomsu",
						minWidth: 60,
						cssClass: "text-center"
					});
					break;

				case "02": // 등급
					columns.push({
						id: "rankCd",
						name: "등급",
						field: "rankCd",
						minWidth: 60,
						cssClass: "text-center",
						formatter: function(row, cell, value) {
							switch (value) {
							case "01": return "합격";
							case "02": return "불합격";
							case "03": return "재평가합격/참관";
							default: return value || "";
							}
						}
					});
					break;

				case "03": // 기준값
					columns.push({
						id: "standard",
						name: "기준값",
						field: "standard",
						minWidth: 60,
						cssClass: "text-center"
					});
					break;
			}

			// ✅ 공통 컬럼 추가
			columns = columns.concat([
				{ id: "rankJeomsu", name: "환산점수", field: "rankJeomsu", width: 80, cssClass: "text-right" },
				{
					id: "rankHwansan", name: "환산등급", field: "rankHwansan", width: 80, cssClass: "text-center",
					formatter: function(row, cell, value) {
					switch (value) {
						case "01": return "합격";
						case "02": return "불합격";
						case "03": return "재평가합격/참관";
						default: return value || "";
					}
					}
				},
				{
					id: "gajeomCd", name: "구분", field: "gajeomCd", width: 60, cssClass: "text-center",
					formatter: function(row, cell, value) {
					switch (value) {
						case "x": return "";
						case "01": return "가감점";
						case "02": return "환산점수";
						default: return value || "";
					}
					}
				},
				{ id: "gajeomJeomsu", name: "가감점", field: "gajeomJeomsu", width: 80, cssClass: "text-right" },
				{ id: "hwansanJeomsu", name: "최종점수", field: "hwansanJeomsu", width: 80, cssClass: "text-right" },
				{ id: "bigo", name: "비고", field: "bigo", width: 150, cssClass: "text-left" },
				{
					id: "jechulYn", name: "제출여부", field: "jechulYn", width: 80, cssClass: "text-center",
					formatter: function(row, cell, value) {
					return '<input type="checkbox" ' + (value === 'Y' ? 'checked' : '') + ' />';
					}
				}
			]);

				// 최종 컬럼 세팅
			assessmentRegisterTraining.columns03 = columns;

			// Grid 옵션 설정
			assessmentRegisterTraining.options03 = {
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
			assessmentRegisterTraining.dataView03 = new Slick.Data.DataView({ inlineFilters: true });
			assessmentRegisterTraining.grid03 = new Slick.Grid(
				"#assessmentRegisterTraining-myGrid03", 
				assessmentRegisterTraining.dataView03, 
				assessmentRegisterTraining.columns03, 
				assessmentRegisterTraining.options03
			);

			// 체크박스 클릭 이벤트 처리
			assessmentRegisterTraining.grid03.onClick.subscribe(function(e, args) {
				if ($(e.target).hasClass("slick-cell-checkbox")) {
					var item = assessmentRegisterTraining.dataView03.getItem(args.row);
					item.selected = !item.selected;
					assessmentRegisterTraining.dataView03.updateItem(item.id, item);
					e.stopPropagation();
				}
			});

			// Resizer 설정
			assessmentRegisterTraining.resizer03 = new Slick.Plugins.Resizer({
				container: '#assessmentRegisterTraining-myContainer03',
				rightPadding: 0,
				bottomPadding: 30,
				minHeight: 180,
				minWidth: 300
			});
			assessmentRegisterTraining.grid03.registerPlugin(assessmentRegisterTraining.resizer03);

			// 이벤트 핸들러
			assessmentRegisterTraining.dataView03.onRowsChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid03.invalidateRows(args.rows);
				assessmentRegisterTraining.grid03.render();
			});

			assessmentRegisterTraining.dataView03.onRowCountChanged.subscribe(function (e, args) {
				assessmentRegisterTraining.grid03.updateRowCount();
				assessmentRegisterTraining.grid03.render();
				$('#assessmentRegisterTraining').find('#rowCnt03').text("총 " + args.current + " 건");
			});

			// Grid 초기화 완료
			assessmentRegisterTraining.grid03.init();
		},
		initGridAll : function() {
			this.initGrid01();
			this.initGrid02();
			this.initGrid03();
		},
		selectList02 : function() {
			var hunryeonChasu = $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val();

			if (!hunryeonChasu) {
				alert("훈련명을 선택하세요.");
				$('#assessmentRegisterTraining').find("#s_hunryeonChasu").focus();
				return;
			}
			
			const param = {
				sYear   : $('#assessmentRegisterTraining').find("#s_year").val(),
				sGwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
				sHunryeonChasu     : $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
				sGwamokCd  : $('#assessmentRegisterTraining').find("#s_gwamokCd").val(),
				sUserId  : $('#assessmentRegisterTraining').find("#s_userId").val(),
				vAdminYn  : "${LoginUserVO.assessmentAdminYn}"
			}
			// 조회 실행
			var ajaxOption = {
				url : contextRoot +"/assessment/assessment/grade/registerOncampus/selectSubjectList.do",
				data : param,
				success : function(responseData) {
					if (responseData && responseData.resultList) {
						var resultList = responseData.resultList;
						assessmentRegisterTraining.selectList02Callback(responseData, resultList);
					}
				}
			};
			ajaxRequest(ajaxOption);
		},
		//resultList 데이터에 맞춰 그리드 행을 추가하는 콜백 함수
		selectList02Callback : function(responseData, resultList) {
			assessmentRegisterTraining.initGrid01();
			var count = 0;

			for (var j = 0; j < resultList.length; j++){
				resultList[j].stat = "R";	
				resultList[j].id = "id_" + j;
				resultList[j].no = j + 1;
				resultList[j].sort = resultList[j].sort ? resultList[j].sort + "" : "";
			}

			assessmentRegisterTraining.dataView01.beginUpdate();
			assessmentRegisterTraining.dataView01.setItems(resultList);
			assessmentRegisterTraining.dataView01.endUpdate();
			assessmentRegisterTraining.grid01.setFocus();
			assessmentRegisterTraining.grid01.invalidate();
			assessmentRegisterTraining.grid01.setActiveCell(0, 0);
		},
		selectListBiyul02 : function(item, assessmentRegisterTraining) {
			
			assessmentRegisterTraining.gwamokCd = item.gwamokCd;
			assessmentRegisterTraining.gwajeCd = item.gwajeCd;
			assessmentRegisterTraining.sebuGwajeCd = item.sebuGwajeCd;

			const param = {
				nyeondo   : $('#assessmentRegisterTraining').find("#s_year").val(),
				gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
				chasu     : $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
				gwamokCd  : assessmentRegisterTraining.gwamokCd,
				gwajeCd   : assessmentRegisterTraining.gwajeCd,
				sebuGwajeCd : assessmentRegisterTraining.sebuGwajeCd
			}

			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/grade/registerOncampus/selectRankList.do",
				data : {
					nyeondo   : $('#assessmentRegisterTraining').find("#s_year").val(),
					gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
					chasu     : $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
					gwamokCd  : assessmentRegisterTraining.gwamokCd,
					gwajeCd   : assessmentRegisterTraining.gwajeCd,
					sebuGwajeCd : assessmentRegisterTraining.sebuGwajeCd
				},
				success : function(responseData) {
					assessmentRegisterTraining.selectListBiyul02Callback(responseData, responseData.resultList || []);
				},
				error : function(error) {
				}
			};
			ajaxRequest(ajaxOption);
		},
		selectListBiyul02Callback : function(responseData, resultList) {
			assessmentRegisterTraining.initGrid02(resultList);   // resultList를 넘겨야 함
			for (var j = 0; j < resultList.length; j++){
				resultList[j].stat = "R";	
				resultList[j].id = "id_" + j;
				resultList[j].no = j + 1;
			}

			assessmentRegisterTraining.dataView02.beginUpdate();
			assessmentRegisterTraining.dataView02.setItems(resultList);
			assessmentRegisterTraining.dataView02.endUpdate();
			assessmentRegisterTraining.grid02.setFocus();
			assessmentRegisterTraining.grid02.invalidate();
			assessmentRegisterTraining.grid02.setActiveCell(0, 0);
		},
		initGridAll : function() {
			this.initGrid01();
			this.initGrid02();
		},
		
		selectList02 : function() {
			var hunryeonChasu = $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val();

			if (!hunryeonChasu) {
				alert("훈련명을 선택하세요.");
				$('#assessmentRegisterTraining').find("#s_hunryeonChasu").focus();
				return;
			}
			
			const param = {
				sYear   : $('#assessmentRegisterTraining').find("#s_year").val(),
				sGwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
				sHunryeonChasu     : $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
				sGwamokCd  : $('#assessmentRegisterTraining').find("#s_gwamokCd").val(),
				sUserId  : $('#assessmentRegisterTraining').find("#s_userId").val(),
				vAdminYn  : "${LoginUserVO.assessmentAdminYn}"
			}
			// 조회 실행
			var ajaxOption = {
				url : contextRoot +"/assessment/assessment/grade/registerTraining/selectSubjectList.do",
				data : param,
				success : function(responseData) {
					if (responseData && responseData.resultList) {
						var resultList = responseData.resultList;
						assessmentRegisterTraining.selectList02Callback(responseData, resultList);
					}
				}
			};
			ajaxRequest(ajaxOption);
		},
		//resultList 데이터에 맞춰 그리드 행을 추가하는 콜백 함수
		selectList02Callback : function(responseData, resultList) {
			assessmentRegisterTraining.initGrid01();
			var count = 0;

			for (var j = 0; j < resultList.length; j++){
				resultList[j].stat = "R";	
				resultList[j].id = "id_" + j;
				resultList[j].no = j + 1;
				resultList[j].sort = resultList[j].sort ? resultList[j].sort + "" : "";
			}

			assessmentRegisterTraining.dataView01.beginUpdate();
			assessmentRegisterTraining.dataView01.setItems(resultList);
			assessmentRegisterTraining.dataView01.endUpdate();
			assessmentRegisterTraining.grid01.setFocus();
			assessmentRegisterTraining.grid01.invalidate();
			assessmentRegisterTraining.grid01.setActiveCell(0, 0);
		},
		selectListBiyul02 : function(item, assessmentRegisterTraining) {
			
			assessmentRegisterTraining.gwamokCd = item.gwamokCd;
			assessmentRegisterTraining.gwajeCd = item.gwajeCd;
			assessmentRegisterTraining.sebuGwajeCd = item.sebuGwajeCd;

			const param = {
				nyeondo   : $('#assessmentRegisterTraining').find("#s_year").val(),
				gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
				chasu     : $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
				gwamokCd  : assessmentRegisterTraining.gwamokCd,
				gwajeCd   : assessmentRegisterTraining.gwajeCd,
				sebuGwajeCd : assessmentRegisterTraining.sebuGwajeCd
			}

			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/grade/registerTraining/selectRankList.do",
				data : {
					nyeondo   : $('#assessmentRegisterTraining').find("#s_year").val(),
					gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
					chasu     : $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
					gwamokCd  : assessmentRegisterTraining.gwamokCd,
					gwajeCd   : assessmentRegisterTraining.gwajeCd,
					sebuGwajeCd : assessmentRegisterTraining.sebuGwajeCd
				},
				success : function(responseData) {
					assessmentRegisterTraining.selectListBiyul02Callback(responseData, responseData.resultList || []);
				},
				error : function(error) {
				}
			};
			ajaxRequest(ajaxOption);
		},
		selectListBiyul02Callback : function(responseData, resultList) {
			assessmentRegisterTraining.initGrid02(resultList);   // resultList를 넘겨야 함
			for (var j = 0; j < resultList.length; j++){
				resultList[j].stat = "R";	
				resultList[j].id = "id_" + j;
				resultList[j].no = j + 1;
			}

			assessmentRegisterTraining.dataView02.beginUpdate();
			assessmentRegisterTraining.dataView02.setItems(resultList);
			assessmentRegisterTraining.dataView02.endUpdate();
			assessmentRegisterTraining.grid02.setFocus();
			assessmentRegisterTraining.grid02.invalidate();
			assessmentRegisterTraining.grid02.setActiveCell(0, 0);
		},
		selectFormData : function(assessmentRegisterTraining) {
			const param = {
				nyeondo   : $('#assessmentRegisterTraining').find("#s_year").val(),
				gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
				chasu     : $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
				gwamokCd  : assessmentRegisterTraining.gwamokCd,
				gwajeCd   : assessmentRegisterTraining.gwajeCd,
				sebuGwajeCd : assessmentRegisterTraining.sebuGwajeCd,
				sUserId : $('#assessmentRegisterTraining').find("#s_userId").val()
			}
			var ajaxOption = {
				url : contextRoot + "/assessment/assessment/grade/registerTraining/selectFormData.do",
				data : param,
				success : function(responseData,resultList) {
					selectFormDataCallback('#assessmentRegisterTraining',resultList[0]);
				},
				error : function(error) {
					console.log("error:",error);
				}
			};
			ajaxRequest(ajaxOption);
		},
		//점수입력
		selectList04 : function(assessmentRegisterTraining) {
			const param = {
				nyeondo   : $('#assessmentRegisterTraining').find("#s_year").val(),
				gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val(),
				chasu     : $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val(),
				gwamokCd  : assessmentRegisterTraining.gwamokCd,
				gwajeCd   : assessmentRegisterTraining.gwajeCd,
				sebuGwajeCd : assessmentRegisterTraining.sebuGwajeCd,
				daedaeCd : $('#assessmentRegisterTraining').find("#s_psDaedae").val(),
				jungdaeCd : $('#assessmentRegisterTraining').find("#s_psJungdae").val(),
				sodaeCd : $('#assessmentRegisterTraining').find("#s_psSodae").val(),
				bundaeCd : $('#assessmentRegisterTraining').find("#s_psBundae").val(),
				jechulYn : $('#assessmentRegisterTraining').find("#s_jechulYn").val(),
				sUserId : $('#assessmentRegisterTraining').find("#s_userId").val()
			}
			console.log("bajeom param:",param)

			var url = "";
			switch(assessmentRegisterTraining.inputMethod){
				case "01":
					url = contextRoot + "/assessment/assessment/grade/registerTraining/selectBajeomList.do";
					break;
				case "02":
					url = contextRoot + "/assessment/assessment/grade/registerTraining/selectGradeList.do";
					break;
				case "03":
					url = contextRoot + "/assessment/assessment/grade/registerTraining/selectStandardList.do";
					break;
			}
			if(assessmentRegisterTraining.inputMethod == "01"){
				param.inputMethod = "01";
			}

			var ajaxOption = {
				url : url,
				data : param,
				success : function(responseData) {
					assessmentRegisterTraining.selectList04Callback(responseData);
				},
				error : function(error) {
					console.log("error:",error);
				}
			};
			ajaxRequest(ajaxOption);
		},
		selectList04Callback : function(responseData) {
			assessmentRegisterTraining.initGrid03(responseData);
		},
	}

	var assessmentRegisterTrainingFunction = {
		setClickBtnEnent(assessmentRegisterTraining){
			$('#assessmentRegisterTraining').find("#btnSelect01").on("click", function() {
				userSelectClickEvent('#assessmentRegisterTraining');
			});
			$('#assessmentRegisterTraining').find("#btnSelect02").on("click", function() {
				subjectSelectClickEvent('#assessmentRegisterTraining');
			});
			$('#assessmentRegisterTraining').find("#btnSelect03").on("click", function() {
				assessmentRegisterTraining.selectList02();
			});
			$('#assessmentRegisterTraining').find("#btnCandidator").on("click", function() {
				console.log("assessmentRegisterTraining.inputMethod:",assessmentRegisterTraining.inputMethod);
				assessmentRegisterTraining.selectList04(assessmentRegisterTraining);
			});
		},
	}

	//진입점
	$(document).ready(function() {
		subScribeEvent('#assessmentRegisterTraining','110') // 이벤트 감지 등록
		setOnchangeListner('#assessmentRegisterTraining','110')
		
		assessmentRegisterTrainingFunction.setClickBtnEnent(assessmentRegisterTraining) // 버튼 클릭 이벤트 등록
		hideInputForm('#assessmentRegisterTraining')

		$('#assessmentRegisterTraining').find("#s_jechulYn").empty(); // 기존 옵션 제거
		$('#assessmentRegisterTraining').find("#s_jechulYn").append(new Option("제출", "Y"));
		$('#assessmentRegisterTraining').find("#s_jechulYn").append(new Option("미제출", "N"));
	})
</script>
