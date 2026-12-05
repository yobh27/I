ATERNOS_IP="pufferfish.aternos.host:34156"

mkdir -p proxy/plugins && cd proxy
curl -sL -o velocity.jar https://papermc.io
curl -sL -o plugins/EaglerXServer.jar https://github.com

cat <<EOF > velocity.toml
config-version = "2.7"
bind = "0.0.0.0:25565"
motd = "Eaglercraft Proxy"
show-max-players = 100
online-mode = false
force-key-authentication = false
prevent-client-proxy-connections = false
player-info-forwarding-mode = "none"
forwarding-secret-file = "forwarding.secret"

[servers]
lobby = "$ATERNOS_IP"
try = [ "lobby" ]

[forced-hosts]
EOF

echo "secret" > forwarding.secret
java -jar velocity.jar
