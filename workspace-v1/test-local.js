const fs=require('fs'),vm=require('vm'),assert=require('assert');
class El{constructor(tag){this.tagName=tag;this.children=[];this.attrs={};this.value='';this.style={setProperty(){}};this.className='';this.open=false;this.hidden=false;}append(...v){this.children.push(...v);}replaceChildren(...v){this.children=v;}setAttribute(k,v){this.attrs[k]=v;}addEventListener(){}querySelector(){return this.children.find(x=>x.tagName==='input')||new El('input');}showModal(){this.open=true;}close(){this.open=false;}click(){}focus(){}}
const els={};const document={getElementById:id=>els[id]||(els[id]=new El('div')),createElement:tag=>new El(tag),documentElement:new El('html'),addEventListener(){}};
const storage=new Map();const context={console,assert,document,localStorage:{getItem:k=>storage.get(k)||null,setItem:(k,v)=>storage.set(k,v)},navigator:{onLine:true},window:{},location:{href:'https://example.github.io/workspace-v1/',protocol:'https:'},Intl,Date,URL,URLSearchParams,AbortSignal,setTimeout,clearTimeout,Blob,FormData:class {},fetch(){throw Error('Unexpected network call');},confirm:()=>false};vm.createContext(context);
const source=fs.readFileSync(require('path').join(__dirname,'app.js'),'utf8').split("$('editor').addEventListener")[0];
vm.runInContext(source+`\n
assert.deepStrictEqual(Object.keys(TEXT.fr).sort(),Object.keys(TEXT.en).sort());
let c={schemaVersion:1,appName:'Test',defaultLanguage:'fr',supportedLanguages:['fr','en'],timeZone:'Europe/Paris',weekStartsOn:1,modules:['home','planning','calendar','tasks','shopping','menus','notes'].map((id,order)=>({id,order,enabled:true,labels:{fr:id,en:id}})),statuses:[{id:'available',labels:{fr:'Disponible',en:'Available'}}],eventCategories:[{id:'general',labels:{fr:'Général',en:'General'}}],weather:{enabled:false},branding:{primaryColor:'#006b73'}};
assert.equal(validateConfig(c).defaultLanguage,'fr');
assert.throws(()=>validateConfig({...c,modules:[...c.modules,c.modules[0]]}));
assert.throws(()=>validateConfig({...c,token:'secret'}));
assert.throws(()=>validateConfig({...c,timeZone:'Invalid/Zone'}));
cfg=c;
assert.equal(wallDate('2027-01-12T10:00').toISOString(),'2027-01-12T09:00:00.000Z');
assert.equal(wallDate('2027-07-12T10:00').toISOString(),'2027-07-12T08:00:00.000Z');
assert.throws(()=>wallDate('2027-03-28T02:30'));
assert.equal(dateInputs('2027-01-12T09:00:00Z'),'2027-01-12T10:00');
assert.equal(eventDay('2027-01-12T23:30:00Z'),'2027-01-13');
assert.equal(node('span','<img onerror=alert(1)>').textContent,'<img onerror=alert(1)>');
session={user:{id:'test'}};workspace='foyer_thomelet';role='owner';access=[{foyer_id:workspace,role}];cfgRow={foyer_id:workspace,config:c,version:1};
state={members:[{membre_id:'member1',display_name:'Test Member',color:'#006b73',archived:false,sort_order:1,version:1}],moods:[{membre_id:'member1',humeur:'available',message:'<b>safe</b>'}],events:[{id:'e1',titre:'Test Event',date_debut:'2027-01-12T09:00:00Z',personne:'Test Member',categorie:'general'}],tasks:[{id:'t1',titre:'Test Task',assignee:'Test Member',terminee:false,echeance:'2027-01-12'}],shopping:[{id:'s1',article:'Test Item',quantite:'2',coche:false}],menus:[{jour_semaine:'Lundi',repas:'Lunch',repas_soir:'Dinner'}],notes:[{id:'n1',title:'Test Note',content:'Safe content',version:1}]};
for(const language of ['fr','en']){lang=language;for(const id of [...c.modules.map(m=>m.id),'settings']){tab=id;render();assert(document.getElementById('content').children.length>0);}}
role='viewer';assert(!editable());for(const id of ['home','settings','tasks','menus']){tab=id;render();}
console.log('PASS: FR/EN key parity, config guards, timezone/DST conversion, safe text rendering, all module render paths in both languages and viewer rendering. Stub DOM only, not browser integration.');
`,context);
