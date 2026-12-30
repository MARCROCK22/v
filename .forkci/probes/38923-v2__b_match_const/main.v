fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

const one = V{1}

fn main() {
	v := V{1}
	match v {
		one { println('one') }
		else { println('else') }
	}
}
