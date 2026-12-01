const fs=require("fs");
const v=process.env.VERSION||"v0.0.0-local";
fs.rmSync("dist",{recursive:true,force:true});
fs.mkdirSync("dist");
fs.writeFileSync("dist/index.html",fs.readFileSync("index.html","utf8").replace("__VERSION__",v));
fs.copyFileSync("logo.svg","dist/logo.svg");
console.log("Build listo para "+v);
