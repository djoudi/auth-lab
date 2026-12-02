# GESTOCK — Authentication Lab
Laravel 13 / Blade / PostgreSQL. Sans Livewire, Fortify ni Spatie.

## Installation
Prérequis : PHP compatible Laravel 13, Composer, extensions PDO et pdo_pgsql (ou pdo_sqlite).
Linux/WSL : `bash install.sh gestock-auth`.
Windows PowerShell : `./install.ps1 -Target gestock-auth`.
Le script crée un nouveau projet Laravel et copie les fichiers pédagogiques. Aucun dossier existant n'est écrasé.

## Base de données
Créer une base PostgreSQL `auth_demo` et un utilisateur dédié. Dans gestock-auth/.env :
```env
DB_CONNECTION=pgsql
DB_HOST=127.0.0.1
DB_PORT=5432
DB_DATABASE=auth_demo
DB_USERNAME=auth_user
DB_PASSWORD=VOTRE_MOT_DE_PASSE
SESSION_DRIVER=database
```
Alternative : conserver SQLite du projet Laravel initial.
```bash
cd gestock-auth
php artisan migrate
php artisan serve
```
Ouvrir http://127.0.0.1:8000/register. Créer un compte, se connecter, puis se déconnecter.

## Parcours pédagogique
1. config/auth.php : guard web (session), provider users (Eloquent).
2. Migration users et modèle User : identifiant, email, hash.
3. routes/web.php : GET affiche, POST traite, guest/auth protègent.
4. AuthController : validation, Hash::make, Auth::attempt, regeneration de session.
5. Blade : @csrf, erreurs, Auth::user, Auth::id.
6. Logout : Auth::logout, invalidate, regenerateToken.
7. Navigateur F12 : observer les cookies sans copier leurs valeurs.

## Tests
Utiliser une base de test dédiée, jamais la base de production. Configurer phpunit.xml pour SQLite en mémoire (DB_CONNECTION=sqlite, DB_DATABASE=:memory:) avec pdo_sqlite, ou une base PostgreSQL de test dédiée.
`php artisan test --filter=AuthLabTest`
Cas : visiteur, inscription/hash, connexion/déconnexion, mot de passe incorrect.

## Limites
Inscription publique uniquement pour le laboratoire. Pas de vérification email, réinitialisation de mot de passe, MFA ni RBAC. Limitation simple des requêtes de connexion. Ne pas déployer en production tel quel.
