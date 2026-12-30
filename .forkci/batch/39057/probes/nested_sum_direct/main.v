import left
import right

type Inner = left.Item | int
type Outer = right.Item | Inner

fn main() {
	o := Outer(Inner(left.Item{6}))
	if o is left.Item {
		println('left ${o.a}')
	} else {
		println('no')
	}
}
