import mid
import value
import other

fn main() {
	assert other.f() == 0
	b := mid.wrap(3)
	println(b.v + b.k)
	println(mid.open(b))
	println(mid.open(value.Box[string]{ v: 'a' }))
	println(mid.all([b, b]))
}
