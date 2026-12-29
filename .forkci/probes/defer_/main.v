import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	mut v := Value{ n: 1 }
defer {
v = Value{}
println(v.n) }
if v.n == 1 {
println(v.n)
return }
println('no')
}
