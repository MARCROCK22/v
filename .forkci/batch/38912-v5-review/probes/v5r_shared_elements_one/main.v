struct Item {
mut:
	n int
}

fn main() {
	shared items := [Item{1}, Item{2}]
	lock items {
		for mut x in items {
			old := x
			n := 1
			x.n = 9
			println('${old.n} ${x.n} ${n}')
		}
	}
}
