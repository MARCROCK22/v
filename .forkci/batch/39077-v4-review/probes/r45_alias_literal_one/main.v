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
	mut x := unsafe { Ref(a) }
	run := fn (mut x Ref, other Ref) {
		old := x
		n := 1
		x = unsafe { other }
		println('${show(old)} ${show(x)} ${n}')
	}
	run(mut x, unsafe { Ref(b) })
	println(show(x))
}
