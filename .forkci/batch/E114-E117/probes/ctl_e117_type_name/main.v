struct Itsknown {
	n int
}

fn find(n int) ?Itsknown {
	return Itsknown{n}
}

fn main() {
	item := find(2) or { return }
	println(item.n)
	mut items := map[string]Itsknown{}
	items['a'] = item
	println(items['a'].n)
}
