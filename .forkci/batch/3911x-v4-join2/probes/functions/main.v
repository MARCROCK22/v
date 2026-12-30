import mid
import value

fn main() {
	b := mid.wrap(3)
	println(b.v + b.k)
	println(mid.open(b))
	println(mid.open(value.Box[string]{ v: 'a' }))
	println(mid.all([b, b]))
}
