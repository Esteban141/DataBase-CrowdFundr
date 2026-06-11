import os
import sys
from getpass import getpass
import psycopg2

# Code couleurs pour le terminal
BLUE = "\033[94m"
GREEN = "\033[92m"
YELLOW = "\033[93m"
RED = "\033[91m"
CYAN = "\033[96m"
BOLD = "\033[1m"
UNDERLINE = "\033[4m"
RESET = "\033[0m"

# Configuration par défaut
DEFAULT_DB_CONFIG = {
    "host": "tuxa.sme.utc",
    "port": "5432",
    "database": "dbai23p016",
    "user": "ai23p016",
    "password": "ebKkJD41ktpQ"
}

def print_banner():
    print(f"""{BLUE}{BOLD}=============================================================
                                    PLATFORME COLLABORATIVE
            ============================================================={RESET}
            """)

def print_table(headers, rows):
    """Affiche les résultats d'une requête sous forme de tableau propre."""
    if not rows:
        print(f"\n{YELLOW}Aucun résultat trouvé.{RESET}\n")
        return
    
    # Conversion de toutes les cellules en str
    str_rows = [[str(cell) if cell is not None else "NULL" for cell in row] for row in rows]
    
    # Calcul de la largeur de chaque colonne
    widths = []
    for i, h in enumerate(headers):
        max_len = len(h)
        for row in str_rows:
            if len(row[i]) > max_len:
                max_len = len(row[i])
        widths.append(max_len)
    
    # Lignes de séparation et en-tête
    border = "+" + "+".join("-" * (w + 2) for w in widths) + "+"
    print(f"\n{CYAN}{border}{RESET}")
    print(f"{CYAN}|{RESET} " + f" {CYAN}|{RESET} ".join(f"{BOLD}{h.ljust(widths[i])}{RESET}" for i, h in enumerate(headers)) + f" {CYAN}|{RESET}")
    print(f"{CYAN}{border}{RESET}")
    
    # Contenu
    for row in str_rows:
        print(f"{CYAN}|{RESET} " + f" {CYAN}|{RESET} ".join(row[i].ljust(widths[i]) for i in range(len(row))) + f" {CYAN}|{RESET}")
    print(f"{CYAN}{border}{RESET}\n")

def test_connection(config):
    """Teste la connexion avec la configuration fournie."""
    try:
        conn = psycopg2.connect(
            host=config["host"],
            port=config["port"],
            database=config["database"],
            user=config["user"],
            password=config["password"],
            connect_timeout=3
        )
        return conn
    except OperationalError:
        return None

def get_connection():
    """Gère la connexion initiale avec fallback et configuration manuelle."""
    config = DEFAULT_DB_CONFIG.copy()
    
    print(f"Connexion au serveur de base de données...")
    print(f"Tentative de connexion directe à {BOLD}{config['host']}:{config['port']}{RESET}...")
    
    conn = test_connection(config)
    if conn:
        print(f"{GREEN}Connexion réussie à {config['host']} !{RESET}")
        return conn
        
    print(f"{RED}Échec de la connexion directe à {config['host']}.{RESET}")
    
    config["host"] = "localhost"
    conn = test_connection(config)
    if conn:
        print(f"{GREEN}Connexion réussie via le tunnel SSH (localhost) !{RESET}")
        return conn
        
    print(f"{RED}Échec de la connexion via localhost.{RESET}")

def execute_query(conn, sql, params=None):
    """Exécute une requête SQL et retourne les en-têtes et les lignes."""
    try:
        with conn.cursor() as cur:
            cur.execute(sql, params)
            if cur.description:
                headers = [desc[0] for desc in cur.description]
                rows = cur.fetchall()
                return headers, rows
            else:
                conn.commit()
                return ["Statut"], [["Requête exécutée avec succès sans retour de données."]]
    except Exception as e:
        conn.rollback()
        return ["Erreur SQL"], [[str(e)]]

