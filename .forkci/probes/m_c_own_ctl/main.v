
import value { Real }
struct H { mut: s string l []Real }
fn (h &H) get() Real { return Real(h.s) }
fn (mut h H) put() { h.l << Real(h.s) h.l[0] = Real(h.s) }
fn main() {  mut h := H{ s: 'a'.repeat(3) } h.put() x := h.get() println(x is string) }
