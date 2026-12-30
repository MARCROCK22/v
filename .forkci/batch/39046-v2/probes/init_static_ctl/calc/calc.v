module calc

struct Foo {}

fn Foo.plus(n int) int {
	return n + 1000
}

const inc = Foo.plus

pub fn get() int {
	return inc(1)
}
