import azure.functions as func
import logging
import json
import pyodbc
import os

app = func.FunctionApp()

@app.service_bus_queue_trigger(
    arg_name="msg",
    queue_name="commandes",
    connection="SERVICE_BUS_CONNECTION_STRING"
)
def fonction_traitement_commandes(msg: func.ServiceBusMessage):
    """Fonction déclenchée par Service Bus pour traiter les commandes"""
    
    logging.info('📨 Réception d\'un message Service Bus')
    
    try:
        # Désérialiser le message
        message_body = json.loads(msg.get_body().decode('utf-8'))
        logging.info(f'Message: {message_body}')
        
        client_id = message_body.get('client_id')
        montant = message_body.get('montant')
        timestamp = message_body.get('timestamp')
        
        if not client_id or not montant:
            logging.error('❌ client_id ou montant manquant')
            return
        
        # Connexion à Azure SQL Database
        conn_str = os.getenv('SQL_CONNECTION_STRING')
        if not conn_str:
            logging.error('❌ SQL_CONNECTION_STRING non définie')
            return
        
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        
        # Insérer dans la table commandes
        cursor.execute("""
            INSERT INTO commandes (client_id, montant, date_creation, statut)
            VALUES (?, ?, ?, ?)
        """, (client_id, montant, timestamp, 'traite'))
        
        conn.commit()
        cursor.close()
        conn.close()
        
        logging.info(f'✅ Commande insérée en base : client={client_id}, montant={montant}€')
        
        # Bonus : Log dans Application Insights
        logging.info(f'📊 Commande Premium: {montant > 200}')
        
    except Exception as e:
        logging.error(f'❌ Erreur lors du traitement : {str(e)}')
        raise