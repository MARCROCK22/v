import mid
import value

fn main() {
	assert value.Box[int]{}.v == 0
	println(mid.wrap(3).v)
}
