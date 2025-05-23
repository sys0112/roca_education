<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 
<!-- 과목검색 모달 (gwamok_p) -->
<div class="modal fade" id="objectionTaskManageModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">이의제기</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- 검색 영역 -->
				<div class="card mb-1">
					<div class="card-body" style="padding: 8px;">
						<div class="row align-items-center">
							<div class="col-sm-2 text-end" style="padding-right: 0px;">학생 이름</div>
							<div class="col-sm-auto">
								<input type="text" class="form-control form-control-sm" placeholder="학생명 입력..." name="s_name" id="s_name" />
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
						  <div class="col text-end d-flex justify-content-end align-items-center" id="rowCnt">
						    <span class="me-2">총 0 건</span>
						    <button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSubmit" id="btnSubmit">추가</button>
						  </div>
						</div>
						<div class="row align-items-center">
							<div class="col-12 d-flex" id="objectionTaskManageModal-myContainer">
								<div id="objectionTaskManageModal-myGrid" class="slick-container alpine-theme w-100"></div>
							</div>
							<div id="objectionTaskManageModal-pagination" class="tui-pagination"></div>
						</div>
					</div>
				</div>	
				
				<!-- 이의제기 신청 영역 
				<div class="card mb-1" id="objectionFormSection" style="display: none;">
					<div class="card-body" style="padding: 8px;">
						<form class="form-valid" name="objectionTaskManageModalForm" id="objectionTaskManageModalForm">
						  <div class="mb-3">
						    <label for="studentName" class="form-label">학생명</label>
						    <input type="text" class="form-control form-control-sm" id="studentName1" name="studentName1" readonly />
						  </div>
						
						  <div class="mb-3">
							<label for="s_gwajeongGb" class="form-label">학생 아이디</label>
							<input type="text" class="form-control form-control-sm" name="s_userId" id="s_userId" title="유저 아이디 선택" readonly />
						  </div>
						
						  <div class="mb-3">
						    <label for="objectionReason" class="form-label">이의제기 사유 <span class="text-danger">*</span></label>
						    <textarea class="form-control form-control-sm" id="objectionReason1" name="objectionReason1" rows="4"
						      placeholder="이의제기 내용을 입력하세요" required></textarea>
						  </div>

						  
						  <div class="text-center">
						    <button type="button" class="btn btn-dark btn-sm" id="btnSubmitObjection">이의제기 제출</button>
						    <button type="button" class="btn btn-dark  btn-sm" id="btnCancleObjection">이의제기 취소</button>
						  </div>
						</form>
					</div>
				</div> -->	
				
				<div class="card mb-1" id="objectionFormSection" style="display: none;">
				  <div class="card-body" style="padding: 8px;">
				    <form class="form-valid" name="objectionTaskManageModalForm" id="objectionTaskManageModalForm">
				      <table class="table table-bordered table-sm mb-3">
				        <tbody>
				          <tr>
				            <th style="width: 100px;">학생명</th>
				            <td><input type="text" class="form-control form-control-sm" id="studentName1" name="studentName1" readonly /></td>
				            <th style="width: 100px;">학생 아이디</th>
				            <td><input type="text" class="form-control form-control-sm" id="s_userId" name="s_userId" readonly /></td>
				          </tr>
				          <tr>
				            <th style="width: 100px;">학번</th>
				            <td><input type="text" class="form-control form-control-sm" id="s_hakbeon" name="s_hakbeon" readonly /></td>
				            <th style="width: 100px;">성별</th>
				            <td><input type="text" class="form-control form-control-sm" id="s_sexCdNm" name="s_sexCdNm" readonly /></td>
				          </tr>
				          <tr>
				            <th>이의제기 사유</th>
				            <td colspan="3">
				              <textarea class="form-control form-control-sm" id="objectionReason1" name="objectionReason1" rows="4"
				                placeholder="이의제기 내용을 입력하세요" required></textarea>
				            </td>
				          </tr>
				        </tbody>
				      </table>
				
				      <div class="text-center">
				        <button type="button" class="btn btn-dark btn-sm" id="btnSubmitObjection">이의제기 제출</button>
				        <button type="button" class="btn btn-dark btn-sm" id="btnCancleObjection">이의제기 취소</button>
				      </div>
				    </form>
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
	$("#objectionTaskManageModal").on('shown.bs.modal', function() {
		// 그리드 초기화
		objectionTaskManageModal.initGrid();

		// 조회
		objectionTaskManageModal.selectList();
		$("#objectionTaskManageModal").find("input[name=s_gwamokNm]").focus();
	});	
	
	// 모달 닫힘 이벤트 (modal('hide') 발생시 즉시 실행)
	$("#objectionTaskManageModal").on('hide.bs.modal', function() {
	});

    // 모달 팝업 닫힌 이후 이벤트
    $('#objectionTaskManageModal').on('hidden.bs.modal', function() {
    	objectionTaskManageModal.reset();
    });
	
	//$("#objectionTaskManageModal").find("#btnSubmit").on("click", function() {
	//	objectionTaskManageModal.submitList();
	//});
	
	$(document).on("click", "#btnSubmit", function () {
	    objectionTaskManageModal.submitList();
	});
	
	$("#objectionTaskManageModal").find("#btnSubmitObjection").on("click", function() {
		objectionTaskManageModal.submitObjection();
	});
	
	$("#objectionTaskManageModal").find("#btnCancleObjection").on("click", function() {
		objectionTaskManageModal.submitObjection(true); // '취소' 동작임을 알려주는 플래그 전달
	});
	//---------------------------------------------------
	// 이벤트 핸들러
	//---------------------------------------------------
	// 조회
	$("#objectionTaskManageModal").find("#btnSearch").on("click", function() {
		objectionTaskManageModal.selectList();
	});
});



