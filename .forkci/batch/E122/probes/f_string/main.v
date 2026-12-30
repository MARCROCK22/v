fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Text {
	t ?string
}

fn run(h Text) {
	if h.t != none {
		show(h.t)
	}
}

fn main() {
	run(Text{
			t: 'a'
		})
}
