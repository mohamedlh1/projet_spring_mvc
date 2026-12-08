<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ include file="../layout/header.jspf" %>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
  <div>
    <nav aria-label="breadcrumb">
      <ol class="breadcrumb small mb-1">
        <li class="breadcrumb-item"><a href="${ctx}/clients" class="text-decoration-none text-muted">Clients</a></li>
        <li class="breadcrumb-item active fw-semibold">${client.id == null ? 'Nouveau client' : 'Modification'}</li>
      </ol>
    </nav>
    <h2 class="page-title mb-0">
      <i class="bi bi-person-plus text-warning me-2"></i>${client.id == null ? 'Nouveau client' : 'Modifier le client'}
    </h2>
  </div>
  <a href="${ctx}/clients" class="btn btn-outline-secondary rounded-3">
    <i class="bi bi-arrow-left me-1"></i> Retour à la liste
  </a>
</div>

<form:form modelAttribute="client" action="${ctx}/clients/enregistrer" method="post">
  <form:hidden path="id"/>

  <div class="row g-4">
    <!-- Colonne gauche : Formulaire -->
    <div class="col-lg-8">
      <div class="card p-4">
        <h5 class="fw-bold mb-1">Informations personnelles</h5>
        <p class="text-muted small mb-4">Renseignez l'identité et les coordonnées de livraison du client.</p>

        <div class="row g-3">
          <div class="col-md-6">
            <label class="filter-label">Prénom *</label>
            <div class="input-group">
              <span class="input-group-text bg-white text-muted"><i class="bi bi-person"></i></span>
              <form:input path="prenom" id="inputPrenom" cssClass="form-control" placeholder="Ex : Mohamed" required="required"/>
            </div>
          </div>

          <div class="col-md-6">
            <label class="filter-label">Nom *</label>
            <div class="input-group">
              <span class="input-group-text bg-white text-muted"><i class="bi bi-person-badge"></i></span>
              <form:input path="nom" id="inputNom" cssClass="form-control" placeholder="Ex : Ben Ali" required="required"/>
            </div>
          </div>

          <div class="col-md-6">
            <label class="filter-label">Téléphone</label>
            <div class="input-group">
              <span class="input-group-text bg-white text-muted"><i class="bi bi-telephone"></i></span>
              <form:input path="telephone" id="inputTel" cssClass="form-control" placeholder="Ex : +216 20 000 000"/>
            </div>
          </div>

          <div class="col-md-6">
            <label class="filter-label">Email</label>
            <div class="input-group">
              <span class="input-group-text bg-white text-muted"><i class="bi bi-envelope"></i></span>
              <form:input path="email" id="inputEmail" type="email" cssClass="form-control" placeholder="client@exemple.tn"/>
            </div>
          </div>

          <div class="col-12">
            <label class="filter-label">Adresse</label>
            <div class="input-group">
              <span class="input-group-text bg-white text-muted"><i class="bi bi-geo-alt"></i></span>
              <form:input path="adresse" id="inputAdresse" cssClass="form-control" placeholder="Rue, quartier, ville..."/>
            </div>
          </div>
        </div>

        <div class="d-flex flex-wrap gap-2 mt-4 pt-3 border-top">
          <button type="submit" class="btn btn-accent px-4">
            <i class="bi bi-check2-circle me-1"></i> Enregistrer
          </button>
          <a href="${ctx}/clients" class="btn btn-light border rounded-3 px-4">Annuler</a>
        </div>
      </div>
    </div>

    <!-- Colonne droite : Aperçu fiche client -->
    <div class="col-lg-4">
      <div class="card p-4 position-sticky" style="top: 90px;">
        <div class="filter-label mb-3">Aperçu de la fiche</div>
        <div class="d-flex align-items-center gap-3 mb-3 pb-3 border-bottom">
          <div class="avatar-circle" style="width:48px;height:48px;font-size:1.1rem;" id="previewInitials">
            <i class="bi bi-person-fill"></i>
          </div>
          <div class="overflow-hidden">
            <div class="fw-bold text-dark text-truncate" id="previewName">Nouveau client</div>
            <small class="text-muted">Client RestaurantManager</small>
          </div>
        </div>

        <div class="small d-flex flex-column gap-2 text-muted">
          <div><i class="bi bi-telephone text-warning me-2"></i><span id="previewTel">Téléphone non renseigné</span></div>
          <div><i class="bi bi-envelope text-warning me-2"></i><span id="previewEmail">Email non renseigné</span></div>
          <div><i class="bi bi-geo-alt text-warning me-2"></i><span id="previewAdresse">Adresse non renseignée</span></div>
        </div>
      </div>
    </div>
  </div>
</form:form>

<script>
  (function () {
    var fPrenom = document.getElementById('inputPrenom');
    var fNom = document.getElementById('inputNom');
    var fTel = document.getElementById('inputTel');
    var fEmail = document.getElementById('inputEmail');
    var fAdresse = document.getElementById('inputAdresse');

    var pName = document.getElementById('previewName');
    var pInitials = document.getElementById('previewInitials');
    var pTel = document.getElementById('previewTel');
    var pEmail = document.getElementById('previewEmail');
    var pAdresse = document.getElementById('previewAdresse');

    function syncPreview() {
      var prenom = (fPrenom.value || '').trim();
      var nom = (fNom.value || '').trim();
      var full = (prenom + ' ' + nom).trim();

      pName.textContent = full || 'Nouveau client';
      if (prenom || nom) {
        pInitials.textContent = ((prenom.charAt(0) || '') + (nom.charAt(0) || '')).toUpperCase();
      } else {
        pInitials.innerHTML = '<i class="bi bi-person-fill"></i>';
      }

      pTel.textContent = (fTel.value || '').trim() || 'Téléphone non renseigné';
      pEmail.textContent = (fEmail.value || '').trim() || 'Email non renseigné';
      pAdresse.textContent = (fAdresse.value || '').trim() || 'Adresse non renseignée';
    }

    [fPrenom, fNom, fTel, fEmail, fAdresse].forEach(function (el) {
      el.addEventListener('input', syncPreview);
    });
    syncPreview();
  })();
</script>

<%@ include file="../layout/footer.jspf" %>