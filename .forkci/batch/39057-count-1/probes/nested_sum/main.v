import left
import right

type Inner = left.Item | int
type Outer = right.Item | Inner

fn show(o Outer) string {
	if o is right.Item {
		return 'right ${o.b}'
	}
	if o is Inner {
		if o is left.Item {
			return 'left ${o.a}'
		}
		return 'other'
	}
	return 'none'
}

fn main() {
	println(show(right.Item{}))
	println(show(Inner(left.Item{})))
	println(show(Inner(5)))
}
