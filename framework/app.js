import {createCore} from './core.js';
// Replace this configuration when creating a distinct companion.
const config={id:'starter-demo',title:'Garden Companion Starter',departments:[{id:'notes',label:'Field notes'},{id:'ideas',label:'Sparks & ideas'},{id:'memories',label:'Memories'},{id:'personal',label:'Personal',private:true}]};
const $=id=>document.getElementById(id);
let storage;try{storage=localStorage}catch(e){storage={getItem(){throw e},setItem(){throw e}}}
const core=createCore(config,storage);
let edit=null,reviewed=null;
const esc=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const report=t=>$('status').textContent=t;
const safe=fn=>{try{fn()}catch(e){report(e.message)}};
const label=id=>config.departments.find(d=>d.id===id)?.label||id;
const uid=()=>globalThis.crypto?.randomUUID?.()||'r-'+Date.now()+'-'+Math.random().toString(36).slice(2);
function fileDownload(text,name){let url=URL.createObjectURL(new Blob([text],{type:'application/json'})),a=document.createElement('a');a.href=url;a.download=name;document.body.append(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),1500)}
$('app-title').textContent=config.title;
$('theme').innerHTML=core.themes.map(t=>'<option>'+esc(t)+'</option>').join('');
$('department').innerHTML='<option value="all">All shared departments</option>'+config.departments.map(d=>'<option value="'+esc(d.id)+'">'+esc(d.label)+(d.private?' (personal)':'')+'</option>').join('');
$('record-dept').innerHTML=config.departments.map(d=>'<option value="'+esc(d.id)+'">'+esc(d.label)+'</option>').join('');
function render(){document.documentElement.dataset.theme=core.snapshot().theme;$('theme').value=core.snapshot().theme;$('raw-backup').hidden=!core.recovery?.raw;let rows=core.search($('query').value,$('department').value,$('favorites').checked);$('records').innerHTML=rows.length?rows.map(r=>'<article class="record"><div class="eyebrow">'+esc(label(r.department))+' · '+esc(r.date||'Undated')+'</div><h3>'+esc(r.title)+'</h3><p>'+esc(r.note)+'</p><div class="row"><button data-action="star" data-id="'+esc(r.id)+'">'+(r.favorite?'★ Favorited':'☆ Favorite')+'</button><button data-action="edit" data-id="'+esc(r.id)+'">Edit</button><button data-action="remove" data-id="'+esc(r.id)+'" class="danger">Remove</button></div></article>').join(''):'<p class="muted">No records in this view. Add something when it matters.</p>';if(core.recovery)report('Local records could not be opened. Writes are protected; export unreadable data or restore a valid backup.')}
function resetEditor(){edit=null;$('record-form').reset();$('record-dept').disabled=false;$('editor-title').textContent='Add a record'}
$('record-form').addEventListener('submit',e=>{e.preventDefault();safe(()=>{let r={id:edit||uid(),department:$('record-dept').value,title:$('record-title').value,note:$('record-note').value,date:$('record-date').value};if(edit)core.update(edit,r);else core.add(r);resetEditor();render();report('Saved locally')})});
$('cancel-edit').onclick=resetEditor;
$('records').addEventListener('click',e=>{let b=e.target.closest('button[data-action]');if(!b)return;safe(()=>{let r=core.snapshot().records.find(x=>x.id===b.dataset.id);if(!r)return;if(b.dataset.action==='star')core.update(r.id,{favorite:!r.favorite});else if(b.dataset.action==='remove'){if(confirm('Remove this record?')){core.remove(r.id);if(edit===r.id)resetEditor()}}else if(b.dataset.action==='edit'){edit=r.id;$('record-dept').value=r.department;$('record-dept').disabled=true;$('record-title').value=r.title;$('record-note').value=r.note;$('record-date').value=r.date;$('editor-title').textContent='Edit record';$('record-title').focus()}render()})});
$('theme').onchange=()=>safe(()=>{core.theme($('theme').value);render()});$('query').oninput=render;$('department').onchange=render;$('favorites').onchange=render;
$('backup').onclick=()=>safe(()=>fileDownload(core.exportBackup(),config.id+'-backup.json'));
$('raw-backup').onclick=()=>safe(()=>{if(core.recovery?.raw)fileDownload(core.recovery.raw,config.id+'-recovery.json')});
$('restore').onchange=async e=>{try{let f=e.target.files[0];if(!f)return;if(f.size>20000000)throw Error('Backup too large');let raw=await f.text(),v=core.inspectBackup(raw);if(confirm('Replace current collection with '+v.records.length+' records? Export current records first if needed.')){core.restore(raw);resetEditor();clearReview();render();report('Backup restored')}}catch(err){report(err.message)}finally{e.target.value=''}};
function clearReview(){reviewed=null;$('review').innerHTML='';$('packet-apply').disabled=true}
$('packet').oninput=clearReview;$('packet-example').onclick=()=>{$('packet').value=JSON.stringify({format:'garden.contribution',version:1,appId:config.id,id:'example-1',source:'Sample contributor',records:[{id:'example-note',department:'notes',title:'Synthetic example note',note:'This is example content, not a personal record.',date:''}]},null,2);clearReview()};
$('packet-review').onclick=()=>safe(()=>{clearReview();let raw=$('packet').value,p=core.review(raw);reviewed=raw;$('review').innerHTML='<p>Claimed source: '+esc(p.source)+'</p>'+p.rows.map(x=>'<div class="review-row"><label><input type="checkbox" data-contribution="'+esc(x.record.id)+'" '+(x.status==='New'?'checked':'disabled')+'>'+esc(x.status)+' · '+esc(label(x.record.department))+' · '+esc(x.record.title)+'</label><p class="muted">'+esc(x.record.note)+'</p></div>').join('');$('packet-apply').disabled=!p.rows.some(x=>x.status==='New')});
$('packet-apply').onclick=()=>safe(()=>{if(!reviewed||reviewed!==$('packet').value)throw Error('Review current packet first');let chosen=[...$('review').querySelectorAll('input:checked')].map(x=>x.dataset.contribution);if(!chosen.length)return;if(confirm('Add selected records without replacing existing ones?')){let n=core.apply(reviewed,chosen);$('packet').value='';clearReview();render();report(n+' records imported')}});
render();
