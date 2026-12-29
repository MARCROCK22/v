import other
import value { Real }
fn w(r Real) string { return match r { int { 'i' + r.str() } string { 's' + r } } }
struct H { r Real = Real(3) }
fn give() Real { return Real(4) }
fn opt() ?Real { return Real(5) }
fn main() { other.touch() mut l := [Real(1), Real('b')] l << Real(2) m := { 'k': Real('m') } a := []Real{len: 2, init: Real(index)} o := opt() or { Real('no') } h := H{} g := H{ r: Real('h') } f := [2]Real{init: Real('f')} n := Real(Real(8)) p := &H{ r: Real(9) } println(w(l[0]) + w(l[1]) + w(l[2]) + w(m['k'] or { Real(0) }) + w(a[1]) + w(o) + w(h.r) + w(g.r) + w(give()) + w(Real('z')) + w(f[1]) + w(n) + w(p.r)) }
