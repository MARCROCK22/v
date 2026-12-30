import names
import right

type Any = names.Item | int

fn show(a Any) string {
	return match a {
		names.Item { 'item ${a.b}' }
		int { 'int ${a}' }
	}
}

fn main() {
	println(show(names.Item(right.Item{ b: 3 })))
	println(show(right.Item{}))
	println(show(4))
}
