import left
import right

type Any = left.Box[int] | right.Box[int]

fn show(a Any) string {
	return match a {
		left.Box[int] { 'left ${a.value}' }
		right.Box[int] { 'right ${a.count} ${a.value}' }
	}
}

fn main() {
	println(show(left.Box[int]{ value: 4 }))
	println(show(right.Box[int]{ value: 5 }))
}
