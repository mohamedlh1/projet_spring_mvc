<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ include file="../layout/header.jspf" %>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
  <div>
    <h2 class="page-title mb-1">
      <i class="bi bi-journal-plus text-warning me-2"></i>${menu.id == null ? 'Nouveau menu' : 'Modifier le menu'}
    </h2>
    <p class="text-muted small mb-0">Définissez la formule et cochez les plats qui la composent.</p>
  </div>
  <a href="${ctx}/menus" class="btn btn-outline-secondary rounded-3">
    <i class="bi bi-arrow-left me-1"></i> Retour aux menus
  </a>
</div>

<form:form modelAttribute="menu" action="${ctx}/menus/enregistrer" method="post">
  <form:hidden path="id"/>

  <div class="row g-4">
    <!-- Colonne gauche : infos + sélection des plats -->
    <div class="col-lg-8">
      <div class="card p-4 mb-4">
        <h5 class="fw-bold mb-3">Informations générales</h5>
        <div class="row g-3">
          <div class="col-md-8">
            <label class="filter-label">Nom du menu *</label>
            <form:input path="nom" cssClass="form-control" placeholder="Ex : Menu Express Midi, Formule Duo..." required="required"/>
          </div>
          <div class="col-md-4">
            <label class="filter-label">Prix forfaitaire (DT)</label>
            <form:input path="prix" id="menuPrixInput" type="number" step="0.001" min="0"
                        cssClass="form-control" placeholder="Auto si vide"/>
            <small class="text-muted" style="font-size:0.75rem;">Laissez vide pour utiliser la somme des plats.</small>
          </div>
          <div class="col-12">
            <label class="filter-label">Description</label>
            <form:textarea path="description" rows="2" cssClass="form-control"
                           placeholder="Entrée + Plat principal + Boisson..."/>
          </div>
          <div class="col-12">
            <div class="form-check form-switch">
              <form:checkbox path="actif" cssClass="form-check-input" id="menuActifSwitch"/>
              <label class="form-check-label fw-medium" for="menuActifSwitch">
                Menu actif (visible sur la carte et disponible à la commande)
              </label>
            </div>
          </div>
        </div>
      </div>

      <!-- Sélection multi-plats -->
      <div class="card p-4">
        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
          <div>
            <h5 class="fw-bold mb-0">Plats inclus dans le menu *</h5>
            <small class="text-muted">Cochez un ou plusieurs plats</small>
          </div>
          <div class="input-group" style="max-width: 260px;">
            <span class="input-group-text bg-white border-end-0 text-muted"><i class="bi bi-search"></i></span>
            <input type="text" id="platFilterInput" class="form-control border-start-0 ps-0" placeholder="Filtrer les plats...">
          </div>
        </div>

        <div class="row g-2" id="platsGrid">
          <c:forEach items="${plats}" var="p">
            <c:set var="isChecked" value="${selectedPlatIds.contains(p.id)}"/>
            <div class="col-md-6 plat-card-wrapper" data-search="${p.nom} ${p.categorie}">
              <label class="order-line-row d-flex align-items-start gap-3 w-100 h-100 mb-0" style="cursor:pointer;">
                <input type="checkbox" name="platIds" value="${p.id}"
                       class="form-check-input mt-1 plat-checkbox"
                       data-prix="${p.prix}"
                       data-nom="<c:out value='${p.nom}'/>"
                  ${isChecked ? 'checked' : ''}>
                <div class="flex-grow-1">
                  <div class="d-flex justify-content-between align-items-start gap-2">
                    <span class="fw-semibold text-dark">${p.nom}</span>
                    <span class="price small">
                      <fmt:formatNumber value="${p.prix}" minFractionDigits="3" maxFractionDigits="3"/> DT
                    </span>
                  </div>
                  <div class="d-flex align-items-center gap-2 mt-1">
                    <span class="badge bg-secondary-subtle text-secondary-emphasis rounded-pill" style="font-size:0.7rem;">
                        ${p.categorie}
                    </span>
                    <c:if test="${!p.disponible}">
                      <span class="badge bg-danger-subtle text-danger-emphasis rounded-pill" style="font-size:0.7rem;">
                        Indisponible
                      </span>
                    </c:if>
                  </div>
                </div>
              </label>
            </div>
          </c:forEach>
        </div>

        <c:if test="${empty plats}">
          <div class="text-center text-muted py-4">
            Aucun plat disponible. <a href="${ctx}/plats/nouveau">Ajoutez d'abord des plats</a>.
          </div>
        </c:if>
      </div>
    </div>

    <!-- Colonne droite : Aperçu tarifaire en direct -->
    <div class="col-lg-4">
      <div class="card p-4 position-sticky" style="top: 90px;">
        <h5 class="fw-bold mb-3 pb-3 border-bottom">
          <i class="bi bi-calculator me-2 text-warning"></i>Résumé du menu
        </h5>

        <div id="selectedPlatsList" class="small mb-3">
          <p class="text-muted text-center py-3 mb-0">Aucun plat sélectionné.</p>
        </div>

        <div class="border-top pt-3 mb-4">
          <div class="d-flex justify-content-between small text-muted mb-2">
            <span>Plats sélectionnés</span>
            <strong id="selectedCount" class="text-dark">0</strong>
          </div>
          <div class="d-flex justify-content-between small text-muted mb-2">
            <span>Somme des plats</span>
            <strong id="sumPlats" class="text-dark">0.000 DT</strong>
          </div>
          <div id="savingRow" class="d-none d-flex justify-content-between small text-success fw-semibold mb-2">
            <span>Économie client</span>
            <span id="savingValue">0.000 DT</span>
          </div>
          <div class="d-flex justify-content-between align-items-center pt-2 border-top">
            <span class="fw-bold">Prix affiché</span>
            <span id="finalMenuPrice" class="price fs-4 text-warning-emphasis">0.000 DT</span>
          </div>
        </div>

        <button type="submit" class="btn btn-accent w-100 py-2 mb-2">
          <i class="bi bi-save me-1"></i> Enregistrer le menu
        </button>
        <a href="${ctx}/menus" class="btn btn-light border w-100 rounded-3">Annuler</a>
      </div>
    </div>
  </div>
