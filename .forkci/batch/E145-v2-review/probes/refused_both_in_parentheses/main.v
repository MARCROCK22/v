fn both[T](a ?T, b ?T) int {
	x := a or { return 0 }
	y := b or { return 1 }
	return if typeof(x).name == typeof(y).name { 2 } else { 3 }
}

fn main() {
	println(both((none), (none)))
}
