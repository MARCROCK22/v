struct Itsunknown {
	n int
}

fn find(n int) ?Itsunknown {
	return Itsunknown{n}
}

fn main() {
	item := find(2) or { return }
	println(item.n)
	mut items := map[string]Itsunknown{}
	items['a'] = item
	println(items['a'].n)
}
