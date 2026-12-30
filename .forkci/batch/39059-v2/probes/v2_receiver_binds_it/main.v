type Number = int | f64

struct Holder[T] {
mut:
	items []T
}

fn (mut h Holder[T]) add(list ...T) int {
	h.items << list
	return h.items.len
}

fn (h Holder[T]) with[U Number](list ...U) string {
	return '${T.name} ${U.name} ${list.len}'
}

fn main() {
	mut h := Holder[string]{}
	println(h.add('a', 'b'))
	println(h.with(1, 2))
	println(h.with(1.5))
}
