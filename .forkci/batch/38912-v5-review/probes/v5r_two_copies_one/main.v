struct Item {
	n int
}

fn main() {
	mut xs := [Item{1}, Item{2}]
	for mut x in xs {
		old := x
		same := x
		x = Item{9}
		println('${old.n} ${same.n} ${x.n}')
	}
}
