module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub struct Box {
pub:
	n int = inc(1)
}

pub fn new() Box {
	return Box{}
}
