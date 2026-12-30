import left
import right

type Both = left.Item | right.Item

fn (b Both) describe() string {
	return match b {
		left.Item, right.Item { b.text() }
	}
}

fn main() {
	println(Both(left.Item{}).describe())
	println(Both(right.Item{}).describe())
	y := Both(right.Item{})
	if y is right.Item {
		read := fn [y] () string {
			return y.text()
		}
		println(read())
	}
}
