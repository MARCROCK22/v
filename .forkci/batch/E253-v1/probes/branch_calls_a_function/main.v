@[generated]
module main

struct thing {
	n int
}

fn only_here(n int) {
	println('called ${n}')
}

fn show[T](x T) {
	$if T is $struct {
		only_here(x.n)
	} $else {
		println('other')
	}
}

fn main() {
	show(thing{7})
	show(1)
}
