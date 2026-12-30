import left
import right

type Both = left.Item | right.Item

fn main() {
	x := Both(left.Item{3})
	y := Both(right.Item{ b: 4 })
	println('${x is left.Item} ${x is right.Item} ${x !is right.Item}')
	println('${y is left.Item} ${y is right.Item} ${y !is left.Item}')
	println((x as left.Item).a + (y as right.Item).b)
	if y is right.Item {
		println(y.name)
	}
	if x !is right.Item {
		println('not right')
	}
}
