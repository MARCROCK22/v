struct Id {
	n int
}

fn (i Id) str() string {
	return 'Id(${i.n})'
}

fn main() {
	m := {
		'k': Id{2}
	}
	println(m)
}
