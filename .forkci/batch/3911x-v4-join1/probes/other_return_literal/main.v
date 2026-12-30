import mid
import value
import other

fn main() {
	assert other.f() == 0
	assert value.Box[int]{}.v == 0
	println(mid.wrap(3).v)
}
