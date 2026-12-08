<%@ include file="../layout/header.jspf" %>

<!-- En-tête -->
<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h2 class="page-title mb-1">
      <i class="bi bi-people text-warning me-2"></i>Gestion des clients
    </h2>
    <p class="text-muted small mb-0">
      <strong id="clientsCount">${clients.size()}</strong> client(s) enregistré(s) dans votre base.
    </p>
  </div>
  <a href="${ctx}/clients/nouveau" class="btn btn-accent">
    <i class="bi bi-person-plus me-1"></i> Nouveau client
  </a>
</div>

<!-- Barre de recherche rapide -->
<div class="card p-3 mb-4">
  <div class="row g-3 align-items-center">
    <div class="col-md-6 col-lg-5">
      <div class="input-group">
        <span class="input-group-text bg-white border-end-0 text-muted"><i class="bi bi-search"></i></span>
        <input type="text" id="clientSearchInput" class="form-control border-start-0 ps-0"
               placeholder="Rechercher par nom, téléphone, email ou adresse...">
      </div>
    </div>
    <div class="col-md-6 col-lg-7 text-md-end">
      <span class="small text-muted">
        <i class="bi bi-info-circle me-1"></i>Cliquez sur un numéro ou un email pour contacter rapidement le client.
      </span>
    </div>
  </div>
</div>

<!-- Tableau des clients -->
<div class="card overflow-hidden">
  <div class="table-responsive">
    <table class="table table-pro mb-0">
      <thead>
      <tr>
        <th>Réf.</th>
        <th>Client</th>
        <th>Coordonnées</th>
        <th>Adresse</th>
        <th class="text-end">Actions</th>
      </tr>
      </thead>
      <tbody id="clientsTableBody">
      <c:forEach items="${clients}" var="c">
        <tr class="client-row"
            data-search="${c.nomComplet} ${c.telephone} ${c.email} ${c.adresse}">
          <td>
            <span class="order-id-badge">#${c.id}</span>
          </td>
          <td>
            <div class="d-flex align-items-center gap-2">
              <div class="avatar-circle">
                <i class="bi bi-person-fill"></i>
              </div>
              <div class="fw-semibold text-dark">${c.nomComplet}</div>
            </div>
          </td>
          <td>
            <c:if test="${not empty c.telephone}">
              <div class="small">
                <a href="tel:${c.telephone}" class="text-decoration-none text-dark fw-medium">
                  <i class="bi bi-telephone text-warning me-1"></i>${c.telephone}
                </a>
              </div>
            </c:if>
            <c:if test="${not empty c.email}">
              <div class="small text-muted">
                <a href="mailto:${c.email}" class="text-decoration-none text-muted">
                  <i class="bi bi-envelope me-1"></i>${c.email}
                </a>
              </div>
            </c:if>
            <c:if test="${empty c.telephone and empty c.email}">
              <span class="small text-muted fst-italic">Non renseignées</span>
            </c:if>
          </td>
          <td style="max-width: 280px;">
            <c:choose>
              <c:when test="${not empty c.adresse}">
                  <span class="small text-muted">
                    <i class="bi bi-geo-alt text-muted me-1"></i>${c.adresse}
                  </span>
              </c:when>
              <c:otherwise>
                <span class="small text-muted fst-italic">—</span>
              </c:otherwise>
            </c:choose>
          </td>
          <td class="text-end text-nowrap">
            <a href="${ctx}/clients/modifier/${c.id}" class="btn btn-sm btn-outline-dark rounded-3 me-1" title="Modifier">
              <i class="bi bi-pencil"></i>
            </a>
            <form action="${ctx}/clients/supprimer/${c.id}" method="post" class="d-inline"
                  onsubmit="return confirm('Voulez-vous vraiment supprimer ce client ?')">
              <button class="btn btn-sm btn-outline-danger rounded-3" title="Supprimer">
                <i class="bi bi-trash"></i>
              </button>
            </form>
          </td>
        </tr>
      </c:forEach>

      <c:if test="${empty clients}">
        <tr>
          <td colspan="5" class="text-center py-5">
            <i class="bi bi-people display-5 text-muted opacity-50 d-block mb-2"></i>
            <h6 class="fw-semibold text-dark mb-1">Aucun client enregistré</h6>
            <p class="text-muted small mb-3">Ajoutez votre premier client pour commencer à enregistrer des commandes.</p>
            <a href="${ctx}/clients/nouveau" class="btn btn-sm btn-accent">
              <i class="bi bi-person-plus me-1"></i> Nouveau client
            </a>
          </td>
        </tr>
      </c:if>

      <tr id="noClientMatchRow" class="d-none">
        <td colspan="5" class="text-center py-4 text-muted">
          <i class="bi bi-search me-1"></i> Aucun client ne correspond à votre recherche.
        </td>
      </tr>
      </tbody>
    </table>
  </div>
</div>

<script>
  (function () {
    var input = document.getElementById('clientSearchInput');
    var rows = document.querySelectorAll('.client-row');
    var countEl = document.getElementById('clientsCount');
    var noMatchRow = document.getElementById('noClientMatchRow');
    if (!input || !rows.length) return;

    input.addEventListener('input', function () {
      var q = input.value.trim().toLowerCase();
      var visible = 0;
      rows.forEach(function (row) {
        var text = (row.getAttribute('data-search') || '').toLowerCase();
        var show = text.indexOf(q) !== -1;
        row.style.display = show ? '' : 'none';
        if (show) visible++;
      });
      countEl.textContent = visible;
      if (noMatchRow) {
        noMatchRow.classList.toggle('d-none', visible > 0);
      }
    });
  })();
</script>

<%@ include file="../layout/footer.jspf" %>