FROM n8nio/n8n:1.87.2

# Set Chinese locale as default
ENV N8N_DEFAULT_LOCALE=zh-CN

# Internal paths
ARG N8N_BASE=/usr/local/lib/node_modules/n8n
ARG EDITOR_ASSETS=${N8N_BASE}/node_modules/n8n-editor-ui/dist/assets
ARG NODES_BASE=${N8N_BASE}/node_modules/n8n-nodes-base/dist
ARG LANGCHAIN_BASE=${N8N_BASE}/node_modules/@n8n/n8n-nodes-langchain/dist

# Copy patched JS files (bundle + node-types loader)
COPY --chown=node:node patches/node-types.js ${N8N_BASE}/dist/node-types.js
COPY --chown=node:node patches/index-D76xStxp.js ${EDITOR_ASSETS}/index-D76xStxp.js

# Copy UI locale translations
USER root
RUN mkdir -p ${EDITOR_ASSETS}/locales
COPY --chown=node:node locales/zh-CN.json ${EDITOR_ASSETS}/locales/zh-CN.json

# Copy node translations (25 nodes)
COPY --chown=node:node nodes/ ${NODES_BASE}/nodes/

# Copy credential translations (14 credentials)
RUN mkdir -p ${NODES_BASE}/credentials/translations/zh-CN
COPY --chown=node:node credentials/ ${NODES_BASE}/credentials/translations/zh-CN/

# Copy LangChain translations (13 nodes)
COPY --chown=node:node langchain/ ${LANGCHAIN_BASE}/nodes/

USER node
