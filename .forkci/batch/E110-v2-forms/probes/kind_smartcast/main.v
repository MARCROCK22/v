fn first() int {
	return 3
}

struct Box {
	n int = first()
}

type Value = int | string

fn show(first Value) {
	if first is string {
		println('${first} ${Box{}.n}')
	}
	match first {
		int { println(first) }
		else {}
	}
}

fn main() {
	show('text')
	show(5)
}
