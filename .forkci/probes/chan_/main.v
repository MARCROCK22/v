import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	ch := chan Value{cap: 2} ch <- Value{} v := <-ch ch.close() w := <-ch or { Value{} } println('${v.n}${w.n}')
}
