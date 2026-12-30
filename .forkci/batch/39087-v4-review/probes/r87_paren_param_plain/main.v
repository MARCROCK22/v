struct Own {
	n int
}

fn (o Own) str() string {
	return 'own ${o.n}'
}

struct Plain {
	n int
}

fn show(mut x Plain) {
	println((x).str())
	println((x).str() == x.str())
}

fn main() {
	mut v := Plain{1}
	show(mut v)
}
