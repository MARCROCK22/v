import left as one
import right as two

type Both = two.Item | one.Item

fn show(b Both) string {
	return match b {
		two.Item { 'b ${b.b}' }
		one.Item { 'a ${b.a}' }
	}
}

fn main() {
	println(show(two.Item{}))
	println(show(one.Item{}))
}
