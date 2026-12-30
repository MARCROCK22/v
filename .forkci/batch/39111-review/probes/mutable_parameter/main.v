import mid
import value


fn main() {
	mut b := value.Box[int]{ v: 5 }
	mid.set(mut b, 7)
	println(b.v)
}
