# Projet PAM — Module pam_faillock

Partie réalisée par Mohammed : protection des connexions sur Ubuntu 24.04 dans VirtualBox.

## Objectif
Limiter les tentatives d'authentification échouées avec `pam_faillock`, vérifier le verrouillage temporaire et documenter les mécanismes de récupération.

## Structure
- `config/faillock.conf.example` : paramètres d'exemple.
- `config/common-auth-pam_faillock.example` : fragment PAM illustratif à adapter à la pile existante.
- `docs/Rapport_Mohammed_pam_faillock.docx` : rapport avec captures intégrées.
- `docs/RESULTATS_TESTS.md` : synthèse des tests et de leurs limites.
- `captures/` : captures terminal extraites du rapport d'origine.

## Politique observée
La capture de la machine montre `deny = 3`, `fail_interval = 900` et `unlock_time = 600` (10 minutes). Cette valeur est conservée dans les exemples afin de refléter les preuves collectées.

## Commandes de vérification
```bash
sudo faillock --user testpam
sudo faillock --user testpam --reset
grep -n 'pam_faillock' /etc/pam.d/common-auth
```

## Précautions
- Ne pas copier le fragment `common-auth` sans l'adapter à la configuration PAM de la machine destinataire.
- Sauvegarder les fichiers PAM avant toute modification.
- Effectuer les tests avec un compte non privilégié dédié, jamais avec le compte administrateur.
- Ne jamais publier de mots de passe, de clés privées, de fichiers de VM (`.vdi`, `.vbox`) ou de sauvegardes PAM réelles.
