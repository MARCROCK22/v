import mid
import other
import value { Value, Real }

interface HasN { n int }
fn f(h HasN) int {
return h.n }
fn g() HasN {
return Value{} }

fn main() {
	other.touch()
	a := HasN(Value{})
l := [HasN(Value{})]
println('${a.n}${f(Value{})}${g().n}${l[0].n}${f(&Value{})}')
}
