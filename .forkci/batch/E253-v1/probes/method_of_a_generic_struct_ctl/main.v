@[generated]
module main

struct Thing {
	n int
}

struct Holder[T] {
	x T
}

fn (h Holder[T]) show() {
	$if T is $struct {
		println('struct')
	} $else {
		println('other')
	}
}

fn hold[T](x T) Holder[T] {
	return Holder[T]{
		x: x
	}
}

fn main() {
	hold(Thing{1}).show()
	hold(1).show()
}