</form:form>

<script>
  (function () {
    var checkboxes = document.querySelectorAll('.plat-checkbox');
    var prixInput = document.getElementById('menuPrixInput');
    var listEl = document.getElementById('selectedPlatsList');
    var countEl = document.getElementById('selectedCount');
    var sumEl = document.getElementById('sumPlats');
    var finalEl = document.getElementById('finalMenuPrice');
    var savingRow = document.getElementById('savingRow');
    var savingVal = document.getElementById('savingValue');
    var filterInput = document.getElementById('platFilterInput');

    function fmt(v) {
      return Number(v || 0).toFixed(3) + ' DT';
    }

    function refreshSummary() {
      var sum = 0;
      var count = 0;
      var html = '';

      checkboxes.forEach(function (cb) {
        var row = cb.closest('.order-line-row');
        if (cb.checked) {
          row.classList.add('border-warning', 'bg-warning-subtle', 'bg-opacity-25');
          var prix = parseFloat(cb.getAttribute('data-prix')) || 0;
          var nom = cb.getAttribute('data-nom') || '';
          sum += prix;
          count++;
          html += '<div class="d-flex justify-content-between align-items-center mb-2">'
                  + '  <span class="text-truncate pe-2"><i class="bi bi-check2 text-warning me-1"></i>' + nom + '</span>'
                  + '  <span class="fw-semibold text-nowrap">' + fmt(prix) + '</span>'
                  + '</div>';
        } else {
          row.classList.remove('border-warning', 'bg-warning-subtle', 'bg-opacity-25');
        }
      });

      var customPrix = parseFloat(prixInput.value);
      var effective = (!isNaN(customPrix) && customPrix > 0) ? customPrix : sum;
      var saving = (!isNaN(customPrix) && customPrix > 0 && customPrix < sum) ? (sum - customPrix) : 0;

      listEl.innerHTML = html || '<p class="text-muted text-center py-3 mb-0">Aucun plat sélectionné.</p>';
      countEl.textContent = count;
      sumEl.textContent = fmt(sum);
      finalEl.textContent = fmt(effective);

      if (saving > 0) {
        savingRow.classList.remove('d-none');
        savingVal.textContent = '-' + fmt(saving);
      } else {
        savingRow.classList.add('d-none');
      }
    }

    checkboxes.forEach(function (cb) { cb.addEventListener('change', refreshSummary); });
    prixInput.addEventListener('input', refreshSummary);

    filterInput.addEventListener('input', function () {
      var q = filterInput.value.trim().toLowerCase();
      document.querySelectorAll('.plat-card-wrapper').forEach(function (card) {
        var text = (card.getAttribute('data-search') || '').toLowerCase();
        card.style.display = text.indexOf(q) !== -1 ? '' : 'none';
      });
    });

    refreshSummary();
  })();
</script>

<%@ include file="../layout/footer.jspf" %>