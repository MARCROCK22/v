import mid
import value

fn main() {
	println(mid.deep(value.Box[value.Box[int]]{ v: value.Box[int]{ v: 3 } }))
}
