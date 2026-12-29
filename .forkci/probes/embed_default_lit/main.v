import mid
import other
import value { Value, Real }

struct Base {
a int = 2
v Value = Value{}
}
struct Emb {
Base = Base{ a: 5 }
z int
}

fn main() {
	other.touch()
	e := Emb{ z: 1 }
println('${e.a}${e.v.n}')
}
