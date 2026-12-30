import unknowns

fn plain(n int) unknowns.Item {
	return unknowns.make(n)
}

fn option(n int) ?unknowns.Item {
	item := unknowns.make(n)
	return item
}

fn result(n int) !unknowns.Item {
	return unknowns.make(n)
}

fn main() {
	println(plain(1).n)
	if item := option(2) {
		println(item.n)
	}
	if item := result(3) {
		println(item.n)
	}
}
