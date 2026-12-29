import mid
import other
import value { Value, Real }

fn zero[T]() T {
return T{} }
fn many[T]() []T {
return []T{len: 2} }

fn main() {
	other.touch()
	println('${zero[Value]().n}${value.name(zero[Real]())}${many[Value]()[1].n}${zero[[]Value]().len}${zero[map[string]Value]()["x"].n}${mid.zero[Value]().n}${value.name(mid.zero[Real]())}${mid.many[Value]()[1].n}${mid.box[Value]().v.n}')
}
