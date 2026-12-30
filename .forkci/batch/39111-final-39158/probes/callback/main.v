import mid
import value


fn main() {
	println(mid.each([value.Box[int]{ v: 5 }], fn (b value.Box[int]) int {
		return b.k + b.v
	}))
}
