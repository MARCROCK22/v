import mid
import other
import value { Value, Real }

type Sw = int | Value
struct H { s Sw = Value{} }
fn f(s Sw) int { return if s is Value { s.n } else { 0 } }
fn g() Sw { return Value{} }
fn h() ?Sw { return Value{} }

fn main() {
	other.touch()
	mut l := []Sw{} l << Value{} m := {'a': Sw(Value{})} mut s := Sw(1) s = Value{} println('${f(Value{})}${f(g())}${f(h() or { Sw(1) })}${f(l[0])}${f(m["a"] or { Sw(1) })}${f(s)}${f(H{}.s)}${f(H{ s: Value{} }.s)}')
}
