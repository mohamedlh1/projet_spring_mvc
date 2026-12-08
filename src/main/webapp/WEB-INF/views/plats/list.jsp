<%@ include file="../layout/header.jspf" %>

<!-- En-tête -->
<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h2 class="page-title mb-1">
      <i class="bi bi-cup-hot text-warning me-2"></i>Gestion des plats
    </h2>
    <p class="text-muted small mb-0">
      <strong id="platsCount">${plats.size()}</strong> plat(s) au catalogue.
    </p>
  </div>
  <div class="d-flex gap-2">
    <a href="${ctx}/menu" class="btn btn-outline-dark rounded-3">
      <i class="bi bi-book me-1"></i> Voir la carte
    </a>
    <a href="${ctx}/plats/nouveau" class="btn btn-accent">
      <i class="bi bi-plus-lg me-1"></i> Nouveau plat
    </a>
  </div>
</div>

<!-- Barre de recherche + filtres rapides -->
<div class="card p-3 mb-4">
  <div class="row g-3 align-items-center">
    <div class="col-md-6 col-lg-5">
      <div class="input-group">
        <span class="input-group-text bg-white border-end-0 text-muted"><i class="bi bi-search"></i></span>
        <input type="text" id="platSearchInput" class="form-control border-start-0 ps-0"
               placeholder="Rechercher par nom, catégorie ou description...">
      </div>
    </div>
    <div class="col-md-6 col-lg-7 d-flex flex-wrap justify-content-md-end gap-2">
      <button type="button" class="status-pill active plat-filter-btn" data-filter="all">Tous</button>
      <button type="button" class="status-pill plat-filter-btn" data-filter="dispo">
        <i class="bi bi-check-circle text-success me-1"></i>Disponibles
      </button>
      <button type="button" class="status-pill plat-filter-btn" data-filter="indispo">
        <i class="bi bi-x-circle text-danger me-1"></i>Indisponibles
      </button>
    </div>
  </div>
</div>

<!-- Tableau des plats -->
<div class="card overflow-hidden">
  <div class="table-responsive">
    <table class="table table-pro mb-0">
      <thead>
      <tr>
        <th>Réf.</th>
        <th>Plat & Description</th>
        <th>Catégorie</th>
        <th class="text-end">Prix</th>
        <th>Disponibilité</th>
        <th class="text-end">Actions</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach items="${plats}" var="p">
        <tr class="plat-row"
            data-dispo="${p.disponible ? 'dispo' : 'indispo'}"
            data-search="${p.nom} ${p.categorie} ${p.description}">
          <td>
            <span class="order-id-badge">#${p.id}</span>
          </td>
          <td style="max-width: 360px;">
            <div class="fw-semibold text-dark">${p.nom}</div>
            <c:if test="${not empty p.description}">
              <small class="text-muted d-block text-truncate">${p.description}</small>
            </c:if>
          </td>
          <td>
              <span class="badge rounded-pill bg-secondary-subtle text-secondary-emphasis px-3 py-2">
                  ${not empty p.categorie ? p.categorie : 'Non classé'}
              </span>
          </td>
          <td class="text-end price">
            <fmt:formatNumber value="${p.prix}" minFractionDigits="3" maxFractionDigits="3"/> DT
          </td>
          <td>
              <span class="badge rounded-pill px-3 py-2 ${p.disponible ? 'bg-success-subtle text-success-emphasis' : 'bg-danger-subtle text-danger-emphasis'}">
                <i class="bi ${p.disponible ? 'bi-check-circle-fill' : 'bi-slash-circle-fill'} me-1"></i>
                ${p.disponible ? 'Disponible' : 'Indisponible'}
              </span>
          </td>
          <td class="text-end text-nowrap">
            <c:if test="${p.disponible}">
              <a href="${ctx}/commandes/nouvelle?platId=${p.id}"
                 class="btn btn-sm btn-outline-warning text-dark rounded-3 me-1" title="Commander ce plat">
                <i class="bi bi-cart-plus"></i>
              </a>
            </c:if>
            <a href="${ctx}/plats/modifier/${p.id}" class="btn btn-sm btn-outline-dark rounded-3 me-1" title="Modifier">
              <i class="bi bi-pencil"></i>
            </a>
            <form action="${ctx}/plats/supprimer/${p.id}" method="post" class="d-inline"
                  onsubmit="return confirm('Voulez-vous vraiment supprimer ce plat ?')">
              <button class="btn btn-sm btn-outline-danger rounded-3" title="Supprimer">
                <i class="bi bi-trash"></i>
              </button>
            </form>
          </td>
        </tr>
      </c:forEach>

      <c:if test="${empty plats}">
        <tr>
          <td colspan="6" class="text-center py-5">
            <i class="bi bi-cup-hot display-5 text-muted opacity-50 d-block mb-2"></i>
            <h6 class="fw-semibold text-dark mb-1">Aucun plat enregistré</h6>
            <p class="text-muted small mb-3">Commencez par ajouter les plats de votre cuisine.</p>
            <a href="${ctx}/plats/nouveau" class="btn btn-sm btn-accent">
              <i class="bi bi-plus-lg me-1"></i> Nouveau plat
            </a>
          </td>
        </tr>
      </c:if>

      <tr id="noPlatMatchRow" class="d-none">
        <td colspan="6" class="text-center py-4 text-muted">
          <i class="bi bi-search me-1"></i> Aucun plat ne correspond à ces critères.
        </td>
      </tr>
      </tbody>
    </table>
  </div>
</div>

<script>
  (function () {
    var searchInput = document.getElementById('platSearchInput');
    var filterBtns = document.querySelectorAll('.plat-filter-btn');
    var rows = document.querySelectorAll('.plat-row');
    var countEl = document.getElementById('platsCount');
    var noMatchRow = document.getElementById('noPlatMatchRow');
    var currentFilter = 'all';

    if (!rows.length) return;

    function applyFilters() {
      var q = (searchInput.value || '').trim().toLowerCase();
      var visible = 0;

      rows.forEach(function (row) {
        var text = (row.getAttribute('data-search') || '').toLowerCase();
        var dispo = row.getAttribute('data-dispo');
        var matchText = text.indexOf(q) !== -1;
        var matchDispo = (currentFilter === 'all') || (dispo === currentFilter);
        var show = matchText && matchDispo;

        row.style.display = show ? '' : 'none';
        if (show) visible++;
      });

      countEl.textContent = visible;
      if (noMatchRow) {
        noMatchRow.classList.toggle('d-none', visible > 0);
      }
    }

    searchInput.addEventListener('input', applyFilters);
    filterBtns.forEach(function (btn) {
      btn.addEventListener('click', function () {
        filterBtns.forEach(function (b) { b.classList.remove('active'); });
        btn.classList.add('active');
        currentFilter = btn.getAttribute('data-filter');
        applyFilters();
      });
    });
  })();
</script>

<%@ include file="../layout/footer.jspf" %>