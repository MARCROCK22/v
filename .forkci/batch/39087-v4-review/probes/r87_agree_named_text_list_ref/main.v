fn show(mut a &[]string) {
	println(a.str() == '${a}')
}

fn main() {
	mut l := ['a']
	mut v := &l
	show(mut v)
}
