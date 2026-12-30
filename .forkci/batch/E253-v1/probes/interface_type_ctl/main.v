@[generated]
module main

struct Thing {
	n int
}

interface Sized {
	size() int
}

fn (t Thing) size() int {
	return t.n
}

fn show[T](x T) {
	$if T is Sized {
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
	show(Thing{1})
	show(1)
}
