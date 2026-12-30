fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Box[T] {
	v []T
}

fn run(o ?Box[int]) {
	if o != none {
		show(o.v[0])
	}
}

fn main() {
	run(?Box[int](Box[int]{
				v: [3]
			}))
}
