import mid
import other
import value { Value, Real }

struct Bx[T] { mut: v T k int = 9 }
fn f[T]() string { a := Value{} b := []Value{len: 2} d := [2]Value{} e := map[string]Value{} g := &Value{} h := Bx[Value]{} i := ?Value(Value{}) j := i or { Value{ n: 1 } } l := [Value{}] w := Real{} return '${a.n}${b[1].n}${d[1].n}${e["x"].n}${g.n}${h.v.n}${j.n}${l[0].n}${value.name(w)}' }

fn main() {
	other.touch()
	println(f[int]())
}
