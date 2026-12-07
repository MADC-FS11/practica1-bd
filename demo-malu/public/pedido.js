const form=document.querySelector('#formulario');
const menu=form.elements.producto;
const button=form.querySelector('button');
const status=document.querySelector('#estado');
const tomorrow=new Date();
tomorrow.setDate(tomorrow.getDate()+1);
const dateInput=[tomorrow.getFullYear(),String(tomorrow.getMonth()+1).padStart(2,'0'),String(tomorrow.getDate()).padStart(2,'0')].join('-');
form.elements.entrega.min=dateInput;
form.elements.entrega.value=dateInput;
function message(text,resultado=''){status.textContent=text;status.dataset.resultado=resultado;}
async function catalogo(){
 try{
  const r=await fetch('/api/catalogo');
  if(!r.ok)throw new Error();
  const productos=await r.json();
  menu.replaceChildren(new Option('Selecciona un postre',''));
  for(const p of productos)menu.add(new Option(p.nombre+' · $'+p.precio_base,p.id_producto));
  if(!productos.length){message('No hay productos disponibles.','error');return;}
  button.disabled=false;
  message('Listo para guardar un pedido de prueba.');
 }catch{message('No se pudo cargar el catálogo. Verifica Docker y vuelve a cargar esta página.','error');}
}
form.addEventListener('submit',async event=>{
 event.preventDefault();
 button.disabled=true;
 message('Guardando…');
 try {
  const data=Object.fromEntries(new FormData(form));
  data.producto=Number(data.producto);
  data.cantidad=Number(data.cantidad);
  const r=await fetch('/api/pedidos',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(data)});
  const result=await r.json();
  if(!r.ok){message(result.error??'No se pudo guardar.','error');return;}
  message('Pedido guardado. Folio: '+result.folio+'. Busca ese folio en pgAdmin.','ok');
 }catch{message('No se pudo comprobar el guardado. Revisa pgAdmin antes de volver a enviar.','error');}
 finally{button.disabled=false;}
});
catalogo();
