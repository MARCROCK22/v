@[generated]
module main

struct thing {
	n int
}

interface sized {
	size() int
}

fn (t thing) size() int {
	return t.n
}

fn show[T](x T) {
	$if T is sized {
		println('sized')
	} $else {
		println('other')
	}
	$if T is $interface {
		println('interface')
	} $else {
		println('no interface')
	}
}

fn main() {
	show(thing{1})
	show(1)
}
