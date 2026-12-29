import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	ch := chan Real{cap: 2}
ch <- Real{}
v := <-ch
println(value.name(v))
}
