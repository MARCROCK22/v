fn main() {
	mut l := {
		'a': 1
	}
	mut v := &l
	show := fn (mut a &map[string]int) {
		println(a.str() == '${a}')
	}
	show(mut v)
}
