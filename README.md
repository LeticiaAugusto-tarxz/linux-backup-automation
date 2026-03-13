# Secure Backup Automation 🛡️💾

Script em Bash desenvolvido para automação de backups críticos em ambientes Linux, unindo eficiência de armazenamento e segurança criptográfica.

## 🚀 Funcionalidades Técnicas
- **Compactação Gzip:** Redução do volume de dados para otimização de tráfego e disco.
- **Criptografia Simétrica (AES-256):** Utilização do `gpg` para garantir a proteção dos dados.
- **Política de Retenção (Log Rotation):** Limpeza automática para backups antigos (retenção de 7 dias).
- **Foco em Compliance:** Ideal para garantir a integridade de diretórios sensíveis.

## 🛠️ Como executar
1. Clone o repositório:
   `git clone https://github.com/LeticiaAugusto-tarxz/linux-backup-automation.git`
2. Configure as permissões:
   `chmod +x backup_manager.sh`
3. Execute o script:
   `./backup_manager.sh`

## 🧠 Mentalidade de Projeto
Este projeto simula uma rotina de Disaster Recovery em servidores de produção, onde a confidencialidade dos dados é prioritária.
