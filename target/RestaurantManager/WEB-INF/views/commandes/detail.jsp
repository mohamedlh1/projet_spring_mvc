<%@ include file="../layout/header.jspf" %>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 d-print-none">
  <div>
    <nav aria-label="breadcrumb">
      <ol class="breadcrumb small mb-1">
        <li class="breadcrumb-item"><a href="${ctx}/commandes" class="text-decoration-none text-muted">Commandes</a></li>
        <li class="breadcrumb-item active fw-semibold">Commande #${commande.id}</li>
      </ol>
    </nav>
    <div class="d-flex align-items-center gap-3">
      <h2 class="page-title mb-0">Commande #${commande.id}</h2>
      <span class="badge rounded-pill px-3 py-2 ${commande.statut.badge}">${commande.statut.label}</span>
    </div>
  </div>

  <div class="d-flex gap-2">
    <button type="button" onclick="window.print()" class="btn btn-outline-dark rounded-3">
      <i class="bi bi-printer me-1"></i> Imprimer
    </button>
    <a href="${ctx}/commandes" class="btn btn-light border rounded-3">
      <i class="bi bi-arrow-left me-1"></i> Retour
    </a>
  </div>
</div>

<div class="row g-4">
  <div class="col-lg-8">
    <div class="card overflow-hidden">
      <div class="p-4 border-bottom bg-light bg-opacity-50">
        <div class="row g-3">
          <div class="col-sm-6">
            <div class="filter-label">Client</div>
            <div class="fw-bold fs-6 text-dark">${commande.client.nomComplet}</div>
            <c:if test="${not empty commande.client.telephone}">
              <div class="small text-muted"><i class="bi bi-telephone me-1"></i>${commande.client.telephone}</div>
            </c:if>
            <c:if test="${not empty commande.client.email}">
              <div class="small text-muted"><i class="bi bi-envelope me-1"></i>${commande.client.email}</div>
            </c:if>
            <c:if test="${not empty commande.client.adresse}">
              <div class="small text-muted"><i class="bi bi-geo-alt me-1"></i>${commande.client.adresse}</div>
            </c:if>
          </div>
          <div class="col-sm-6 text-sm-end">
            <div class="filter-label">Informations commande</div>
            <div class="fw-bold text-dark">Réf. #${commande.id}</div>
            <div class="small text-muted"><i class="bi bi-calendar3 me-1"></i>${commande.dateFormatee}</div>
            <div class="small text-muted mt-1">${commande.lignes.size()} ligne(s)</div>
          </div>
        </div>
      </div>

      <div class="table-responsive">
        <table class="table table-pro mb-0">
          <thead>
          <tr>
            <th>Article</th>
            <th class="text-end">Prix unitaire</th>
            <th class="text-center">Qté</th>
            <th class="text-end">Sous-total</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach items="${commande.lignes}" var="ligne">
            <tr>
              <td>
                <div class="d-flex align-items-center gap-2">
                    <span class="badge rounded-pill ${ligne.typeMenu ? 'bg-warning text-dark' : 'bg-dark'}">
                        ${ligne.typeMenu ? 'MENU' : 'PLAT'}
                    </span>
                  <span class="fw-semibold text-dark">${ligne.libelle}</span>
                </div>
                <small class="text-muted">${ligne.categorieOuType}</small>
              </td>
              <td class="text-end text-muted">
                <fmt:formatNumber value="${ligne.prixUnitaire}" minFractionDigits="3" maxFractionDigits="3"/> DT
              </td>
              <td class="text-center">
                <span class="badge bg-dark rounded-pill px-2">× ${ligne.quantite}</span>
              </td>
              <td class="text-end price">
                <fmt:formatNumber value="${ligne.sousTotal}" minFractionDigits="3" maxFractionDigits="3"/> DT
              </td>
            </tr>
          </c:forEach>
          </tbody>
          <tfoot>
          <tr class="table-light">
            <td colspan="3" class="text-end fw-bold fs-6 py-3">TOTAL NET À PAYER</td>
            <td class="text-end price fs-5 py-3 text-warning-emphasis">
              <fmt:formatNumber value="${commande.total}" minFractionDigits="3" maxFractionDigits="3"/> DT
            </td>
          </tr>
          </tfoot>
        </table>
      </div>
    </div>
  </div>

  <div class="col-lg-4 d-print-none">
    <div class="card p-4 mb-3">
      <h5 class="fw-bold mb-1">Suivi de la commande</h5>
      <p class="text-muted small mb-3">Mettez à jour l'avancement en cuisine ou en livraison.</p>

      <div class="p-3 rounded-3 bg-light border mb-3 d-flex justify-content-between align-items-center">
        <span class="small text-muted fw-medium">Statut actuel</span>
        <span class="badge rounded-pill px-3 py-2 ${commande.statut.badge}">${commande.statut.label}</span>
      </div>

      <form action="${ctx}/commandes/${commande.id}/statut" method="post">
        <label class="filter-label">Nouveau statut</label>
        <select name="statut" class="form-select mb-3">
          <c:forEach items="${statuts}" var="s">
            <option value="${s}" ${commande.statut == s ? 'selected' : ''}>${s.label}</option>
          </c:forEach>
        </select>
        <button class="btn btn-accent w-100">
          <i class="bi bi-arrow-repeat me-1"></i> Mettre à jour le statut
        </button>
      </form>
    </div>

    <div class="card p-4 border-danger-subtle">
      <h6 class="fw-bold text-danger mb-2"><i class="bi bi-exclamation-octagon me-1"></i>Zone sensible</h6>
      <p class="text-muted small mb-3">La suppression d'une commande efface définitivement toutes ses lignes.</p>
      <form action="${ctx}/commandes/supprimer/${commande.id}" method="post"
            onsubmit="return confirm('Supprimer définitivement la commande #${commande.id} ?')">
        <button class="btn btn-outline-danger w-100 rounded-3">
          <i class="bi bi-trash me-1"></i> Supprimer la commande
        </button>
      </form>
    </div>
  </div>
</div>

<%@ include file="../layout/footer.jspf" %>