struct Own {
	n int
}

fn (o Own) str() string {
	return 'own ${o.n}'
}

struct Plain {
	n int
}

fn main() {
	mut list := [Plain{1}]
	for mut x in list {
		println((x).str())
		println((x).str() == x.str())
	}
}
