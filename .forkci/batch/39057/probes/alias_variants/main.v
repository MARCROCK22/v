import left
import right

type Any = left.Id | right.Id

fn show(a Any) string {
	return match a {
		left.Id { 'left ${int(a)}' }
		right.Id { 'right ${int(a)}' }
	}
}

fn main() {
	println(show(left.Id(4)))
	println(show(right.Id(5)))
}
