module calc

const plus = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

struct Ops {
	inc fn (int) int = double
}

fn double(n int) int {
	return n * 2
}

pub fn get() string {
	o := Ops{}
	return '${o.inc(4)} ${plus(4)}'
}
