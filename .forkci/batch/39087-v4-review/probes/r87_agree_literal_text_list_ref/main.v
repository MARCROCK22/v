fn main() {
	mut l := ['a']
	mut v := &l
	show := fn (mut a &[]string) {
		println(a.str() == '${a}')
	}
	show(mut v)
}
