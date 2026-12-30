import json2

fn run[T](o ?T) {
	if o != none {
		println(json2.encode(o))
	}
}

fn main() {
	run(?int(3))
	run(?[]int([1, 2]))
}
