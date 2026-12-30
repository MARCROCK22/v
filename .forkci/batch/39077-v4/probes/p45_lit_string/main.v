fn named(mut s &string) {
	println(*s)
	println(s.len)
}

fn main() {
	println('-- named')
	if true {
		mut l := 'abc'
		mut v := &l
		named(mut v)
	}
	println('-- literal')
	if true {
		mut l := 'abc'
		mut v := &l
		f := fn (mut s &string) {
			println(*s)
			println(s.len)
		}
		f(mut v)
	}
}
