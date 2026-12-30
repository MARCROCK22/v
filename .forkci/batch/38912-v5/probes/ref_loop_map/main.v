struct Item {
mut:
	n int
}

fn (i &Item) twice() int {
	return i.n * 2
}

fn number(i &Item) int {
	return i.n
}

fn same(i &Item) &Item {
	return unsafe { i }
}

fn main() {
	mut items := {
		'a': &Item{
			n: 1
		}
	}
	for _, mut item in items {
		old, step := item, 10
		item.n += step
		println(old.n)
	}
	last := items['a'] or { return }
	println(last.n)
}
