fn main() {
	mut l := [1, 2]!
	mut v := unsafe { &l }
	mut refs := [v]
	for mut a in refs {
		println(a.str() == '${a}')
	}
}
