import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	mut v := Value{ n: 1 }
mut p := &v
unsafe { *p = Value{} }
q := &Value{}
println('${v.n}${q.n}')
}
