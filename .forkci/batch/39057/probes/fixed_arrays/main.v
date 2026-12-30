import left
import right

type Any = [2]left.Item | [2]right.Item

fn show(a Any) string {
	return match a {
		[2]left.Item { 'left ${a[1].a}' }
		[2]right.Item { 'right ${a[1].b}' }
	}
}

fn main() {
	println(show([left.Item{}, left.Item{3}]!))
	println(show([right.Item{}, right.Item{ b: 4 }]!))
}
