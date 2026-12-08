<%@ include file="../layout/header.jspf" %>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
  <div>
    <h2 class="page-title mb-1">
      <i class="bi bi-cart-plus text-warning me-2"></i>Nouvelle commande
    </h2>
    <p class="text-muted small mb-0">Choisissez un client puis ajoutez des plats individuels et/ou des menus composés.</p>
  </div>
  <a href="${ctx}/commandes" class="btn btn-outline-secondary rounded-3">
    <i class="bi bi-arrow-left me-1"></i> Retour à la liste
  </a>
</div>

<form id="commandeForm" action="${ctx}/commandes/enregistrer" method="post">
  <div class="row g-4">
    <!-- Colonne gauche -->
    <div class="col-lg-8">
      <!-- Étape 1 : Client -->
      <div class="card p-4 mb-4">
        <div class="d-flex align-items-center mb-3">
          <span class="badge bg-dark rounded-circle me-2" style="width:26px;height:26px;line-height:18px;">1</span>
          <h5 class="fw-bold mb-0">Informations du client</h5>
        </div>
        <label class="filter-label">Client *</label>
        <select name="clientId" class="form-select form-select-lg" required>
          <option value="">-- Sélectionner un client --</option>
          <c:forEach items="${clients}" var="c">
            <option value="${c.id}">
                ${c.nomComplet}<c:if test="${not empty c.telephone}"> — ${c.telephone}</c:if>
            </option>
          </c:forEach>
        </select>
      </div>

      <!-- Étape 2 : Lignes de commande (Plat ou Menu) -->
      <div class="card p-4">
        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
          <div class="d-flex align-items-center">
            <span class="badge bg-dark rounded-circle me-2" style="width:26px;height:26px;line-height:18px;">2</span>
            <h5 class="fw-bold mb-0">Articles de la commande</h5>
          </div>
          <div class="d-flex gap-2">
            <button type="button" id="btnAddPlat" class="btn btn-sm btn-outline-dark rounded-3 fw-semibold">
              <i class="bi bi-cup-hot me-1"></i> + Plat
            </button>
            <button type="button" id="btnAddMenu" class="btn btn-sm btn-outline-warning text-dark rounded-3 fw-semibold">
              <i class="bi bi-journal-richtext me-1"></i> + Menu
            </button>
          </div>
        </div>

        <div id="linesContainer" class="d-flex flex-column gap-3">
          <!-- Première ligne (initialisée en MENU si menuId est présent, sinon PLAT) -->
          <c:set var="initMenu" value="${not empty menuId}"/>
          <div class="order-line-row">
            <div class="row g-2 align-items-end">
              <div class="col-md-3">
                <label class="filter-label">Type</label>
                <select name="itemTypes" class="form-select type-select fw-semibold">
                  <option value="PLAT" ${!initMenu ? 'selected' : ''}>Plat</option>
                  <option value="MENU" ${initMenu ? 'selected' : ''}>Menu</option>
                </select>
              </div>

              <div class="col-md-4">
                <label class="filter-label item-label">${initMenu ? 'Menu composé' : 'Plat'}</label>
                <select name="itemIds" class="form-select item-select" required
                        data-init-plat="${platId}" data-init-menu="${menuId}">
                </select>
              </div>

              <div class="col-6 col-md-2">
                <label class="filter-label">Quantité</label>
                <div class="input-group qty-group">
                  <button type="button" class="btn btn-sm btn-qty-minus px-2"><i class="bi bi-dash"></i></button>
                  <input type="number" name="quantites" min="1" value="1"
                         class="form-control text-center fw-semibold px-1 qty-input" required>
                  <button type="button" class="btn btn-sm btn-qty-plus px-2"><i class="bi bi-plus"></i></button>
                </div>
              </div>

              <div class="col-4 col-md-2 text-end">
                <label class="filter-label d-block">Sous-total</label>
                <div class="price py-2 line-subtotal">0.000 DT</div>
              </div>

              <div class="col-2 col-md-1 text-end">
                <button type="button" class="btn btn-sm btn-outline-danger rounded-3 btn-remove-line mb-1" title="Retirer">
                  <i class="bi bi-trash"></i>
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Colonne droite : Récapitulatif -->
    <div class="col-lg-4">
      <div class="card p-4 position-sticky" style="top: 90px;">
        <h5 class="fw-bold mb-3 pb-3 border-bottom">
          <i class="bi bi-receipt me-2 text-warning"></i>Récapitulatif
        </h5>

        <div id="summaryItems" class="mb-3 small">
          <p class="text-muted text-center py-3 mb-0">Sélectionnez un plat ou un menu pour voir le résumé.</p>
        </div>

        <div class="border-top pt-3 mb-4">
          <div class="d-flex justify-content-between text-muted small mb-2">
            <span>Quantité totale</span>
            <strong id="summaryCount" class="text-dark">0</strong>
          </div>
          <div class="d-flex justify-content-between align-items-center mt-2">
            <span class="fw-bold fs-6">Total à payer</span>
            <span id="summaryTotal" class="price fs-4 text-warning-emphasis">0.000 DT</span>
          </div>
        </div>

        <button type="submit" class="btn btn-accent w-100 py-2 fs-6 mb-2">
          <i class="bi bi-check2-circle me-1"></i> Valider la commande
        </button>
        <a href="${ctx}/commandes" class="btn btn-light border w-100 rounded-3">Annuler</a>
      </div>
    </div>
  </div>
