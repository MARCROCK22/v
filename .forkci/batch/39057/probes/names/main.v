import left
import right

type Both = left.Item | right.Item

fn main() {
	for b in [Both(left.Item{}), Both(right.Item{})] {
		println('${b.type_name()} ${b}')
	}
}
