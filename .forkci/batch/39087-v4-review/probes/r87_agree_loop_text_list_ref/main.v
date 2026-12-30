fn main() {
	mut l := ['a']
	mut v := &l
	mut refs := [v]
	for mut a in refs {
		println(a.str() == '${a}')
	}
}
