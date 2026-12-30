import m

enum Level {
	a = m.size
	b
}

fn main() {
	$for v in Level.values {
		println("${v.name} ${int(v.value)}")
	}
}
