@[tagged]
struct Marked[T] {
	value T @[first]
}

fn main() {
	$for a in Marked[map[string]int].attributes {
		println(a.name)
	}
	$for f in Marked[map[string]int].fields {
		println(f.attrs)
	}
	$for a in Marked[[3]int].attributes {
		println(a.name)
	}
}
