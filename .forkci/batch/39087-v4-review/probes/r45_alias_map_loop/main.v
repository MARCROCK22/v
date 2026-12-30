struct Item {
	n int
}

type Ref = &Item

fn show(v Ref) string {
	return '${v.n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut xs := {
		'k': unsafe { Ref(a) }
	}
	for _, mut x in xs {
		old, n := x, 1
		x = unsafe { Ref(b) }
		println('${show(old)} ${show(x)} ${n}')
	}
}
