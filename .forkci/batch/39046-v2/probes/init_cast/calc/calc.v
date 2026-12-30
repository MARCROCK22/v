module calc

type Op = fn (int) int

const inc = Op(add_thousand)

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() int {
	return inc(1)
}
