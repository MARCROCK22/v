import other
import value { Real }
fn w(r Real) string { return match r { int { 'i' + r.str() } string { 's' + r } } }
fn main() { other.touch() k := other.touch().len a := if k > 0 { Real(1) } else { Real('x') } mut b := Real('q') b = if k > 0 { Real(2) } else { Real('y') } println(w(a) + w(b)) }
