<%@ include file="layout/header.jspf" %>

<div class="hero mb-4 d-flex flex-wrap justify-content-between align-items-center gap-3">
  <div>
    <h1 class="fw-bold mb-1"><i class="bi bi-book text-warning me-2"></i>La Carte du Restaurant</h1>
    <p class="mb-0 opacity-75">Découvrez nos formules menus avantageuses et nos plats préparés du jour.</p>
  </div>
  <a href="${ctx}/commandes/nouvelle" class="btn btn-accent">
    <i class="bi bi-cart-plus me-1"></i> Passer une commande
  </a>
</div>

<!-- Section 1 : Nos Menus Composés -->
<c:if test="${not empty menus}">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="page-title fs-4 mb-0">
      <i class="bi bi-stars text-warning me-2"></i>Nos Menus & Formules
    </h3>
    <span class="badge bg-dark rounded-pill px-3 py-2">${menus.size()} formule(s)</span>
  </div>

  <div class="row g-4 mb-5">
    <c:forEach items="${menus}" var="m">
      <div class="col-md-6 col-lg-4">
        <div class="card h-100 d-flex flex-column border-warning border-opacity-50 overflow-hidden">
          <div class="p-4 flex-grow-1">
            <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
              <h5 class="fw-bold mb-0">${m.nom}</h5>
              <span class="price fs-5 text-warning-emphasis">
                <fmt:formatNumber value="${m.prixEffectif}" minFractionDigits="3" maxFractionDigits="3"/> DT
              </span>
            </div>

            <c:if test="${m.economie > 0}">
              <div class="mb-2">
                <span class="badge bg-success-subtle text-success-emphasis rounded-pill">
                  Économisez <fmt:formatNumber value="${m.economie}" minFractionDigits="3" maxFractionDigits="3"/> DT
                </span>
              </div>
            </c:if>

            <c:if test="${not empty m.description}">
              <p class="text-muted small mb-3">${m.description}</p>
            </c:if>

            <ul class="list-unstyled small mb-0">
              <c:forEach items="${m.plats}" var="p">
                <li class="py-1 border-bottom border-light d-flex justify-content-between">
                  <span><i class="bi bi-check2-circle text-warning me-1"></i>${p.nom}</span>
                  <span class="text-muted">${p.categorie}</span>
                </li>
              </c:forEach>
            </ul>
          </div>

          <div class="p-3 bg-light border-top">
            <a href="${ctx}/commandes/nouvelle?menuId=${m.id}" class="btn btn-accent w-100 btn-sm py-2">
              <i class="bi bi-cart-plus me-1"></i> Commander ce menu
            </a>
          </div>
        </div>
      </div>
    </c:forEach>
  </div>
</c:if>

<!-- Section 2 : Plats à la carte -->
<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
  <h3 class="page-title fs-4 mb-0">
    <i class="bi bi-cup-hot text-warning me-2"></i>À la carte
  </h3>
  <div class="input-group" style="max-width: 280px;">
    <span class="input-group-text bg-white border-end-0 text-muted"><i class="bi bi-search"></i></span>
    <input type="text" id="carteSearch" class="form-control border-start-0 ps-0" placeholder="Rechercher un plat...">
  </div>
</div>

<div class="row g-4" id="cartePlatsGrid">
  <c:forEach items="${plats}" var="p">
    <div class="col-md-6 col-lg-4 carte-plat-item" data-search="${p.nom} ${p.categorie} ${p.description}">
      <div class="card h-100 p-4 d-flex flex-column">
        <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
          <div>
            <span class="badge bg-secondary-subtle text-secondary-emphasis rounded-pill mb-1">${p.categorie}</span>
            <h5 class="fw-bold mb-0">${p.nom}</h5>
          </div>
          <span class="price fs-5">
            <fmt:formatNumber value="${p.prix}" minFractionDigits="3" maxFractionDigits="3"/> DT
          </span>
        </div>
        <p class="text-muted small flex-grow-1 mb-3">${p.description}</p>
        <a href="${ctx}/commandes/nouvelle?platId=${p.id}" class="btn btn-outline-dark btn-sm rounded-3 w-100 fw-semibold">
          <i class="bi bi-plus-circle me-1"></i> Commander ce plat
        </a>
      </div>
    </div>
  </c:forEach>
  <c:if test="${empty plats}">
    <div class="col-12">
      <div class="card p-5 text-center text-muted">Aucun plat disponible pour le moment.</div>
    </div>
  </c:if>
</div>

<script>
  (function () {
    var input = document.getElementById('carteSearch');
    if (!input) return;
    input.addEventListener('input', function () {
      var q = input.value.trim().toLowerCase();
      document.querySelectorAll('.carte-plat-item').forEach(function (el) {
        var txt = (el.getAttribute('data-search') || '').toLowerCase();
        el.style.display = txt.indexOf(q) !== -1 ? '' : 'none';
      });
    });
  })();
</script>

<%@ include file="layout/footer.jspf" %>