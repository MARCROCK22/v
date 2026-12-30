module user

import plain

fn id(x plain.Item) plain.Item {
	return plain.Item{x.n + 1}
}

pub fn run(n int) int {
	return id(plain.Item{n}).n
}
