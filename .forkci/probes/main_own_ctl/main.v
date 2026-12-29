import mid
import other
import value

struct Value { n int = 5 }

type Real = bool | string

fn name(r Real) string {
return match r { bool { 'bool' } string { 'string' } } }

fn main() {
	other.touch()
	a, b := mid.both(Value{ n: 1 })
println('${Value{}.n}${mid.zero[Value]().n}${mid.many[Value]()[1].n}${a.n}${b.n}${mid.mixed[Value]()}${name(Real{})}${name(mid.zero[Real]())}${mid.box[Value]().v.n}')
}
