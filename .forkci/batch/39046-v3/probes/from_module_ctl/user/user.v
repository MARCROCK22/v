module user

import calc

fn add_thousand(n int) int {
	return n + 7
}

pub fn get() int {
	return calc.inc(1) * 10000 + add_thousand(1)
}
