<%@ include file="../layout/header.jspf" %>

<!-- En-tête -->
<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h2 class="page-title mb-1">
      <i class="bi bi-receipt-cutoff text-warning me-2"></i>Gestion des commandes
    </h2>
    <p class="text-muted small mb-0">
      <strong>${commandesPage.totalElements}</strong> commande(s) trouvée(s)
      <c:if test="${not empty search or not empty dateDebut or not empty dateFin or not empty filtre}">
        <span class="badge bg-warning-subtle text-warning-emphasis ms-1">Filtres actifs</span>
      </c:if>
    </p>
  </div>
  <a href="${ctx}/commandes/nouvelle" class="btn btn-accent">
    <i class="bi bi-plus-lg me-1"></i> Nouvelle commande
  </a>
</div>

<!-- Barre de filtres avancés -->
<div class="card p-3 p-md-4 mb-4">
  <form action="${ctx}/commandes" method="get">
    <div class="row g-3 align-items-end">
      <div class="col-md-4 col-lg-3">
        <label class="filter-label">Client</label>
        <div class="input-group">
          <span class="input-group-text bg-white border-end-0 text-muted"><i class="bi bi-search"></i></span>
          <input type="text" name="search" value="${search}" class="form-control border-start-0 ps-0"
                 placeholder="Nom ou prénom...">
        </div>
      </div>

      <div class="col-6 col-md-4 col-lg-2">
        <label class="filter-label">Date début</label>
        <input type="date" name="dateDebut" value="${dateDebut}" class="form-control">
      </div>

      <div class="col-6 col-md-4 col-lg-2">
        <label class="filter-label">Date fin</label>
        <input type="date" name="dateFin" value="${dateFin}" class="form-control">
      </div>

      <div class="col-6 col-md-4 col-lg-2">
        <label class="filter-label">Statut</label>
        <select name="statut" class="form-select">
          <option value="">Tous les statuts</option>
          <c:forEach items="${statuts}" var="s">
            <option value="${s}" ${filtre == s ? 'selected' : ''}>${s.label}</option>
          </c:forEach>
        </select>
      </div>

      <div class="col-6 col-md-3 col-lg-1">
        <label class="filter-label">Afficher</label>
        <select name="size" class="form-select">
          <option value="5" ${size == 5 ? 'selected' : ''}>5</option>
          <option value="10" ${size == 10 ? 'selected' : ''}>10</option>
          <option value="20" ${size == 20 ? 'selected' : ''}>20</option>
          <option value="50" ${size == 50 ? 'selected' : ''}>50</option>
        </select>
      </div>

      <div class="col-md-5 col-lg-2 d-flex gap-2">
        <button type="submit" class="btn btn-dark flex-grow-1 rounded-3">
          <i class="bi bi-funnel me-1"></i> Filtrer
        </button>
        <a href="${ctx}/commandes" class="btn btn-outline-secondary rounded-3" title="Réinitialiser les filtres">
          <i class="bi bi-arrow-counterclockwise"></i>
        </a>
      </div>
    </div>
  </form>

  <!-- Accès rapide par statut -->
  <div class="d-flex flex-wrap gap-2 mt-3 pt-3 border-top">
    <c:url var="urlTous" value="/commandes">
      <c:if test="${not empty search}"><c:param name="search" value="${search}"/></c:if>
      <c:if test="${not empty dateDebut}"><c:param name="dateDebut" value="${dateDebut}"/></c:if>
      <c:if test="${not empty dateFin}"><c:param name="dateFin" value="${dateFin}"/></c:if>
      <c:param name="size" value="${size}"/>
    </c:url>
    <a href="${urlTous}" class="status-pill ${empty filtre ? 'active' : ''}">Toutes</a>

    <c:forEach items="${statuts}" var="s">
      <c:url var="urlStatut" value="/commandes">
        <c:if test="${not empty search}"><c:param name="search" value="${search}"/></c:if>
        <c:if test="${not empty dateDebut}"><c:param name="dateDebut" value="${dateDebut}"/></c:if>
        <c:if test="${not empty dateFin}"><c:param name="dateFin" value="${dateFin}"/></c:if>
        <c:param name="statut" value="${s}"/>
        <c:param name="size" value="${size}"/>
      </c:url>
      <a href="${urlStatut}" class="status-pill ${filtre == s ? 'active' : ''}">${s.label}</a>
    </c:forEach>
  </div>
</div>

