import left
import right

type Any = &left.Item | &right.Item

fn show(a Any) string {
	return match a {
		&left.Item { 'left ${a.a}' }
		&right.Item { 'right ${a.b}' }
	}
}

fn main() {
	println(show(&left.Item{4}))
	println(show(&right.Item{ b: 5 }))
}
