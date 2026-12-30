const size = 4

enum Level {
	a = size
	b
}

fn main() {
	$for v in Level.values {
		println("${v.name} ${int(v.value)}")
	}
}
