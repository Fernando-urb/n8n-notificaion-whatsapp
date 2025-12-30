FROM n8nio/n8n:latest

# Configuración para producción
ENV NODE_ENV=production
ENV EXECUTIONS_MODE=regular
ENV EXECUTIONS_DATA_SAVE_ON_ERROR=all
ENV EXECUTIONS_DATA_SAVE_ON_SUCCESS=all
ENV GENERIC_TIMEZONE=America/Argentina/Buenos_Aires

# Exponer puerto
EXPOSE 5678

# Comando por defecto
CMD ["n8n"]
