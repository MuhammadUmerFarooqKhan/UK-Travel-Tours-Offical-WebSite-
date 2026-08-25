import crypto from 'node:crypto';
const [,,email,name,password]=process.argv;
if(!email||!name||!password) throw new Error('Usage: node create-admin.mjs email "Name" "StrongPassword"');
const iterations=210000;
const salt=crypto.randomBytes(32).toString('base64url');
const hash=crypto.pbkdf2Sync(password,Buffer.from(salt,'base64url'),iterations,32,'sha256').toString('base64url');
console.log(JSON.stringify({id:'usr_'+crypto.randomUUID().replaceAll('-',''),email,name,password_hash:hash,password_salt:salt,iterations,role:'admin',active:1,created_at:new Date().toISOString(),updated_at:new Date().toISOString()},null,2));
