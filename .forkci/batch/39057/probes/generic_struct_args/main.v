import left
import right

struct Box[T] {
	value T
}

type Any = Box[left.Item] | Box[right.Item]

fn show(a Any) string {
	return match a {
		Box[left.Item] { 'left ${a.value.a}' }
		Box[right.Item] { 'right ${a.value.b}' }
	}
}

fn main() {
	println(show(Box[left.Item]{ value: left.Item{4} }))
	println(show(Box[right.Item]{ value: right.Item{ b: 5 } }))
}
