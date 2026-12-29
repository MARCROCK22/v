module user

import generics

fn id(x generics.Item) generics.Item {
	return generics.Item{x.n + 1}
}

pub fn run(n int) int {
	return both(id(id(generics.Item{n})))
}

fn both(x generics.Item) int {
	return x.n
}