def menu_admin(conn):
    tables = [
        "Utilisateur", "Membre", "Incubateur", "Projet", "Projet_Tech", 
        "Projet_Art", "Projet_Social", "ONG", "Soutient", "Collaboration", 
        "Contribution", "Avis", "Expediteur", "Contrepartie", 
        "Contrepartie_numerique", "Contrepartie_physique"
    ]
    
    while True:
        print(f"\n{BLUE}{BOLD}--- MENU ADMINISTRATEUR ---{RESET}")
        print("1. Afficher le contenu d'une table (SELECT * FROM ...)")
        print("2. Q1 : Projets artistiques de Carlos Gomez et Jan Novak ayant dépassé leur objectif")
        print("3. Q2 : Moyenne des notes (Projets Sociaux de 'Digital Resilience Fund' avec contributions > 50€)")
        print("4. Q3 : Réclamations physiques via 'Logistique Défense Express' par projet")
        print("5. Exécuter une requête SQL personnalisée libre")
        print("6. Retour au menu principal")
        
        choix = input(f"\n{BOLD}Option Admin > {RESET}").strip()
        
        if choix == "1":
            print("\nChoisissez une table :")
            for idx, table in enumerate(tables, 1):
                print(f"{idx:2d}. {table}")
            
            t_choix = input(f"\n{BOLD}Table (nom ou numéro) > {RESET}").strip()
            table_name = None
            if t_choix.isdigit():
                num = int(t_choix)
                if 1 <= num <= len(tables):
                    table_name = tables[num - 1]
            elif t_choix in tables:
                table_name = t_choix
                
            if table_name:
                print(f"\nExécution de: {YELLOW}SELECT * FROM {table_name};{RESET}")
                headers, rows = execute_query(conn, f"SELECT * FROM {table_name};")
                print_table(headers, rows)
            else:
                print(f"{RED}Table invalide.{RESET}")
                
        elif choix == "2":
            sql = """
            SELECT 
                p.id_projet, 
                p.titre, 
                p.objectifFinancier, 
                SUM(c.montant) AS total_recolte
            FROM Projet p
            JOIN Projet_Art pa ON p.id_projet = pa.id_projet
            JOIN Contribution c ON p.id_projet = c.id_projet
            WHERE p.id_projet IN (
                SELECT col.id_projet 
                FROM Collaboration col 
                JOIN Membre m ON col.id_personne = m.id_personne
                WHERE m.nom = 'Gomez' AND m.prenom = 'Carlos'
            )
            AND p.id_projet IN (
                SELECT col.id_projet 
                FROM Collaboration col 
                JOIN Membre m ON col.id_personne = m.id_personne
                WHERE m.nom = 'Novak' AND m.prenom = 'Jan'
            )
            GROUP BY p.id_projet, p.titre, p.objectifFinancier
            HAVING SUM(c.montant) > p.objectifFinancier;
            """
            print(f"\nExécution de Q1 (Projets artistiques Gomez & Novak + Objectif dépassé) :")
            headers, rows = execute_query(conn, sql)
            print_table(headers, rows)
            
        elif choix == "3":
            sql = """
            SELECT 
                p.id_projet, 
                p.titre, 
                ROUND(AVG(a.note)::numeric, 2) AS moyenne_notes
            FROM Projet p
            JOIN Projet_Social ps ON p.id_projet = ps.id_projet
            JOIN Soutient s ON p.id_projet = s.id_projet
            JOIN ONG o ON s.numEnregistrement = o.numEnregistrement
            JOIN Avis a ON p.id_projet = a.id_projet
            WHERE o.nom = 'Digital Resilience Fund'
              AND EXISTS (
                  SELECT 1 
                  FROM Contribution con
                  WHERE con.id_projet = p.id_projet 
                    AND con.id_personne = a.id_personne 
                    AND con.montant > 50.00
              )
            GROUP BY p.id_projet, p.titre;
            """
            print(f"\nExécution de Q2 (Projets Sociaux de Digital Resilience Fund + contributions > 50€) :")
            headers, rows = execute_query(conn, sql)
            print_table(headers, rows)
            
        elif choix == "4":
            sql = """
            SELECT 
                p.id_projet, 
                p.titre, 
                i.nom AS nom_incubateur, 
                COUNT(DISTINCT con.id_personne) AS nb_utilisateurs_transporteur
            FROM Projet p
            JOIN Incubateur i ON p.id_incubateur = i.id_incubateur
            JOIN Contribution con ON p.id_projet = con.id_projet
            JOIN Contrepartie c ON con.id_contribution = c.id_contribution
            JOIN Contrepartie_physique cp ON c.id_contrepartie = cp.id_contrepartie
            JOIN Expediteur e ON cp.id_expediteur = e.id_expediteur
            WHERE e.nom = 'Logistique Défense Express'
            GROUP BY p.id_projet, p.titre, i.nom
            ORDER BY nb_utilisateurs_transporteur DESC;
            """
            print(f"\nExécution de Q3 (Contreparties via Logistique Défense Express) :")
            headers, rows = execute_query(conn, sql)
            print_table(headers, rows)
            
        elif choix == "5":
            print(f"\n{YELLOW}Entrez votre requête SQL libre (terminez avec un point-virgule ';' ou appuyez sur Entrée pour exécuter) :{RESET}")
            query_lines = []
            while True:
                line = input("> ")
                query_lines.append(line)
                if not line or line.strip().endswith(";"):
                    break
            sql_custom = " ".join(query_lines).strip()
            if sql_custom:
                headers, rows = execute_query(conn, sql_custom)
                print_table(headers, rows)
                
        elif choix == "6":
            break
        else:
            print(f"{RED}Choix invalide. Veuillez saisir un nombre entre 1 et 6.{RESET}")

