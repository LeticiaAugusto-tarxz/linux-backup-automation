#!/bin/bash

# =================================================================
# NOME: Limes-Backup-Safe.sh
# DESCRIÇÃO: Backup automatizado, compactado e criptografado.
# AUTOR: Letícia Augusto
# =================================================================

# Configurações
SOURCE_DIRS="/etc /home/$USER/documents" # Diretórios para backup
BACKUP_DEST="/tmp/backup_secured"
DATE=$(date +%Y-%m-%d_%H%M)
FINAL_FILE="backup_$DATE.tar.gz"

# Cores para saída
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}[*] Iniciando rotina de backup...${NC}"

# Criar diretório de destino se não existir
mkdir -p $BACKUP_DEST

# 1. Compactação (tar)
echo "[1/3] Compactando arquivos..."
tar -czf "$BACKUP_DEST/$FINAL_FILE" $SOURCE_DIRS 2>/dev/null

# 2. Criptografia (GnuPG)
echo "[2/3] Aplicando criptografia GPG..."
gpg --batch --yes --passphrase "SENHA_SEGURA_DEMO" -c "$BACKUP_DEST/$FINAL_FILE"

# 3. Limpeza
rm "$BACKUP_DEST/$FINAL_FILE"
find $BACKUP_DEST -name "*.gpg" -mtime +7 -exec rm {} \;

echo -e "${BLUE}[V] Sucesso! Backup salvo em: $BACKUP_DEST/$FINAL_FILE.gpg${NC}"
