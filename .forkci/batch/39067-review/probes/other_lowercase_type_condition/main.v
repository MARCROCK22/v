@[generated]
module main

struct thing {
	n int
}

fn kind[T](x T) string {
	$if T is $struct {
		return 'struct'
	} $else {
		return 'other'
	}
}

fn main() {
	println(kind(thing{1}))
	println(kind(1))
}
