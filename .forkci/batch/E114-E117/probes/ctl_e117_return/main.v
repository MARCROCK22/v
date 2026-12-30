import knowns

fn plain(n int) knowns.Item {
	return knowns.make(n)
}

fn option(n int) ?knowns.Item {
	item := knowns.make(n)
	return item
}

fn result(n int) !knowns.Item {
	return knowns.make(n)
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