<!-- Tableau des commandes -->
<div class="card overflow-hidden">
  <div class="table-responsive">
    <table class="table table-pro mb-0">
      <thead>
      <tr>
        <th>Réf.</th>
        <th>Date</th>
        <th>Client</th>
        <th>Articles commandés</th>
        <th class="text-end">Total</th>
        <th>Statut</th>
        <th class="text-end">Actions</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach items="${commandes}" var="c">
        <tr>
          <td>
            <a href="${ctx}/commandes/${c.id}" class="order-id-badge">#${c.id}</a>
          </td>
          <td class="text-nowrap">
            <i class="bi bi-clock text-muted me-1 small"></i>${c.dateFormatee}
          </td>
          <td>
            <div class="d-flex align-items-center gap-2">
              <div class="avatar-circle">
                <i class="bi bi-person-fill"></i>
              </div>
              <div>
                <div class="fw-semibold text-dark">${c.client.nomComplet}</div>
                <c:if test="${not empty c.client.telephone}">
                  <small class="text-muted">${c.client.telephone}</small>
                </c:if>
              </div>
            </div>
          </td>
          <td style="max-width: 340px;">
            <c:forEach items="${c.lignes}" var="ligne" varStatus="st">
              <c:if test="${st.index < 2}">
                  <span class="plat-chip ${ligne.typeMenu ? 'border-warning bg-warning-subtle' : ''}">
                    <i class="bi ${ligne.typeMenu ? 'bi-journal-richtext text-warning-emphasis' : 'bi-cup-hot text-muted'}"></i>
                    ${ligne.libelle}
                    <span class="plat-chip-qty">×${ligne.quantite}</span>
                  </span>
              </c:if>
            </c:forEach>
            <c:if test="${c.lignes.size() > 2}">
                <span class="badge rounded-pill bg-secondary-subtle text-secondary-emphasis">
                  +${c.lignes.size() - 2} autre(s)
                </span>
            </c:if>
          </td>
          <td class="text-end price">
            <fmt:formatNumber value="${c.total}" minFractionDigits="3" maxFractionDigits="3"/> DT
          </td>
          <td>
            <span class="badge rounded-pill px-3 py-2 ${c.statut.badge}">${c.statut.label}</span>
          </td>
          <td class="text-end text-nowrap">
            <a href="${ctx}/commandes/${c.id}" class="btn btn-sm btn-outline-dark rounded-3 me-1" title="Voir les détails">
              <i class="bi bi-eye"></i>
            </a>
            <form action="${ctx}/commandes/supprimer/${c.id}" method="post" class="d-inline"
                  onsubmit="return confirm('Voulez-vous vraiment supprimer la commande #${c.id} ?')">
              <button class="btn btn-sm btn-outline-danger rounded-3" title="Supprimer">
                <i class="bi bi-trash"></i>
              </button>
            </form>
          </td>
        </tr>
      </c:forEach>

      <c:if test="${empty commandes}">
        <tr>
          <td colspan="7" class="text-center py-5">
            <i class="bi bi-inbox display-5 text-muted opacity-50 d-block mb-2"></i>
            <h6 class="fw-semibold text-dark mb-1">Aucune commande trouvée</h6>
            <p class="text-muted small mb-3">Essayez de modifier vos filtres ou créez une nouvelle commande.</p>
            <a href="${ctx}/commandes/nouvelle" class="btn btn-sm btn-accent">
              <i class="bi bi-plus-lg me-1"></i> Nouvelle commande
            </a>
          </td>
        </tr>
      </c:if>
      </tbody>
    </table>
  </div>

  <!-- Pagination -->
  <c:if test="${commandesPage.totalPages > 0}">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 px-4 py-3 border-top bg-light bg-opacity-50">
      <div class="small text-muted">
        Page <strong>${commandesPage.number + 1}</strong> sur <strong>${commandesPage.totalPages}</strong>
        &nbsp;·&nbsp; ${commandesPage.numberOfElements} affichée(s) sur <strong>${commandesPage.totalElements}</strong>
      </div>

      <c:if test="${commandesPage.totalPages > 1}">
        <nav aria-label="Pagination des commandes">
          <ul class="pagination pagination-pro mb-0">
            <c:url var="urlPrev" value="/commandes">
              <c:param name="page" value="${commandesPage.number - 1}"/>
              <c:param name="size" value="${size}"/>
              <c:if test="${not empty search}"><c:param name="search" value="${search}"/></c:if>
              <c:if test="${not empty dateDebut}"><c:param name="dateDebut" value="${dateDebut}"/></c:if>
              <c:if test="${not empty dateFin}"><c:param name="dateFin" value="${dateFin}"/></c:if>
              <c:if test="${not empty filtre}"><c:param name="statut" value="${filtre}"/></c:if>
            </c:url>
            <li class="page-item ${commandesPage.first ? 'disabled' : ''}">
              <a class="page-link" href="${commandesPage.first ? '#' : urlPrev}">
                <i class="bi bi-chevron-left"></i>
              </a>
            </li>

            <c:forEach begin="0" end="${commandesPage.totalPages - 1}" var="i">
              <c:url var="urlPage" value="/commandes">
                <c:param name="page" value="${i}"/>
                <c:param name="size" value="${size}"/>
                <c:if test="${not empty search}"><c:param name="search" value="${search}"/></c:if>
                <c:if test="${not empty dateDebut}"><c:param name="dateDebut" value="${dateDebut}"/></c:if>
                <c:if test="${not empty dateFin}"><c:param name="dateFin" value="${dateFin}"/></c:if>
                <c:if test="${not empty filtre}"><c:param name="statut" value="${filtre}"/></c:if>
              </c:url>
              <li class="page-item ${commandesPage.number == i ? 'active' : ''}">
                <a class="page-link" href="${urlPage}">${i + 1}</a>
              </li>
            </c:forEach>

            <c:url var="urlNext" value="/commandes">
              <c:param name="page" value="${commandesPage.number + 1}"/>
              <c:param name="size" value="${size}"/>
              <c:if test="${not empty search}"><c:param name="search" value="${search}"/></c:if>
              <c:if test="${not empty dateDebut}"><c:param name="dateDebut" value="${dateDebut}"/></c:if>
              <c:if test="${not empty dateFin}"><c:param name="dateFin" value="${dateFin}"/></c:if>
              <c:if test="${not empty filtre}"><c:param name="statut" value="${filtre}"/></c:if>
            </c:url>
            <li class="page-item ${commandesPage.last ? 'disabled' : ''}">
              <a class="page-link" href="${commandesPage.last ? '#' : urlNext}">
                <i class="bi bi-chevron-right"></i>
              </a>
            </li>
          </ul>
        </nav>
      </c:if>
    </div>
  </c:if>
</div>

<%@ include file="../layout/footer.jspf" %>