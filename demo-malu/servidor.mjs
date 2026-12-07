import { createServer } from 'node:http';
import { readFile } from 'node:fs/promises';
import { pathToFileURL } from 'node:url';
import { Pool } from 'pg';

const types = {'.html':'text/html; charset=utf-8','.js':'text/javascript; charset=utf-8','.css':'text/css; charset=utf-8','.svg':'image/svg+xml','.png':'image/png'};
const allowed = new Set(['index.html','pedido.html','pedido.css','pedido.js','estilos.css','config.js','script.js','assets/favicon.svg','assets/diagrama-relacional.png','assets/diagrama-relacional.svg','assets/modelo-eer.png','assets/modelo-eer.svg']);
const json=(res,status,obj)=>{res.writeHead(status,{'Content-Type':'application/json; charset=utf-8','Cache-Control':'no-store'});res.end(JSON.stringify(obj));};
const bad = (res,m='Datos no válidos. Revisa el formulario.')=>json(res,400,{error:m});

export function crearApp(db) {
 return async (req,res)=>{
  res.setHeader('X-Content-Type-Options','nosniff');
  const ruta=(req.url??'/').split('?')[0];
  try {
   if (req.method==='GET' && ruta==='/api/catalogo') {
    const {rows}=await db.query('SELECT id_producto,nombre,precio_base FROM public.demo_catalogo ORDER BY id_producto');
    return json(res,200,rows);
   }
   if (req.method==='POST' && ruta==='/api/pedidos') {
    if(!/^application\/json(?:;|$)/i.test(req.headers['content-type']??'')) return json(res,415,{error:'Envía JSON.'});
    const chunks=[];
    let bytes=0;
    for await(const b of req) {
      bytes+=b.length;
      if(bytes>8192) return json(res,413,{error:'Formulario demasiado grande.'});
      chunks.push(b);
    }
    let o; try{o=JSON.parse(Buffer.concat(chunks).toString('utf8'));}catch{return bad(res);}
    if(!o || typeof o!=='object' || Array.isArray(o))return bad(res);
    const {producto,cantidad,entrega}=o;
    const nombre=typeof o.nombre==='string'?o.nombre.trim():'';
    const telefono=typeof o.telefono==='string'?o.telefono.trim():'';
    if(nombre.length<2||nombre.length>100||nombre.includes('\x00')||!/^\d{10}$/.test(telefono)||
       !Number.isInteger(producto)||producto<1||producto>2147483647||
       !Number.isInteger(cantidad)||cantidad<1||cantidad>20||
       typeof entrega!=='string'||!/^\d{4}-\d{2}-\d{2}$/.test(entrega))return bad(res);
    const {rows}=await db.query(
      'SELECT public.demo_registrar_pedido($1,$2,$3,$4,$5) AS folio',
      [nombre,telefono,producto,cantidad,entrega]);
    return json(res,201,{folio:rows[0].folio});
   }
   if(req.method==='GET'){
    const nombre=ruta==='/'?'index.html':ruta.slice(1);
    if(!allowed.has(nombre))return json(res,404,{error:'No encontrado.'});
    const file=await readFile(new URL('./public/'+nombre,import.meta.url));
    res.writeHead(200,{'Content-Type':types[nombre.slice(nombre.lastIndexOf('.'))]});
    return res.end(file);
   }
   return json(res,404,{error:'No encontrado.'});
  } catch(err) {
   if(['22023','22007','22008'].includes(err.code))return bad(res,err.code==='22023'?err.message:'Fecha no válida.');
   console.error('La operación falló.',err.code??'sin código');
   return json(res,500,{error:'No se pudo guardar o consultar en la base. Revisa que Docker esté arriba.'});
  }
 };
}

if(process.argv[1] && import.meta.url===pathToFileURL(process.argv[1]).href) {
 const db=new Pool({max:4,connectionTimeoutMillis:5000});
 db.on('error',err=>console.error('PostgreSQL no disponible.',err.code??'sin código'));
 createServer(crearApp(db)).listen(3000,'0.0.0.0');
}
