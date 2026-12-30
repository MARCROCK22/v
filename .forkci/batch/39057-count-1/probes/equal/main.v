import left
import right

type Both = left.Item | right.Item

fn main() {
	x := Both(left.Item{})
	y := Both(right.Item{})
	println('${x == y} ${x == Both(left.Item{})} ${y == Both(right.Item{})} ${y == Both(right.Item{ b: 3 })}')
}
