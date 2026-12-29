import mid
import other
import value { Value, Real }

struct Base { mut: a int v Value = Value{} r Real = Real{} l []Value = []Value{len: 2} }
struct Emb { Base z int }

fn main() {
	other.touch()
	e := Emb{ a: 1 } println('${e.a}${e.v.n}${value.name(e.r)}${e.l[1].n}')
}