//==================================================
// 과목검색 모달 인스턴스 변수
//==================================================
var objectionTaskManageModal = {
	//---------------------------------------------------
	// 리턴값 저장 변수
	//---------------------------------------------------
	returnItem : null,
		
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
		  	{id: "no"			,name: "No."	,field: "no"			,maxWidth:  40	,resizable: false	,sortable: false	,cssClass: 'text-center'},
		  	{id: "kname"	    ,name: "과목구분"	,field: "kname"     	,minWidth: 130	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "gunbeon"		,name: "군번"	,    field: "gunbeon"	    ,minWidth:  60	,resizable: true	,sortable: false	,cssClass: 'text-center'},
		  	{id: "sosokBudaeNm" ,name: "소속"	,    field: "sosokBudaeNm"	,minWidth: 130	,resizable: true	,sortable: false},
		];

		// instantiate SlickGrid and SlickDataView
		dataViewCommon = new Slick.Data.DataView({ inlineFilters: true });
		gridCommon = new Slick.Grid("#objectionTaskManageModal-myGrid", dataViewCommon, columnsCommon, optionsCommon);
		gridCommon.setSelectionModel(new Slick.RowSelectionModel());
	  	
	  	// 페이징 처리
	    paginationCommon = new tui.Pagination('#objectionTaskManageModal-pagination', {
	        totalItems: 0,
	        itemsPerPage: 10,
	        visiblePages: 5
	    });
	    dataViewCommon.setPagingOptions({ pageSize: 10 });
	    paginationCommon.on('beforeMove', function(eventData) {
	    	dataViewCommon.setPagingOptions({ pageNum: eventData.page - 1 });
	    });
	    
		//---------------------------------------------------
		// wire up model events to drive the grid
		//---------------------------------------------------
		dataViewCommon.onRowsOrCountChanged.subscribe(function (e, args) {
			gridCommon.updateRowCount();
			gridCommon.render();
			
			// 총 건수 표시
			$('#objectionTaskManageModal').find('#rowCnt').text("총 " + args.itemCount + " 건");
			paginationCommon.reset(args.itemCount);
		});
		
		dataViewCommon.onRowsChanged.subscribe(function (e, args) {
			gridCommon.invalidateRows(args.rows);
			gridCommon.render();
		});
		
		gridCommon.onClick.subscribe(function(e, args) {
			
			console.log("ssll");
		    // 해당 행 정보
		    var item = dataViewCommon.getItem(args.row);
		    
		    console.log(item, "sssll");
		    console.log(item.kname, "ssss1");
		    console.log(item.bigo, "ssss2");
		    
		    
		 // 값 세팅
		    $("#studentName1").val(item.kname || "");
		    $("#objectionReason1").val(item.bigo || "");
		    $("#s_userId").val("${LoginUserVO.userId}" || "");
		    $("#s_hakbeon").val(item.hakbeon || "");
		    $("#s_sexCdNm").val(item.sexCdNm || "");
		    
		 // 숨겨둔 정보 다시 보이기
		    $("#studentName1").closest("tr").show();
		    $("#s_userId").closest("tr").show();
		    $("#s_hakbeon").closest("td").closest("tr").show();
		    
		 // 버튼 제어: 행 클릭 시에는 둘 다 보여줌
		    $("#btnSubmitObjection").show();
		    $("#btnCancleObjection").show();
		    
		    if (item.bigo && item.bigo.trim() !== "") {
		        // 이미 이의제기된 항목이면 '수정' 텍스트
		        $("#btnSubmitObjection").text("이의제기 수정").show();
		    } else {
		        // 새 항목은 '제출'
		        $("#btnSubmitObjection").text("이의제기 제출").show();
		    }
		    
		    // 이의제기 신청 영역 노출
		    $("#objectionFormSection").show();

		});
		
		gridCommon.onDblClick.subscribe(function (e, args) {
			// 확인 이벤트 실행
			$("#objectionTaskManageModal").find(".confirm").trigger("click");
		});
	},
	
	//---------------------------------------------------
	// 조회
	//---------------------------------------------------
	selectList : function() {
		console.log("ppp");
		var ajaxOption = {
				url : contextRoot + "/assessment/trainee/grade/selectGradeInquiryList.do",
				data : {
					s_name: $("#objectionTaskManageModal").find("#s_name").val(),
				},
				success : objectionTaskManageModal.selectListCallback
			};
			ajaxRequest(ajaxOption);
	},
	selectListCallback : function(responseData, resultList) {
		console.log("pppp");

		// 그리드 초기화
		objectionTaskManageModal.initGrid();

		// bigo 값이 null 또는 공백이 아닌 항목만 필터링
		var filteredData = resultList.filter(function(item) {
			return item.bigo && item.bigo.trim() !== "";
		});

		// stat, id, No. 설정
		for (var i = 0; i < filteredData.length; i++) {
			filteredData[i].stat = "R";
			filteredData[i].id = "id_" + i;
			filteredData[i].no = i + 1;
			filteredData[i].sort = filteredData[i].sort || ""; // 숫자형 컬럼값 문자형으로 변환
		}

		dataViewCommon.beginUpdate();
		dataViewCommon.setItems(filteredData);
		dataViewCommon.endUpdate();

		gridCommon.setFocus();
		gridCommon.invalidate();
		
	},
	
	//---------------------------------------------------
	// 이의제기 신청
	//---------------------------------------------------
	submitList: function () {

		
		var user2 = "${LoginUserVO.userNm}";
		var user3 = "${LoginUserVO.userId}";
		var user1 = "표혜연";
		console.log(user3, "user")
		
		// 값 세팅
		$("#studentName1").val(user1 || "");
		$("#s_userId").val(user3 || "");
		
		// 버튼 제어: 제출만 보여주고 취소는 숨기기
	    $("#btnSubmitObjection").text("이의제기 제출").show();
	    $("#btnCancleObjection").hide();
	    
	    $("#objectionReason1").val("");
	    
	    // 기본 정보 row 숨기기
	    $("#studentName1").closest("tr").hide();
	    $("#s_userId").closest("tr").hide();
	    $("#s_hakbeon").closest("td").closest("tr").hide(); 
	    
		// 이의제기 신청 영역 노출
	    $("#objectionFormSection").show();
	},
	

	
	//---------------------------------------------------
	// 이의제기 제출, 취소
	//---------------------------------------------------
	submitObjection: function (isCancel = false) {
	    const title = isCancel ? "이의제기 취소" : "이의제기 제출";
	    const message = isCancel ? "이의제기를 취소하시겠습니까?" : "이의제기를 제출하시겠습니까?";
	    const reasonValue = isCancel ? null : $('#objectionTaskManageModal').find("#objectionReason1").val();
	    
	 // ✅ 입력값이 없을 경우 경고 모달 띄우기
	    if (!isCancel && (!reasonValue || reasonValue.trim() === "")) {
	        showConfirmAsync("입력 확인", "이의제기 사유를 작성해주세요.", true);
	        return;
	    }
	 

	    showConfirmAsync(title, message)
	        .then(() => {
	            var ajaxOption = {
	                url: contextRoot + "/assessment/cadet/standard/updateSubmitObjection.do",
	                data: {
	                    studentName: $('#objectionTaskManageModal').find("#studentName1").val(),
	                    objectionReason: reasonValue,
	                },
	                success: function (responseData, resultList) {
	                	objectionTaskManageModal.submitCallback01(responseData, resultList);

	                    // ✅ 이의제기 취소 성공 시 목록 다시 조회
	                    if (isCancel) {
	                        objectionTaskManageModal.selectList();
	                    }
	                    
	                    setTimeout(() => {
	                        showConfirmAsync("안내", responseData.resultMsg || (isCancel ? "이의제기가 취소되었습니다." : "제출되었습니다."), true)
	                            .then(() => {
	                                closeModalPopup('objectionTaskManageModal');
	                            });
	                    }, 300);
	                }
	            };
	            ajaxRequest(ajaxOption);
	        })
	        .catch(() => {
	            console.log(isCancel ? "이의제기 취소가 중단되었습니다." : "이의제기 제출이 취소되었습니다.");
	        });
	},
	
	submitCallback01 : function(responseData, resultList) {
	    console.log("응답 데이터000:", responseData);  // 응답 데이터 확인
	    console.log("결과 리스트000:", resultList);    // 결과 리스트 확인
		
	},
	
	//---------------------------------------------------
	// 리턴값 설정
	//---------------------------------------------------
	setReturnItem : function() {
		if (gridCommon.activeRow === undefined || gridCommon.activeRow === null) {
			warningModal.show("확인", "과목을 선택하십시오.");
			return false;
		}
		
		var activePage = paginationCommon.getCurrentPage();
		var activeRow = gridCommon.activeRow + (paginationCommon._options.itemsPerPage * (paginationCommon.getCurrentPage() - 1));

		// 리턴값 설정
		objectionTaskManageModal.returnItem = {
			kname : gridCommon.data.items[activeRow].kname, // regusterTask 리턴값필요하여 추가
			bigo : gridCommon.data.items[activeRow].bigo,
			//gwamokNm : gridCommon.data.items[activeRow].gwamokNm,
		};
		
		return true;
	},
	
	//---------------------------------------------------
	// 리셋
	//---------------------------------------------------
	reset : function() {
		// 그리드 초기화
		objectionTaskManageModal.initGrid();

		$("#objectionTaskManageModal").find("input[name=s_name]").val('');
		objectionTaskManageModal.returnItem = null;

		
		$("#objectionFormSection").hide();
		
	    // ✅ 총 건수 리셋
	    $('#objectionTaskManageModal').find('#rowCnt').html('<span class="me-2">총 0 건</span><button type="button" class="font-14 btn btn-sm btn-info btn-outline-primary" style="padding-top: 2px; padding-bottom: 2px;" name="btnSubmit" id="btnSubmit">추가</button>');
	}
};
	
</script>
