import mid
import other

fn main() {
	assert other.f() == 0
	println(mid.deep(mid.Box[mid.Box[int]]{ v: mid.Box[int]{ v: 3 } }))
}
