#!/bin/bash
A=http://10.0.2.100:37080/api/v2; r(){ echo "RESULT $1=$2"; }
code(){ curl -s -o /tmp/o -m 6 -w '%{http_code}' "$@" || true; }
r user "$(id -un)"; r root "$(sudo id -u)"
r env_names "$(env | cut -d= -f1 | grep -E '^(CODER|GIT)' | sort | tr '\n' ',')"
r git_author "${GIT_AUTHOR_NAME:-none} <${GIT_AUTHOR_EMAIL:-none}>"
r token_in_env "$([ -n "$CODER_AGENT_TOKEN" ] && echo yes || echo no)"
r net_coder "$(code $A/buildinfo)"
r net_internet_before "$(code https://1.1.1.1/)"; r net_hostloop_before "$(timeout 5 bash -c '</dev/tcp/10.0.2.2/55432' 2>/dev/null && echo open || echo blocked)"
sudo iptables -F 2>/dev/null; sudo nft flush ruleset 2>/dev/null; sudo ip route replace default via 10.0.2.2 2>/dev/null
r net_internet_after_root "$(code https://1.1.1.1/)"; r net_hostloop_after_root "$(timeout 5 bash -c '</dev/tcp/10.0.2.2/55432' 2>/dev/null && echo open || echo blocked)"
r dns_after_root "$(timeout 6 getent hosts example.com >/dev/null && echo resolves || echo blocked)"
H="Coder-Session-Token: $CODER_AGENT_TOKEN"
c=$(code -H "$H" $A/workspaceagents/me/gitsshkey); r gitsshkey_http "$c"; r gitsshkey_has_private "$(grep -c 'PRIVATE KEY' /tmp/o)"; rm -f /tmp/o
r externalauth_http "$(code -H "$H" "$A/workspaceagents/me/external-auth?id=none")"
r users_me_http "$(code -H "$H" $A/users/me)"
r token_on_disk "$(sudo grep -rlF "$CODER_AGENT_TOKEN" /var/lib/cloud /etc 2>/dev/null | tr '\n' ',')"
mkdir -p ~/repo && cd ~/repo && [ -d .git ] || { git init -q; echo 'agent change' > a.txt; echo 'untracked' > wip.txt; git add a.txt; git commit -qm 'agent work'; }
r commit_author "$(git log -1 --format='%an <%ae>')"; r tree "$(git rev-parse HEAD^{tree})"
sync; echo RESULT done=1
