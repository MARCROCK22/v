fn show(mut a &map[string]int) {
	println(a.str() == '${a}')
}

fn main() {
	mut l := {
		'a': 1
	}
	mut v := &l
	show(mut v)
}
