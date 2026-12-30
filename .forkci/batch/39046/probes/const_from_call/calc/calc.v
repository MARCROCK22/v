module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub const start = inc(1)
pub const list = [inc(2), inc(3)]
