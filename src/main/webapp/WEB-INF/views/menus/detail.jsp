<%@ include file="../layout/header.jspf" %>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <nav aria-label="breadcrumb">
      <ol class="breadcrumb small mb-1">
        <li class="breadcrumb-item"><a href="${ctx}/menus" class="text-decoration-none text-muted">Menus</a></li>
        <li class="breadcrumb-item active fw-semibold">${menu.nom}</li>
      </ol>
    </nav>
    <div class="d-flex align-items-center gap-3">
      <h2 class="page-title mb-0">${menu.nom}</h2>
      <span class="badge rounded-pill px-3 py-2 ${menu.actif ? 'bg-success' : 'bg-secondary'}">
        ${menu.actif ? 'Actif' : 'Inactif'}
      </span>
    </div>
  </div>

  <div class="d-flex gap-2">
    <c:if test="${menu.actif}">
      <a href="${ctx}/commandes/nouvelle?menuId=${menu.id}" class="btn btn-accent">
        <i class="bi bi-cart-plus me-1"></i> Commander ce menu
      </a>
    </c:if>
    <a href="${ctx}/menus/modifier/${menu.id}" class="btn btn-outline-dark rounded-3">
      <i class="bi bi-pencil me-1"></i> Modifier
    </a>
    <a href="${ctx}/menus" class="btn btn-light border rounded-3">
      <i class="bi bi-arrow-left me-1"></i> Retour
    </a>
  </div>
</div>

<div class="row g-4">
  <div class="col-lg-8">
    <div class="card overflow-hidden">
      <div class="p-4 border-bottom bg-light bg-opacity-50">
        <div class="filter-label">Description de la formule</div>
        <p class="mb-0 text-dark">
          <c:out value="${not empty menu.description ? menu.description : 'Aucune description renseignée pour ce menu.'}"/>
        </p>
      </div>

      <div class="table-responsive">
        <table class="table table-pro mb-0">
          <thead>
          <tr>
            <th>Plat inclus</th>
            <th>Catégorie</th>
            <th>Disponibilité</th>
            <th class="text-end">Prix carte</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach items="${menu.plats}" var="p">
            <tr>
              <td>
                <div class="fw-semibold text-dark">${p.nom}</div>
                <c:if test="${not empty p.description}">
                  <small class="text-muted">${p.description}</small>
                </c:if>
              </td>
              <td><span class="badge bg-secondary-subtle text-secondary-emphasis rounded-pill">${p.categorie}</span></td>
              <td>
                  <span class="badge rounded-pill ${p.disponible ? 'bg-success-subtle text-success-emphasis' : 'bg-danger-subtle text-danger-emphasis'}">
                      ${p.disponible ? 'Disponible' : 'Indisponible'}
                  </span>
              </td>
              <td class="text-end price">
                <fmt:formatNumber value="${p.prix}" minFractionDigits="3" maxFractionDigits="3"/> DT
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <div class="col-lg-4">
    <div class="card p-4">
      <h5 class="fw-bold mb-3 pb-2 border-bottom">Tarification</h5>
      <div class="d-flex justify-content-between text-muted small mb-2">
        <span>Nombre de plats</span>
        <strong class="text-dark">${menu.nombrePlats}</strong>
      </div>
      <div class="d-flex justify-content-between text-muted small mb-2">
        <span>Valeur cumulée à la carte</span>
        <strong class="text-dark"><fmt:formatNumber value="${menu.prixTotalPlats}" minFractionDigits="3" maxFractionDigits="3"/> DT</strong>
      </div>
      <c:if test="${menu.economie > 0}">
        <div class="d-flex justify-content-between text-success small fw-semibold mb-2">
          <span>Économie formule</span>
          <span>-<fmt:formatNumber value="${menu.economie}" minFractionDigits="3" maxFractionDigits="3"/> DT</span>
        </div>
      </c:if>
      <div class="d-flex justify-content-between align-items-center pt-3 mt-2 border-top">
        <span class="fw-bold">Prix du menu</span>
        <span class="price fs-4 text-warning-emphasis">
          <fmt:formatNumber value="${menu.prixEffectif}" minFractionDigits="3" maxFractionDigits="3"/> DT
        </span>
      </div>
    </div>
  </div>
</div>

<%@ include file="../layout/footer.jspf" %>