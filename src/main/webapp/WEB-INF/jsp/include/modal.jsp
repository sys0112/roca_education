<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

	<script>
	//==================================================
	// 모달창에서 공통으로 사용할 전역변수
	//==================================================
	var resizerCommon;
	var paginationCommon;
	var gridCommon;
	var dataViewCommon;
	var dataCommon = [];
	var columnsCommon = [];
	var optionsCommon = {
			editable: false,
			enableAddRow: false,
			enableCellNavigation: true,
			enableColumnReorder: false,
			forceFitColumns: true,
			rowHeight: 30,
			autoHeight: true,
		};
	</script>

	<!-- 사용자 정보 모달 -->
	<jsp:include page="../common/popup/userInfoPopup.jsp" />

	<!-- 비밀번호 변경 모달(사용자 정보 팝업용) -->
	<jsp:include page="../common/popup/changeUserPasswordPopup.jsp" />

	<!-- 엑셀 내려받기 용도 저장 모달 -->
	<jsp:include page="../common/popup/excelPurposePopup.jsp" />

	<!-- 부서검색 모달 -->
	<jsp:include page="../common/popup/searchOrganizationPopup.jsp" />

	<!-- 사용자검색 모달 -->
	<jsp:include page="../common/popup/searchUserPopup.jsp" />

	<!-- 권한검색 모달 -->
	<jsp:include page="../common/popup/searchRolePopup.jsp" />

	<!-- 작책검색 모달 -->
	<jsp:include page="../common/popup/searchDutyPopup.jsp" />

	<!-- 과목검색 모달 -->
	<jsp:include page="../common/popup/searchSubjectPopup.jsp" />

	<!-- 교육장비/교보재 검색 모달 -->
	<jsp:include page="../common/popup/searchEducationalEquipmentPopup.jsp" />

	<!-- 교육장비/교보재 현황 검색 모달 -->
	<jsp:include page="../common/popup/searchEquipmentCurrentPopup.jsp" />

	<!-- 훈련별 개설과목 검색 모달 -->
	<jsp:include page="../common/popup/searchTrainingSubjectPopup.jsp" />

	<!-- 교범 검색 모달 -->
	<jsp:include page="../common/popup/searchManualPopup.jsp" />

	<!-- 후보생 검색 모달 -->
	<jsp:include page="../common/popup/searchCadetPopup.jsp" />

	<!-- 학군단 검색 모달 -->
	<jsp:include page="../common/popup/searchRntcPopup.jsp" />

	<!-- 분리학군단 검색 모달 -->
	<jsp:include page="../common/popup/searchRntcSubPopup.jsp" />

	<!-- 기간변경 검색 모달 -->
	<jsp:include page="../common/popup/seongjuckDateChangePopup.jsp" />
	
	<!-- 교육대대 검색 모달(소대 선택용) -->
	<jsp:include page="../common/popup/searchBattalionPopup.jsp" />

	<!-- 로딩중 모달 -->
	<div class="modal fade show preLoader" id="preLoader" tabindex="-1" style="display: none;">
	    <div class="modal-dialog modal-dialog-centered modal-lg justify-content-center align-items-center flex-column">
           	<div class="spinner-border text-primary"></div>
            <div>
            	<p class="mt-2" id="loadingMsg2"></p>
            </div>
	    </div>
	</div>

	<!-- 취소/확인 모달 -->
	<div class="modal fade" id="confirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title">Modal title</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<div class="modal-body"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">취소</button>
					<button type="button" class="btn btn-primary confirm" data-bs-dismiss="modal">확인</button>
				</div>
			</div>
		</div>
	</div>

	<!-- 경고 모달 -->
	<div class="modal fade" id="dangerModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content bg-danger">
				<div class="modal-header">
					<h5 class="modal-title text-white">Modal title</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<div class="modal-body text-white"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-light confirm" data-bs-dismiss="modal">확인</button>
				</div>
			</div>
		</div>
	</div>
	
	<!-- 주의 모달 -->
	<div class="modal fade" id="warningModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content bg-warning">
				<div class="modal-header">
					<h5 class="modal-title text-white">Modal title</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<div class="modal-body text-white"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-light confirm" data-bs-dismiss="modal">확인</button>
				</div>
			</div>
		</div>
	</div>

	<!-- 알림 모달 -->
	<div class="modal fade" id="alertModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title">Modal title</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<div class="modal-body"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-light confirm" data-bs-dismiss="modal">확인</button>
				</div>
			</div>
		</div>
	</div>

	<script>
	class Modal {
		container;
		btModal;
		constructor(container) {
			this.container = container ? container : document.getElementById("confirmModal");
		    
		    if(this.container) {
		      this.btModal = bootstrap.Modal.getOrCreateInstance(this.container);
		      this.container.querySelector(".close, .btn-close").addEventListener('click', () => {
		        this.btModal.hide();
		      });
		    }
		}
	
		show(title, contents) {
		    if (this.container.classList.contains("d-none")) {
		      this.container.removeClass("d-none");
		    }
	
		    title = title ? title : string.notification;
	
		    this.container.querySelector(".modal-title").innerText = title;
		    this.container.querySelector(".modal-body").innerText = contents;
		    this.btModal.show();
		    if(this.container.querySelector("button.confirm")) {
		      setTimeout(() => {
		        this.container.querySelector("button.confirm").focus();
		      }, 800);
		    }
		}
	
		 hide() {
		    this.btModal.hide();
		    this.container.querySelector(".modal-body").innerHTML = "";
		}
	}
	
	/*
	// iframe에서 class 접근 안되어 prototype 방식으로 재정의
	function Modal(container) {
		this.container = container ? container : document.getElementById("confirmModal");

	    if(this.container) {
			this.btModal = bootstrap.Modal.getOrCreateInstance(this.container);
	      	this.container.querySelector(".close, .btn-close").addEventListener('click', () => {
	        	this.btModal.hide();
	      	});
		}
	}
	
	Modal.prototype.show = function(title, contents) {
	    if (this.container.classList.contains("d-none")) {
		      this.container.removeClass("d-none");
		}
	
		title = title ? title : string.notification;
	
		this.container.querySelector(".modal-title").innerText = title;
		this.container.querySelector(".modal-body").innerText = contents;
		this.btModal.show();
		if(this.container.querySelector("button.confirm")) {
		    setTimeout(() => {
		        this.container.querySelector("button.confirm").focus();
		    }, 800);
		}
	}
	
	Modal.prototype.hide = function() {
	    this.btModal.hide();
	    this.container.querySelector(".modal-body").innerHTML = "";
	}
	*/

	const confirmModal = new Modal();
	const dangerModal = new Modal(document.getElementById("dangerModal"));
	const warningModal = new Modal(document.getElementById("warningModal"));
	const alertModal = new Modal(document.getElementById("alertModal"));

	//==================================================
	// 모달 팝업 열기
	//==================================================
	function openModalPopup(id) {
		$('body').addClass('modal-open');

		if (typeof id == 'string') {
			$('#' + id).modal('show');
		} else {
			$(id).modal('show');
		}
	}

	//==================================================
	// 모달 팝업 닫기
	//==================================================
	function closeModalPopup(id) {
		if (typeof id == 'string') {
			$('#' + id).modal('hide');
		} else {
			$(id).modal('hide');
		}
	}
	
	</script>