</form>

<!-- Sources d'options cachées pour PLAT et MENU -->
<template id="platOptionsTpl">
  <option value="" data-prix="0">-- Choisir un plat --</option>
  <c:forEach items="${plats}" var="p">
    <option value="${p.id}" data-prix="${p.prix}" data-nom="<c:out value='${p.nom}'/>">
        ${p.nom} (${p.categorie}) — <fmt:formatNumber value="${p.prix}" minFractionDigits="3" maxFractionDigits="3"/> DT
    </option>
  </c:forEach>
</template>

<template id="menuOptionsTpl">
  <option value="" data-prix="0">-- Choisir un menu --</option>
  <c:forEach items="${menus}" var="m">
    <option value="${m.id}" data-prix="${m.prixEffectif}" data-nom="<c:out value='${m.nom}'/>">
        ${m.nom} (${m.nombrePlats} plats) — <fmt:formatNumber value="${m.prixEffectif}" minFractionDigits="3" maxFractionDigits="3"/> DT
    </option>
  </c:forEach>
</template>

<template id="lineTemplate">
  <div class="order-line-row">
    <div class="row g-2 align-items-end">
      <div class="col-md-3">
        <label class="filter-label">Type</label>
        <select name="itemTypes" class="form-select type-select fw-semibold">
          <option value="PLAT">Plat</option>
          <option value="MENU">Menu</option>
        </select>
      </div>
      <div class="col-md-4">
        <label class="filter-label item-label">Plat</label>
        <select name="itemIds" class="form-select item-select" required></select>
      </div>
      <div class="col-6 col-md-2">
        <label class="filter-label">Quantité</label>
        <div class="input-group qty-group">
          <button type="button" class="btn btn-sm btn-qty-minus px-2"><i class="bi bi-dash"></i></button>
          <input type="number" name="quantites" min="1" value="1"
                 class="form-control text-center fw-semibold px-1 qty-input" required>
          <button type="button" class="btn btn-sm btn-qty-plus px-2"><i class="bi bi-plus"></i></button>
        </div>
      </div>
      <div class="col-4 col-md-2 text-end">
        <label class="filter-label d-block">Sous-total</label>
        <div class="price py-2 line-subtotal">0.000 DT</div>
      </div>
      <div class="col-2 col-md-1 text-end">
        <button type="button" class="btn btn-sm btn-outline-danger rounded-3 btn-remove-line mb-1" title="Retirer">
          <i class="bi bi-trash"></i>
        </button>
      </div>
    </div>
  </div>
</template>

