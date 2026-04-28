<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page="/vues/commun.jsp" />
<main>
    <div class="page-header">
        <div class="page-header-inner">
            <div class="page-title-group"><h1><i class="las la-building"></i> Ajouter une caserne</h1></div>
            <a href="${pageContext.request.contextPath}/ServletCaserne/lister" class="btn btn-secondary"><i class="las la-arrow-left"></i> Retour</a>
        </div>
    </div>
    <div class="page-content">
        <div class="form-card" style="max-width:600px;">
            <form method="post" action="${pageContext.request.contextPath}/ServletCaserne/ajouter">
                <div class="form-grid">
                    <div class="form-group full">
                        <label><i class="las la-tag"></i> Nom *</label>
                        <input type="text" name="nom" required placeholder="ex: CS Caen-Centre, CS Bayeux...">
                    </div>
                    <div class="form-group full">
                        <label><i class="las la-road"></i> Rue</label>
                        <input type="text" name="rue" placeholder="ex: 12 rue de la Paix">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-map-pin"></i> Code postal</label>
                        <input type="text" name="copos" maxlength="5" placeholder="ex: 14000">
                    </div>
                    <div class="form-group">
                        <label><i class="las la-city"></i> Ville</label>
                        <input type="text" name="ville" placeholder="ex: Caen">
                    </div>
                </div>
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/ServletCaserne/lister" class="btn btn-secondary">Annuler</a>
                    <button type="submit" class="btn btn-primary"><i class="las la-save"></i> Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</main>
</body></html>
