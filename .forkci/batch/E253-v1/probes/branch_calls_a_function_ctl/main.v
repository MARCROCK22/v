@[generated]
module main

struct Thing {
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
	show(Thing{7})
	show(1)
}
