module user

import generics

fn id(x generics.Item) generics.Item {
	return generics.Item{x.n + 1}
}

pub fn run(n int) int {
	return id(generics.Item{n}).n
}
