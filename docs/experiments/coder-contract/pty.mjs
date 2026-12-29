const [,, tok, agent, cmd]=process.argv; const id=crypto.randomUUID();
const u=`ws://127.0.0.1:37080/api/v2/workspaceagents/${agent}/pty?reconnect=${id}&width=200&height=50&command=${encodeURIComponent(cmd)}&coder_session_token=${tok}`;
const w=new WebSocket(u); w.binaryType='arraybuffer'; let o='';
w.onmessage=e=>{o+=typeof e.data==='string'?e.data:new TextDecoder().decode(e.data)};
const fin=()=>{console.log(o.replace(/\x1b\[[0-9;?]*[a-zA-Z]/g,'').trim()||'(no output)');process.exit()};
w.onerror=e=>{o+='\nWS error '+(e.message||'');}; w.onclose=fin; setTimeout(fin,20000);
