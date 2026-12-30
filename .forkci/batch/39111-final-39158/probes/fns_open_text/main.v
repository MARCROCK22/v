import mid
import value
import other

fn main() {
	println(other.f())
	b := mid.wrap(3)
	println(b.v)
	println(mid.open(value.Box[string]{ v: 'a' }))
}
