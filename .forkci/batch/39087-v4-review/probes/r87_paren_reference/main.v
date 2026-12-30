struct Own {
	n int
}

fn (o Own) str() string {
	return 'own ${o.n}'
}

struct Plain {
	n int
}

fn show(p &Own) {
	println((p).str() == p.str())
}

fn main() {
	show(&Own{1})
	q := &Plain{1}
	println((q).str() == q.str())
}
