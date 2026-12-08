<%@ include file="layout/header.jspf" %>

<div class="hero mb-4 d-flex flex-wrap justify-content-between align-items-center gap-3">
  <div>
    <h1 class="fw-bold mb-1">Bienvenue chez RestaurantManager</h1>
    <p class="mb-0 opacity-75">Gérez vos clients, vos menus, vos plats et vos commandes en un clic.</p>
  </div>
  <div class="d-flex gap-2">
    <a href="${ctx}/menus/nouveau" class="btn btn-outline-light rounded-3">
      <i class="bi bi-journal-plus me-1"></i> Nouveau menu
    </a>
    <a href="${ctx}/commandes/nouvelle" class="btn btn-accent">
      <i class="bi bi-plus-lg me-1"></i> Nouvelle commande
    </a>
  </div>
</div>

<h2 class="page-title mb-3"><i class="bi bi-speedometer2 text-warning me-2"></i>Tableau de bord</h2>

<div class="row g-3 mb-4">
  <div class="col-6 col-lg-3">
    <div class="stat-card bg-g1 d-flex justify-content-between align-items-center">
      <div><small class="opacity-75">Clients</small><h2>${nbClients}</h2></div>
      <i class="bi bi-people"></i>
    </div>
  </div>
  <div class="col-6 col-lg-3">
    <div class="stat-card bg-g2 d-flex justify-content-between align-items-center">
      <div>
        <small class="opacity-75">Plats · Menus actifs</small>
        <h2>${nbPlats} <span class="fs-5 fw-normal opacity-75">/ ${nbMenus}</span></h2>
      </div>
      <i class="bi bi-cup-hot"></i>
    </div>
  </div>
  <div class="col-6 col-lg-3">
    <div class="stat-card bg-g3 d-flex justify-content-between align-items-center">
      <div><small class="opacity-75">En attente</small><h2>${nbAttente}</h2></div>
      <i class="bi bi-hourglass-split"></i>
    </div>
  </div>
  <div class="col-6 col-lg-3">
    <div class="stat-card bg-g4 d-flex justify-content-between align-items-center">
      <div><small class="opacity-75">Livrées</small><h2>${nbLivrees}</h2></div>
      <i class="bi bi-check2-circle"></i>
    </div>
  </div>
</div>

<div class="card overflow-hidden">
  <div class="card-header-clean d-flex justify-content-between align-items-center">
    <h5 class="fw-bold mb-0"><i class="bi bi-clock-history text-warning me-2"></i>Dernières commandes</h5>
    <a href="${ctx}/commandes" class="btn btn-sm btn-outline-dark rounded-3">Voir toutes</a>
  </div>
  <div class="table-responsive">
    <table class="table table-pro mb-0">
      <thead>
      <tr>
        <th>Réf.</th>
        <th>Date</th>
        <th>Client</th>
        <th>Articles</th>
        <th class="text-end">Total</th>
        <th>Statut</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach items="${recentes}" var="c">
        <tr>
          <td><a href="${ctx}/commandes/${c.id}" class="order-id-badge">#${c.id}</a></td>
          <td class="text-nowrap small text-muted">${c.dateFormatee}</td>
          <td class="fw-semibold">${c.client.nomComplet}</td>
          <td>
            <c:forEach items="${c.lignes}" var="l" varStatus="st">
              <c:if test="${st.index < 2}">
                  <span class="plat-chip ${l.typeMenu ? 'border-warning bg-warning-subtle' : ''}">
                    <i class="bi ${l.typeMenu ? 'bi-journal-richtext text-warning-emphasis' : 'bi-cup-hot text-muted'}"></i>
                    ${l.libelle}
                    <span class="plat-chip-qty">×${l.quantite}</span>
                  </span>
              </c:if>
            </c:forEach>
            <c:if test="${c.lignes.size() > 2}">
              <span class="badge rounded-pill bg-secondary-subtle text-secondary-emphasis">+${c.lignes.size() - 2}</span>
            </c:if>
          </td>
          <td class="text-end price">
            <fmt:formatNumber value="${c.total}" minFractionDigits="3" maxFractionDigits="3"/> DT
          </td>
          <td><span class="badge rounded-pill px-3 py-2 ${c.statut.badge}">${c.statut.label}</span></td>
        </tr>
      </c:forEach>
      <c:if test="${empty recentes}">
        <tr><td colspan="6" class="text-center text-muted py-4">Aucune commande pour le moment</td></tr>
      </c:if>
      </tbody>
    </table>
  </div>
</div>

<%@ include file="layout/footer.jspf" %>