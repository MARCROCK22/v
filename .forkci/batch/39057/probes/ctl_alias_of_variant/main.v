import names
import right

type Any = right.Item | int

fn show(a Any) string {
	return match a {
		names.Item { 'item ${a.b}' }
		int { 'int ${a}' }
	}
}

fn main() {
	println(show(right.Item{}))
	println(show(names.Item(right.Item{ b: 3 })))
	println(show(4))
	x := Any(right.Item{})
	println(x is names.Item)
}
