import left
import right

type Both = left.Item | right.Kind | right.Box[int]

fn show(b Both) string {
	return match b {
		left.Item { 'item ${b.a}' }
		right.Kind { 'kind ${b}' }
		right.Box[int] { 'box ${b.value}' }
	}
}

fn main() {
	println(show(left.Item{}))
	println(show(right.Kind.low))
	println(show(right.Box[int]{ value: 3 }))
}
