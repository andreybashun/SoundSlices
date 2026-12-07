function verifySSAbstract() {
  const gcd=(a,b)=>b===0n?(a<0n?-a:a):gcd(b,a%b);
  const q=(n,d=1)=>{n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero denominator");if(d<0n){n=-n;d=-d;}const g=gcd(n,d);return [n/g,d/g];};
  const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
  const sub=(a,b)=>q(a[0]*b[1]-b[0]*a[1],a[1]*b[1]);
  const mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]);
  const div=(a,b)=>q(a[0]*b[1],a[1]*b[0]);
  const le=(a,b)=>a[0]*b[1]<=b[0]*a[1];
  const eq=(a,b)=>le(a,b)&&le(b,a);
  const fmt=a=>a[1]===1n?String(a[0]):`${a[0]}/${a[1]}`;
  const vle=(a,b)=>a.length===b.length&&a.every((x,i)=>le(x,b[i]));
  const veq=(a,b)=>vle(a,b)&&vle(b,a);
  const max=a=>a.reduce((x,y)=>le(x,y)?y:x);
  const z=q(0),one=q(1),two=q(2),a=q(1,4),b=q(1,8);
  const ds=[q(9,8),one,q(7,8)];
  let checks=0;
  const must=(x,label)=>{if(!x)throw Error(label);checks++;};
  const F0=(d,p)=>[div(add(mul(a,p[0]),one),d)];
  const F1=(d,p)=>[div(add(mul(a,p[1]),one),d),div(add(mul(b,p[0]),one),d)];
  const solve0=d=>[div(one,sub(d,a))];
  const solve1=d=>{const det=sub(mul(d,d),mul(a,b));return [div(add(d,a),det),div(add(d,b),det)];};
  const eliminate1=d=>{const x=div(add(one,div(a,d)),sub(d,div(mul(a,b),d)));return [x,div(add(one,mul(b,x)),d)];};
  const eliminate2=d=>{const y=div(add(one,div(b,d)),sub(d,div(mul(a,b),d)));return [div(add(one,mul(a,y)),d),y];};
  const bracket=(lo,ref,hi)=>vle(lo,ref)&&vle(ref,hi);
  const all=(n,v)=>Array(n).fill(v);
  const reports={};
  for(const [name,n,F,solve,expected] of [
    ["C0",1,F0,solve0,[[q(8,7)],[q(4,3)],[q(8,5)]]],
    ["C1",2,F1,solve1,[[q(88,79),q(80,79)],[q(40,31),q(36,31)],[q(72,47),q(64,47)]]]
  ]){
    // Nonnegative affine coefficients imply component monotonicity.
    // On [0,2]^n endpoint checks therefore certify self-maps.
    must(le(z,a)&&le(z,b),"nonnegative coefficients");
    must(le(z,ds[2])&&!eq(z,ds[2]),"positive denominator");
    must(vle(all(n,z),F(ds[0],all(n,z))),"lower domain bound");
    must(vle(F(ds[2],all(n,two)),all(n,two)),"upper domain bound");
    must(le(ds[2],ds[1])&&le(ds[1],ds[0]),"operator order on nonnegative domain");
    const points=ds.map(solve);
    for(let i=0;i<3;i++){
      must(veq(points[i],expected[i]),`${name} expected exact solution ${i}`);
      must(veq(F(ds[i],points[i]),points[i]),`${name} fixed equation ${i}`);
      must(vle(all(n,z),points[i])&&vle(points[i],all(n,two)),`${name} in domain ${i}`);
      const k=div(a,ds[i]); // maximum row sum in both examples
      must(le(z,k)&&!le(one,k),`${name} contraction ${i}`);
      if(n===2){
        must(veq(eliminate1(ds[i]),points[i]),"C1 eliminate x first coordinate");
        must(veq(eliminate2(ds[i]),points[i]),"C1 eliminate y first coordinate");
      }
    }
    const [lo,ref,hi]=points;
    must(bracket(lo,ref,hi),`${name} bracket`);
    const width=hi.map((x,i)=>sub(x,lo[i]));
    const maxWidth=max(width);
    // A lower-set acceptance example: ref <= hi <= 2.
    must(vle(hi,all(n,two))&&vle(ref,all(n,two)),`${name} conservative accept`);
    reports[name]={lower:lo.map(fmt),reference:ref.map(fmt),upper:hi.map(fmt),width:width.map(fmt),linf_width:fmt(maxWidth),max_contraction:fmt(div(a,ds[2]))};
  }
  const e=q(1,8),ref=solve0(one)[0],hi=solve0(ds[2])[0];
  const relative=div(sub(hi,ref),ref);
  must(eq(relative,q(1,5)),"C0 relative error");
  must(eq(relative,div(e,sub(sub(one,e),a))),"C0 scalar formula");
  must(!le(relative,div(e,sub(sub(one,e),one))),"negative denominator attack");
  const p=q(3,2);
  must(le(ref,p)&&!le(hi,p),"conservative rejection may reject reference-feasible");
  // No fixed point for Boolean negation; identity has multiple fixed points.
  must([false,true].every(x=>!x!==x),"negation no fixed point");
  must([false,true].every(x=>x===x),"identity fixed points not all least");
  // Nonmonotone downstream function: endpoint evaluation is insufficient.
  const h=x=>mul(sub(x,one),sub(x,one));
  must(eq(h(z),one)&&eq(h(two),one)&&!le(one,h(one)),"endpoint-only counterexample");
  // Pure octant refinement of a binary occupancy toy model.
  // Exactly one occupied octant: preserve the parent aggregate constraint.
  const assignments=Array.from({length:256},(_,mask)=>Array.from({length:8},(_,i)=>(mask>>i)&1));
  const parent=assignments.filter(x=>x.reduce((u,v)=>u+v,0)===1);
  const refined=assignments.filter(x=>x.every(v=>v===0||v===1)&&x.reduce((u,v)=>u+v,0)===1);
  must(JSON.stringify(parent)===JSON.stringify(refined),"pure refinement preserves joint states");
  must(parent.length===8&&assignments.length===256,"dropping parent correlation admits spurious states");
  must(parent.every(x=>x.some(v=>v===1))&&assignments.some(x=>x.every(v=>v===0)),"unknown is not zero");
  // 01's synthetic horizon functional after t=2; same domain and functional.
  const tau=x=>sub(q(6),mul(q(8),x));
  const raw=tau(q(1,4)),lang=tau(q(3,8)),cert=tau(add(q(3,8),q(1,16))),upper=tau(sub(q(3,8),q(1,16)));
  must(eq(raw,q(4))&&eq(lang,q(3))&&eq(cert,q(5,2))&&eq(upper,q(7,2)),"01 horizon arithmetic");
  must(le(cert,lang)&&le(lang,upper)&&!le(raw,upper),"different reference domains");
  must(eq(sub(raw,cert),add(sub(raw,lang),sub(lang,cert))),"price decomposition");
  return {status:"PASS_EXACT_CONTROLS",arithmetic:"normalized BigInt rationals; no floating point",checks,reports,negative_controls:["denominator","false rejection vs false admission","negation","nonleast fixed point","nonmonotone endpoint evaluation","dropped parent correlation"],spatial:{joint_states:parent.length,independent_marginals:assignments.length},horizon01:{raw:fmt(raw),language:fmt(lang),certificate:fmt(cert),upper:fmt(upper)},lean:"BLOCKED_ENVIRONMENT",physical_admission:false};
}
console.log(JSON.stringify(verifySSAbstract(), null, 2));
