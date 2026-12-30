import mid
import value


fn main() {
	b := mid.find(5, true)!
	println(b.v)
	c := mid.find(5, false) or { value.Box[int]{ v: 1 } }
	println(c.v)
}
