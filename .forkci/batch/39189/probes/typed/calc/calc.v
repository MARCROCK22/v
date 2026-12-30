module calc

pub type Op = fn (int) int

pub const inc = Op(add_thousand)

fn add_thousand(n int) int {
	return n + 1000
}
