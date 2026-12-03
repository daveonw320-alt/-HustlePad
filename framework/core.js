// Garden Companion Framework 1.0 — small, app-agnostic record core.
export function createCore(config,storage){
  if(!config||!/^[a-z][a-z0-9-]{1,60}$/.test(config.id)||!Array.isArray(config.departments)||!config.departments.length)throw Error('Invalid companion configuration');
  const dept=new Map();for(const d of config.departments){if(!d||!/^[a-z][a-z0-9-]{0,40}$/.test(d.id)||dept.has(d.id)||typeof d.label!=='string')throw Error('Invalid department');dept.set(d.id,d)}
  const key='garden.companion.'+config.id+'.v1', version=1, themes=['classic','honey','noir','neon'];
  const validId=v=>typeof v==='string'&&/^[A-Za-z0-9][A-Za-z0-9._-]{0,159}$/.test(v);
  const text=(v,max)=>{if(typeof v!=='string'||v.length>max)throw Error('Invalid text field');return v.trim()};
  const empty=()=>({format:'garden.companion',appId:config.id,version,theme:'classic',records:[]});
  function record(r){if(!r||!validId(r.id)||!dept.has(r.department))throw Error('Invalid record identifier or department');const title=text(r.title,200),note=text(r.note??'',12000),date=text(r.date??'',10);if(!title||date&&!/^\d{4}-\d{2}-\d{2}$/.test(date))throw Error('Title or date invalid');return {id:r.id,department:r.department,title,note,date,favorite:r.favorite===true}}
  function validate(v){if(!v||v.format!=='garden.companion'||v.appId!==config.id||v.version!==version||!Array.isArray(v.records)||v.records.length>5000)throw Error('Backup belongs to another companion or has an unsupported format');let ids=new Set();return {...empty(),theme:themes.includes(v.theme)?v.theme:'classic',records:v.records.map(x=>{let r=record(x);if(ids.has(r.id))throw Error('Duplicate record ID');ids.add(r.id);return r})}}
  let raw=null;try{raw=storage.getItem(key);return build(raw?validate(JSON.parse(raw)):empty(),null)}catch(e){return build(empty(),{message:e.message,raw})}
  function build(state,recovery){
    function commit(next,restore=false){if(recovery&&!restore)throw Error('Existing records need recovery; writes protected');let clean=validate(next);storage.setItem(key,JSON.stringify(clean));state=clean;recovery=null;return snapshot()}
    function snapshot(){return JSON.parse(JSON.stringify(state))}
    function same(a,b){return ['department','title','note','date'].every(k=>a[k]===b[k])}
    function review(raw){if(typeof raw!=='string'||raw.length>750000)throw Error('Packet too large');let p=JSON.parse(raw);if(!p||p.format!=='garden.contribution'||p.version!==1||p.appId!==config.id||!validId(p.id)||p.id.length>70||typeof p.source!=='string'||!p.source.trim()||p.source.length>120||!Array.isArray(p.records)||!p.records.length||p.records.length>50)throw Error('Invalid contribution packet');let ids=new Set(),rows=[];for(const x of p.records){if(!x||!validId(x.id)||x.id.length>70||ids.has(x.id))throw Error('Duplicate or invalid packet record ID');ids.add(x.id);if(!dept.has(x.department)||dept.get(x.department).private)throw Error('Private or unknown department cannot receive contributions');let r=record({...x,id:'sx-'+p.id+'--'+x.id,favorite:false}),existing=state.records.find(y=>y.id===r.id);rows.push({record:r,status:existing?(same(existing,r)?'Already imported':'Conflict'):state.records.some(y=>same(y,r))?'Duplicate':'New'})}return {source:p.source.trim(),rows}}
    return {key,version,themes,config,snapshot,get recovery(){return recovery?{...recovery}:null},
      add(r){return commit({...state,records:[...state.records,record(r)]})},
      update(id,patch){if(!state.records.some(r=>r.id===id))throw Error('Record not found');return commit({...state,records:state.records.map(r=>r.id===id?record({...r,...patch,id,department:r.department}):r)})},
      remove(id){return commit({...state,records:state.records.filter(r=>r.id!==id)})},
      theme(v){if(!themes.includes(v))throw Error('Invalid theme');return commit({...state,theme:v})},
      search(query='',department='all',favorites=false){let q=String(query).toLowerCase().trim();return snapshot().records.filter(r=>(department==='all'?!dept.get(r.department).private:r.department===department)&&(!favorites||r.favorite)&&(!q||(r.title+' '+r.note).toLowerCase().includes(q)))},
      exportBackup(){return JSON.stringify(snapshot(),null,2)},
      inspectBackup(raw){if(typeof raw!=='string'||raw.length>20000000)throw Error('Backup exceeds size limit');return validate(JSON.parse(raw))},
      restore(raw){return commit(this.inspectBackup(raw),true)},
      review,
      apply(raw,selected){let p=review(raw),next=snapshot(),chosen=new Set(selected),added=0;for(const row of p.rows){let r=row.record;if(row.status==='New'&&chosen.has(r.id)&&!next.records.some(y=>y.id===r.id||same(y,r))){next.records.push(r);added++}}if(added)commit(next);return added}
    }
  }
}
