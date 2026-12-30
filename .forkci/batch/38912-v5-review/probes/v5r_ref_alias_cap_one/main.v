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
	f := fn [mut x, a, b] () {
		old := x
		n := 1
		x = unsafe { Ref(b) }
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
