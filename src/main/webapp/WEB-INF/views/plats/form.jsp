<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ include file="../layout/header.jspf" %>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
  <div>
    <nav aria-label="breadcrumb">
      <ol class="breadcrumb small mb-1">
        <li class="breadcrumb-item"><a href="${ctx}/plats" class="text-decoration-none text-muted">Plats</a></li>
        <li class="breadcrumb-item active fw-semibold">${plat.id == null ? 'Nouveau plat' : 'Modification'}</li>
      </ol>
    </nav>
    <h2 class="page-title mb-0">
      <i class="bi bi-cup-hot text-warning me-2"></i>${plat.id == null ? 'Nouveau plat' : 'Modifier le plat'}
    </h2>
  </div>
  <a href="${ctx}/plats" class="btn btn-outline-secondary rounded-3">
    <i class="bi bi-arrow-left me-1"></i> Retour aux plats
  </a>
</div>

<form:form modelAttribute="plat" action="${ctx}/plats/enregistrer" method="post">
  <form:hidden path="id"/>

  <div class="row g-4">
    <!-- Colonne gauche : Formulaire -->
    <div class="col-lg-8">
      <div class="card p-4">
        <h5 class="fw-bold mb-1">Détails du plat</h5>
        <p class="text-muted small mb-4">Définissez le libellé, la catégorie, le tarif et la disponibilité en cuisine.</p>

        <div class="row g-3">
          <div class="col-md-6">
            <label class="filter-label">Nom du plat *</label>
            <form:input path="nom" id="platNomInput" cssClass="form-control"
                        placeholder="Ex : Couscous Royal, Escalope Grillée..." required="required"/>
          </div>

          <div class="col-md-3">
            <label class="filter-label">Catégorie</label>
            <form:input path="categorie" id="platCatInput" list="categoriesSuggestions" cssClass="form-control"
                        placeholder="Entrée, Plat..."/>
            <datalist id="categoriesSuggestions">
              <option value="Entrée"/>
              <option value="Plat principal"/>
              <option value="Grillades"/>
              <option value="Pizzas"/>
              <option value="Pâtes"/>
              <option value="Sandwichs"/>
              <option value="Dessert"/>
              <option value="Boisson"/>
            </datalist>
          </div>

          <div class="col-md-3">
            <label class="filter-label">Prix (DT) *</label>
            <div class="input-group">
              <form:input path="prix" id="platPrixInput" type="number" step="0.001" min="0"
                          cssClass="form-control" required="required"/>
              <span class="input-group-text bg-white text-muted fw-semibold">DT</span>
            </div>
          </div>

          <div class="col-12">
            <label class="filter-label">Description</label>
            <form:textarea path="description" id="platDescInput" rows="3" cssClass="form-control"
                           placeholder="Ingrédients principaux, accompagnement, allergènes..."/>
          </div>

          <div class="col-12">
            <div class="order-line-row d-flex justify-content-between align-items-center">
              <div>
                <div class="fw-semibold text-dark small">Disponibilité sur la carte</div>
                <small class="text-muted">Désactivez temporairement ce plat s'il est en rupture de stock.</small>
              </div>
              <div class="form-check form-switch m-0">
                <form:checkbox path="disponible" id="platDispoSwitch" cssClass="form-check-input" style="width:3rem;height:1.5rem;"/>
              </div>
            </div>
          </div>
        </div>

        <div class="d-flex flex-wrap gap-2 mt-4 pt-3 border-top">
          <button type="submit" class="btn btn-accent px-4">
            <i class="bi bi-check2-circle me-1"></i> Enregistrer
          </button>
          <a href="${ctx}/plats" class="btn btn-light border rounded-3 px-4">Annuler</a>
        </div>
      </div>
    </div>

    <!-- Colonne droite : Aperçu sur la carte -->
    <div class="col-lg-4">
      <div class="card p-4 position-sticky" style="top: 90px;">
        <div class="filter-label mb-3">Aperçu sur la carte</div>

        <div class="p-3 rounded-3 border bg-light bg-opacity-50">
          <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
            <div>
              <span id="previewCat" class="badge bg-secondary-subtle text-secondary-emphasis rounded-pill mb-1">Catégorie</span>
              <h5 id="previewNom" class="fw-bold mb-0 text-dark">Nom du plat</h5>
            </div>
            <span id="previewPrix" class="price fs-5 text-warning-emphasis">0.000 DT</span>
          </div>

          <p id="previewDesc" class="text-muted small mb-3">
            La description de votre plat apparaîtra ici sur la carte du restaurant.
          </p>

          <div class="pt-2 border-top d-flex justify-content-between align-items-center">
            <span class="small text-muted">Statut</span>
            <span id="previewDispo" class="badge rounded-pill bg-success-subtle text-success-emphasis">
              <i class="bi bi-check-circle-fill me-1"></i>Disponible
            </span>
          </div>
        </div>
      </div>
    </div>
  </div>
</form:form>

<script>
  (function () {
    var fNom = document.getElementById('platNomInput');
    var fCat = document.getElementById('platCatInput');
    var fPrix = document.getElementById('platPrixInput');
    var fDesc = document.getElementById('platDescInput');
    var fDispo = document.getElementById('platDispoSwitch');

    var pNom = document.getElementById('previewNom');
    var pCat = document.getElementById('previewCat');
    var pPrix = document.getElementById('previewPrix');
    var pDesc = document.getElementById('previewDesc');
    var pDispo = document.getElementById('previewDispo');

    function syncPlatPreview() {
      pNom.textContent = (fNom.value || '').trim() || 'Nom du plat';
      pCat.textContent = (fCat.value || '').trim() || 'Catégorie';

      var val = parseFloat(fPrix.value);
      pPrix.textContent = (isNaN(val) ? 0 : val).toFixed(3) + ' DT';

      pDesc.textContent = (fDesc.value || '').trim() || 'La description de votre plat apparaîtra ici sur la carte du restaurant.';

      if (fDispo.checked) {
        pDispo.className = 'badge rounded-pill bg-success-subtle text-success-emphasis';
        pDispo.innerHTML = '<i class="bi bi-check-circle-fill me-1"></i>Disponible';
      } else {
        pDispo.className = 'badge rounded-pill bg-danger-subtle text-danger-emphasis';
        pDispo.innerHTML = '<i class="bi bi-slash-circle-fill me-1"></i>Indisponible';
      }
    }

    [fNom, fCat, fPrix, fDesc].forEach(function (el) { el.addEventListener('input', syncPlatPreview); });
    fDispo.addEventListener('change', syncPlatPreview);
    syncPlatPreview();
  })();
</script>

<%@ include file="../layout/footer.jspf" %>