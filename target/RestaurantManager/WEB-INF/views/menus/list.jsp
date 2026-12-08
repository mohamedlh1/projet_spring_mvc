<%@ include file="../layout/header.jspf" %>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h2 class="page-title mb-1">
      <i class="bi bi-journal-richtext text-warning me-2"></i>Gestion des menus
    </h2>
    <p class="text-muted small mb-0">
      <strong>${menus.size()}</strong> menu(s) configuré(s) — composez des formules regroupant plusieurs plats.
    </p>
  </div>
  <div class="d-flex gap-2">
    <a href="${ctx}/menu" class="btn btn-outline-dark rounded-3">
      <i class="bi bi-eye me-1"></i> Voir la carte publique
    </a>
    <a href="${ctx}/menus/nouveau" class="btn btn-accent">
      <i class="bi bi-plus-lg me-1"></i> Nouveau menu
    </a>
  </div>
</div>

<c:if test="${not empty menus}">
  <div class="row g-4">
    <c:forEach items="${menus}" var="menu">
      <div class="col-md-6 col-xl-4">
        <div class="card h-100 d-flex flex-column overflow-hidden">
          <div class="p-4 flex-grow-1">
            <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
              <div>
                <a href="${ctx}/menus/${menu.id}" class="text-decoration-none text-dark">
                  <h5 class="fw-bold mb-1">${menu.nom}</h5>
                </a>
                <span class="badge rounded-pill ${menu.actif ? 'bg-success-subtle text-success-emphasis' : 'bg-secondary-subtle text-secondary-emphasis'}">
                  <i class="bi ${menu.actif ? 'bi-check-circle-fill' : 'bi-pause-circle-fill'} me-1"></i>
                  ${menu.actif ? 'Actif' : 'Inactif'}
                </span>
              </div>
              <div class="text-end">
                <div class="price fs-5 text-warning-emphasis">
                  <fmt:formatNumber value="${menu.prixEffectif}" minFractionDigits="3" maxFractionDigits="3"/> DT
                </div>
                <c:if test="${menu.economie > 0}">
                  <small class="text-success fw-semibold">
                    -<fmt:formatNumber value="${menu.economie}" minFractionDigits="3" maxFractionDigits="3"/> DT
                  </small>
                </c:if>
              </div>
            </div>

            <c:if test="${not empty menu.description}">
              <p class="text-muted small mb-3">${menu.description}</p>
            </c:if>

            <div class="filter-label mb-2">Plats inclus (${menu.nombrePlats})</div>
            <div class="d-flex flex-wrap gap-1">
              <c:forEach items="${menu.plats}" var="p" varStatus="st">
                <c:if test="${st.index < 4}">
                  <span class="plat-chip">
                    <i class="bi bi-dot text-warning"></i>${p.nom}
                  </span>
                </c:if>
              </c:forEach>
              <c:if test="${menu.nombrePlats > 4}">
                <span class="badge rounded-pill bg-secondary-subtle text-secondary-emphasis align-self-center">
                  +${menu.nombrePlats - 4} autre(s)
                </span>
              </c:if>
            </div>
          </div>

          <div class="px-4 py-3 bg-light bg-opacity-75 border-top d-flex justify-content-between align-items-center gap-2">
            <a href="${ctx}/menus/${menu.id}" class="btn btn-sm btn-outline-dark rounded-3">
              <i class="bi bi-eye me-1"></i> Détails
            </a>

            <div class="d-flex gap-1">
              <form action="${ctx}/menus/${menu.id}/statut" method="post" class="d-inline">
                <button class="btn btn-sm ${menu.actif ? 'btn-outline-secondary' : 'btn-outline-success'} rounded-3"
                        title="${menu.actif ? 'Désactiver' : 'Activer'}">
                  <i class="bi ${menu.actif ? 'bi-toggle-on' : 'bi-toggle-off'}"></i>
                </button>
              </form>
              <a href="${ctx}/menus/modifier/${menu.id}" class="btn btn-sm btn-outline-primary rounded-3" title="Modifier">
                <i class="bi bi-pencil"></i>
              </a>
              <form action="${ctx}/menus/supprimer/${menu.id}" method="post" class="d-inline"
                    onsubmit="return confirm('Supprimer ce menu ? Les plats resteront conservés.')">
                <button class="btn btn-sm btn-outline-danger rounded-3" title="Supprimer">
                  <i class="bi bi-trash"></i>
                </button>
              </form>
            </div>
          </div>
        </div>
      </div>
    </c:forEach>
  </div>
</c:if>

<c:if test="${empty menus}">
  <div class="card p-5 text-center">
    <i class="bi bi-journal-x display-4 text-muted opacity-50 mb-3"></i>
    <h5 class="fw-bold">Aucun menu créé pour le moment</h5>
    <p class="text-muted small mb-4">Créez votre premier menu composé (ex : Menu Midi, Formule Famille) en regroupant vos plats.</p>
    <div>
      <a href="${ctx}/menus/nouveau" class="btn btn-accent">
        <i class="bi bi-plus-lg me-1"></i> Créer un menu
      </a>
    </div>
  </div>
</c:if>

<%@ include file="../layout/footer.jspf" %>