fn id[T](x T) T {
	return x
}

struct Box[T] {
	item T
}

fn (b Box[T]) show() string {
	mut out := ''
	if out == '' {
		v := [b.item]
		w := id(v)
		out += '${w}'
	}
	v, n := b.item, 2
	y := id(v)
	z := id(n)
	return '${out} ${y} ${z}'
}

fn main() {
	println(Box[int]{1}.show())
	println(Box[string]{'s'}.show())
}
