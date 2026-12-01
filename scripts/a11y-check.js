// Compuerta mínima de accesibilidad (ejemplo): idioma, título y texto alternativo.
const fs=require("fs");
const h=fs.readFileSync("index.html","utf8");
const errores=[];
if(!/<html[^>]+lang=/.test(h))errores.push("Falta el atributo lang");
if(!/<title>[^<]+<\/title>/.test(h))errores.push("Falta el título de la página");
(h.match(/<img\b[^>]*>/g)||[]).forEach(i=>{if(!/alt="[^"]+"/.test(i))errores.push("Imagen sin texto alternativo: "+i);});
if(errores.length){console.error(errores.join("\n"));process.exit(1);}
console.log("Compuerta de accesibilidad: OK");
