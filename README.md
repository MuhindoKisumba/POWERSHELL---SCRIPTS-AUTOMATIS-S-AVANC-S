# PowerShell – Scripts Automatisés Avancés

## Description

Ce projet est une collection de **30 scripts PowerShell d'automatisation** destinés à simplifier les tâches d'administration système sous Windows. Il couvre plusieurs domaines essentiels tels que la maintenance préventive, la supervision des ressources, les sauvegardes, la sécurité, les audits, la génération de rapports et la gestion des services. :contentReference[oaicite:0]{index=0}

Les scripts sont conçus pour être facilement adaptables aux environnements professionnels, qu'il s'agisse de postes de travail, de serveurs ou d'infrastructures d'entreprise.

---

# Objectifs

- Automatiser les tâches d'administration Windows.
- Réduire les interventions manuelles.
- Centraliser les opérations de maintenance.
- Générer automatiquement des rapports techniques.
- Améliorer la supervision des ressources système.
- Faciliter les audits informatiques.
- Optimiser la sécurité des postes et serveurs.
- Fournir une base solide pour les administrateurs système et les ingénieurs DevOps.

---

# Fonctionnalités

Le projet comprend notamment :

- Journalisation automatique des opérations (Logging)
- Sauvegarde automatique avec horodatage
- Nettoyage des fichiers temporaires
- Suppression des anciens fichiers journaux
- Vérification et redémarrage automatique des services Windows
- Inventaire des processus
- Inventaire des services
- Inventaire des utilisateurs locaux
- Inventaire des groupes locaux
- Inventaire des volumes de stockage
- Surveillance de l'espace disque
- Test automatique de la connectivité réseau
- Export de la configuration réseau
- Export des connexions TCP actives
- Export des journaux système
- Export des journaux de sécurité
- Inventaire des logiciels installés
- Génération d'un rapport HTML
- Compression automatique des rapports
- Archivage mensuel
- Surveillance de l'utilisation CPU
- Détection des dossiers vides
- Détection des fichiers volumineux
- Surveillance de la mémoire RAM
- Vérification des mises à jour Windows (optionnelle)
- Création d'un point de restauration (optionnelle)
- Arrêt automatique des processus consommant trop de mémoire
- Inventaire des tâches planifiées
- Journal de fin d'exécution
- Affichage d'un résumé de maintenance réussie. :contentReference[oaicite:1]{index=1}

---

# Compétences abordées

- Administration Windows
- Automatisation PowerShell
- Gestion des fichiers
- Gestion des services Windows
- Administration des utilisateurs
- Administration réseau
- Surveillance système
- Maintenance informatique
- Reporting
- Audit informatique
- Optimisation des performances
- Sécurité Windows
- Gestion des journaux système

---

# Technologies utilisées

- PowerShell 5.1+
- Windows 10
- Windows 11
- Windows Server 2016
- Windows Server 2019
- Windows Server 2022

---

# Prérequis

- Exécuter PowerShell en tant qu'administrateur.
- Autoriser l'exécution des scripts si nécessaire :

```powershell
Set-ExecutionPolicy RemoteSigned
```

ou

```powershell
Set-ExecutionPolicy Bypass -Scope Process
```

---

# Structure générale

Le script est organisé en plusieurs modules indépendants :

1. Journalisation
2. Sauvegarde
3. Nettoyage
4. Maintenance
5. Inventaire
6. Surveillance
7. Réseau
8. Sécurité
9. Rapports
10. Archivage

Cette organisation facilite la personnalisation ou l'intégration de nouvelles fonctionnalités.

---

# Rapports générés

Le projet produit automatiquement différents rapports, notamment :

- Processus.csv
- Services.csv
- Utilisateurs.csv
- Groupes.csv
- Volumes.csv
- TCP.csv
- Event_System.csv
- Security.csv
- Logiciels.csv
- Rapport_Systeme.html
- Configuration_Reseau.txt
- GrosFichiers.csv
- DossiersVides.csv
- TachesPlanifiees.csv

Ces fichiers facilitent les audits, la supervision et la documentation des systèmes.

---

# Cas d'utilisation

Ces scripts peuvent être utilisés pour :

- Maintenance quotidienne d'un poste Windows
- Administration de serveurs
- Audit de sécurité
- Inventaire informatique
- Supervision des performances
- Préparation d'un audit ISO
- Maintenance préventive
- Support informatique
- Administration réseau
- Centre de services (Help Desk)
- Laboratoires de cybersécurité
- Environnements de test
- Automatisation DevOps

---

# Personnalisation

Les chemins, services, seuils d'alerte, dossiers de sauvegarde et paramètres réseau peuvent être modifiés afin d'adapter facilement les scripts à votre environnement.

---

# Bonnes pratiques

- Tester les scripts dans un environnement de préproduction.
- Exécuter les scripts avec les privilèges appropriés.
- Sauvegarder les données avant toute opération critique.
- Ajouter des blocs `Try/Catch` pour améliorer la gestion des erreurs.
- Utiliser la journalisation pour faciliter le dépannage.
- Planifier les scripts avec le Planificateur de tâches Windows.
- Adapter les seuils de surveillance selon les ressources de vos serveurs.

---

# Public concerné

Ce projet est destiné à :

- Administrateurs systèmes Windows
- Administrateurs réseaux
- Techniciens support
- Analystes SOC
- Auditeurs informatiques
- Consultants IT
- Étudiants en informatique
- Ingénieurs systèmes
- Administrateurs DevOps
- Professionnels de la cybersécurité

---

# Points forts

- Code entièrement commenté
- Scripts indépendants et modulaires
- Automatisation de nombreuses tâches d'administration
- Rapports exploitables au format CSV, TXT et HTML
- Maintenance préventive centralisée
- Compatible avec les principales versions de Windows
- Facilement extensible et personnalisable
- Idéal pour les environnements professionnels, les laboratoires et la formation

---

# Conclusion

Cette collection de scripts PowerShell constitue une base complète pour automatiser l'administration et la maintenance des systèmes Windows. Elle permet de gagner du temps, de standardiser les opérations récurrentes et de produire des rapports utiles pour la supervision, l'audit et la sécurité des infrastructures informatiques. Les scripts peuvent être utilisés tels quels ou servir de fondation pour développer des solutions d'automatisation plus avancées adaptées aux besoins spécifiques d'une organisation. :contentReference[oaicite:2]{index=2}

---
**Auteur :** MUHINDO KISUMBA Abdiel  
**Langage :** PowerShell  
**Catégorie :** Administration Système • Automatisation • Maintenance • Réseau • Sécurité • Audit
