import left
import right

type Both = left.Item | right.Item

fn show(b Both) string {
	$for v in Both.variants {
		if b is v {
			return '${v.typ == typeof[right.Item]().idx} ${b.text()}'
		}
	}
	return 'none'
}

fn main() {
	println(show(left.Item{}))
	println(show(right.Item{}))
}
