module calc

pub fn inc(n int) int {
	return add_thousand(n)
}

fn add_thousand(n int) int {
	return n + 1000
}

fn add_one(n int) int {
	return n + 1
}

fn pick(big bool) fn (int) int {
	return if big { add_thousand } else { add_one }
}
