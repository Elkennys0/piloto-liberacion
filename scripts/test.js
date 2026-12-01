const fs=require("fs");
const h=fs.readFileSync("index.html","utf8");
if(!h.includes("<h1>")){console.error("Falta el encabezado h1");process.exit(1);}
console.log("Pruebas unitarias: OK");
