#!/bin/bash

echo "🚀 Setup Progetto Grafana + Docker"
echo "=================================="

# Creazione struttura cartelle
echo "📁 Creazione struttura cartelle..."
mkdir -p grafana/provisioning/datasources
mkdir -p grafana/provisioning/dashboards
mkdir -p grafana/dashboards
mkdir -p prometheus
mkdir -p init-db

echo "✅ Struttura cartelle creata"

# Avvio servizi
echo "🐳 Avvio container Docker..."
docker-compose up -d

echo ""
echo "⏳ Attendo che i servizi siano pronti..."
sleep 10

echo ""
echo "✅ Setup completato!"
echo ""
echo "📊 Accedi a Grafana: http://localhost:3000"
echo "   Username: admin"
echo "   Password: admin"
echo ""
echo "🗄️  PostgreSQL: localhost:5432"
echo "   Database: sampledb"
echo "   User: grafana"
echo "   Password: grafana123"
echo ""
echo "📈 Prometheus: http://localhost:9090"
echo ""
echo "📝 Comandi utili:"
echo "   docker-compose logs -f grafana    # Visualizza log Grafana"
echo "   docker-compose down               # Ferma tutti i servizi"
echo "   docker-compose down -v            # Ferma e rimuove volumi"