<script>
  (function () {
    var container = document.getElementById('linesContainer');
    var lineTpl = document.getElementById('lineTemplate');
    var platOptsHtml = document.getElementById('platOptionsTpl').innerHTML;
    var menuOptsHtml = document.getElementById('menuOptionsTpl').innerHTML;
    var summaryItems = document.getElementById('summaryItems');
    var summaryCount = document.getElementById('summaryCount');
    var summaryTotal = document.getElementById('summaryTotal');

    function formatDT(val) {
      return Number(val || 0).toFixed(3) + ' DT';
    }

    function populateRowOptions(row, type, preselectId) {
      var itemSelect = row.querySelector('.item-select');
      var label = row.querySelector('.item-label');

      if (type === 'MENU') {
        itemSelect.innerHTML = menuOptsHtml;
        label.textContent = 'Menu composé';
      } else {
        itemSelect.innerHTML = platOptsHtml;
        label.textContent = 'Plat';
      }

      if (preselectId) {
        itemSelect.value = String(preselectId);
      }
    }

    function updateTotals() {
      var rows = container.querySelectorAll('.order-line-row');
      var grandTotal = 0;
      var totalQty = 0;
      var html = '';

      rows.forEach(function (row) {
        var type = row.querySelector('.type-select').value;
        var select = row.querySelector('.item-select');
        var qtyInput = row.querySelector('.qty-input');
        var subtotalEl = row.querySelector('.line-subtotal');
        var removeBtn = row.querySelector('.btn-remove-line');

        var option = select.options[select.selectedIndex];
        var prix = parseFloat(option ? option.getAttribute('data-prix') : '0') || 0;
        var nom = option ? option.getAttribute('data-nom') : '';
        var qty = Math.max(1, parseInt(qtyInput.value, 10) || 1);

        var sousTotal = select.value ? (prix * qty) : 0;
        subtotalEl.textContent = formatDT(sousTotal);

        if (select.value) {
          grandTotal += sousTotal;
          totalQty += qty;
          var badge = (type === 'MENU')
                  ? '<span class="badge bg-warning text-dark rounded-pill me-1">MENU</span>'
                  : '<span class="badge bg-dark rounded-pill me-1">PLAT</span>';

          html += '<div class="d-flex justify-content-between align-items-center mb-2">'
                  + '  <span class="text-truncate pe-2">' + badge + qty + '× ' + nom + '</span>'
                  + '  <span class="fw-semibold text-nowrap">' + formatDT(sousTotal) + '</span>'
                  + '</div>';
        }

        removeBtn.disabled = (rows.length === 1);
      });

      summaryItems.innerHTML = html || '<p class="text-muted text-center py-3 mb-0">Sélectionnez un plat ou un menu pour voir le résumé.</p>';
      summaryCount.textContent = totalQty;
      summaryTotal.textContent = formatDT(grandTotal);
    }

    function addLine(defaultType) {
      var fragment = lineTpl.content.cloneNode(true);
      container.appendChild(fragment);
      var newRow = container.lastElementChild;
      newRow.querySelector('.type-select').value = defaultType;
      populateRowOptions(newRow, defaultType, null);
      updateTotals();
    }

    // Initialisation de la première ligne
    var firstRow = container.querySelector('.order-line-row');
    var initType = firstRow.querySelector('.type-select').value;
    var firstSelect = firstRow.querySelector('.item-select');
    var preselect = (initType === 'MENU')
            ? firstSelect.getAttribute('data-init-menu')
            : firstSelect.getAttribute('data-init-plat');
    populateRowOptions(firstRow, initType, preselect);
    updateTotals();

    document.getElementById('btnAddPlat').addEventListener('click', function () { addLine('PLAT'); });
    document.getElementById('btnAddMenu').addEventListener('click', function () { addLine('MENU'); });

    container.addEventListener('change', function (e) {
      if (e.target.classList.contains('type-select')) {
        var row = e.target.closest('.order-line-row');
        populateRowOptions(row, e.target.value, null);
        updateTotals();
      } else if (e.target.classList.contains('item-select') || e.target.classList.contains('qty-input')) {
        updateTotals();
      }
    });

    container.addEventListener('input', function (e) {
      if (e.target.classList.contains('qty-input')) {
        updateTotals();
      }
    });

    container.addEventListener('click', function (e) {
      var removeBtn = e.target.closest('.btn-remove-line');
      if (removeBtn && container.querySelectorAll('.order-line-row').length > 1) {
        removeBtn.closest('.order-line-row').remove();
        updateTotals();
        return;
      }

      var minusBtn = e.target.closest('.btn-qty-minus');
      if (minusBtn) {
        var input = minusBtn.parentElement.querySelector('.qty-input');
        input.value = Math.max(1, (parseInt(input.value, 10) || 1) - 1);
        updateTotals();
        return;
      }

      var plusBtn = e.target.closest('.btn-qty-plus');
      if (plusBtn) {
        var inputPlus = plusBtn.parentElement.querySelector('.qty-input');
        inputPlus.value = (parseInt(inputPlus.value, 10) || 0) + 1;
        updateTotals();
      }
    });
  })();
</script>

<%@ include file="../layout/footer.jspf" %>