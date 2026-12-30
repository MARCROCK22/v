@[generated]
module main

struct Thing {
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
	println(kind(Thing{1}))
	println(kind(1))
}
