#!/bin/sh

cd /hysteria

if [ -n "${OBFS_PASSWD}" ]; then
	OBFS=$(cat<<-EOF
obfs:
  type: salamander 
  salamander:
    password: ${OBFS_PASSWD}
EOF
	)
	OBFS="${OBFS}"'
'
fi

cat<<-EOF>config.yaml
listen: :${PORT}

tls:
  cert: cert.pem
  key: key.pem

auth:
  type: password
  password: ${PASSWORD}

${OBFS}
masquerade: 
  type: proxy
  proxy:
    url: https://www.bing.com 
    rewriteHost: true
    
speedTest: true
EOF

exec /hysteria/hysteria-linux server

