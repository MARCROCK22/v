struct Item {
mut:
	n int
}

fn main() {
	shared x := Item{1}
	f := fn [shared x] () {
		lock x {
			old := x
			n := 1
			x.n = 9
			println('${old.n} ${x.n} ${n}')
		}
	}
	f()
}
