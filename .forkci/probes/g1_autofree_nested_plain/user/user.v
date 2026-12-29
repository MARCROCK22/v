module user

import plain

fn id(x plain.Item) plain.Item {
	return plain.Item{x.n + 1}
}

pub fn run(n int) int {
	return both(id(id(plain.Item{n})))
}

fn both(x plain.Item) int {
	return x.n
}
