fn slot(mut a &[]int) string {
	return a.str()
}

fn fixed_slot(mut a &[2]int) {
	println(a.str())
	println(a)
}

fn main() {
	mut a := [1, 2]
	mut p := &a
	println(slot(mut p))
	mut refs := [p]
	for mut r in refs {
		println(r.str())
	}
	mut f := [1, 2]!
	mut q := unsafe { &f }
	fixed_slot(mut q)
}
