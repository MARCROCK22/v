fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Text {
	t ?[]int
}

fn first[T](a []T) T {
	return a[0]
}

fn run(h Text) {
	if h.t != none {
		println(first(h.t))
	}
}

fn main() {
	run(Text{
			t: [1]
		})
}
