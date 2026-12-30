struct Item {
	n int
}

fn run[T](mut x T, other T) T {
	old := x
	n := 1
	x = unsafe { other }
	if n != 1 {
		return other
	}
	return old
}

fn main() {
	a := &Item{1}
	b := &Item{2}
	mut p := unsafe { a }
	old := run[&Item](mut p, b)
	println('${old.n} ${p.n}')
	mut i := Item{1}
	before := run[Item](mut i, Item{2})
	println('${before.n} ${i.n}')
}