def menu_utilisateur(conn):
    # Demander l'ID utilisateur
    user_id_str = input(f"\nEntrez votre ID utilisateur [{BOLD}101{RESET}] : ").strip()
    if not user_id_str:
        user_id = 101
    else:
        try:
            user_id = int(user_id_str)
        except ValueError:
            print(f"{RED}ID invalide. Utilisation de l'ID par défaut 101.{RESET}")
            user_id = 101
            
    # Vérification de l'utilisateur
    headers, rows = execute_query(conn, "SELECT nom, pseudo FROM Utilisateur WHERE id_personne = %s;", (user_id,))
    if rows and not isinstance(rows[0][0], str) and "Erreur" in headers[0]:
        print(f"{RED}Erreur lors de la vérification de l'utilisateur.{RESET}")
    elif not rows:
        print(f"\n{YELLOW}L'utilisateur {user_id} n'a pas été trouvé dans la table Utilisateur.{RESET}")
        username = f"Utilisateur {user_id}"
    else:
        username = f"{rows[0][0]} ({rows[0][1]})"
        print(f"\n{GREEN}Bonjour {BOLD}{username}{RESET} (ID: {user_id}) ! 👋{RESET}")
        
    while True:
        print(f"\n{GREEN}{BOLD}--- MENU UTILISATEUR ({username}) ---{RESET}")
        print("1. Afficher mes contributions")
        print("2. Afficher mes contreparties obtenues")
        print("3. Afficher mes avis laissés")
        print("4. Afficher mes projets soutenus")
        print("5. Afficher mon résumé global de contributions, contreparties et avis")
        print("6. Retour au menu principal")
        
        choix = input(f"\n{BOLD}Option Utilisateur > {RESET}").strip()
        
        if choix == "1":
            sql = "SELECT * FROM Contribution WHERE id_personne = %s;"
            print(f"\nMes contributions :")
            headers, rows = execute_query(conn, sql, (user_id,))
            print_table(headers, rows)
            
        elif choix == "2":
            sql = """
            SELECT c.id_contrepartie, con.id_projet, con.montant, con.date_heure
            FROM Contrepartie c
            JOIN Contribution con ON c.id_contribution = con.id_contribution
            WHERE con.id_personne = %s;
            """
            print(f"\nMes contreparties obtenues :")
            headers, rows = execute_query(conn, sql, (user_id,))
            print_table(headers, rows)
            
        elif choix == "3":
            sql = "SELECT * FROM Avis WHERE id_personne = %s;"
            print(f"\nMes avis :")
            headers, rows = execute_query(conn, sql, (user_id,))
            print_table(headers, rows)
            
        elif choix == "4":
            sql = """
            SELECT DISTINCT p.* 
            FROM Projet p
            JOIN Contribution con ON p.id_projet = con.id_projet
            WHERE con.id_personne = %s;
            """
            print(f"\nProjets que je soutiens :")
            headers, rows = execute_query(conn, sql, (user_id,))
            print_table(headers, rows)
            
        elif choix == "5":
            sql = """
            SELECT 
                p.id_projet,
                p.titre AS titre_projet,
                con.id_contribution,
                con.montant AS montant_contrib,
                con.date_heure AS date_contrib,
                c.id_contrepartie,
                a.note AS note_attribuee,
                a.commentaire AS commentaire_laisse
            FROM Contribution con
            JOIN Projet p ON con.id_projet = p.id_projet
            LEFT JOIN Contrepartie c ON con.id_contribution = c.id_contribution
            LEFT JOIN Avis a ON (con.id_projet = a.id_projet AND con.id_personne = a.id_personne)
            WHERE con.id_personne = %s;
            """
            print(f"\nMon résumé global :")
            headers, rows = execute_query(conn, sql, (user_id,))
            print_table(headers, rows)
            
        elif choix == "6":
            break
        else:
            print(f"{RED}Choix invalide. Saisissez un nombre entre 1 et 6.{RESET}")

def main():
    print_banner()
    conn = get_connection()
    
    try:
        while True:
            print(f"\n{BOLD}Veuillez choisir votre rôle :{RESET}")
            print(f"1. {BLUE}{BOLD}Administrateur{RESET}")
            print(f"2. {GREEN}{BOLD}Utilisateur{RESET}")
            print("3. Quitter")
            
            choix = input(f"\n{BOLD}Rôle > {RESET}").strip()
            
            if choix == "1":
                menu_admin(conn)
            elif choix == "2":
                menu_utilisateur(conn)
            elif choix == "3":
                print("\nAu revoir !")
                break
            else:
                print(f"{RED}Choix invalide. Veuillez saisir 1, 2 ou 3.{RESET}")
    finally:
        if conn:
            conn.close()
            print("Connexion à la base de données fermée.")

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\n\nInterruption détectée. Fermeture de l'application.")
        sys.exit(0)
