type Any = int | string

fn named(mut v &Any) {
	if v is int {
		println(v)
	}
	println(*v)
}

fn main() {
	println('-- named')
	if true {
		mut l := Any(3)
		mut v := &l
		named(mut v)
	}
	println('-- literal')
	if true {
		mut l := Any(3)
		mut v := &l
		f := fn (mut v &Any) {
			if v is int {
				println(v)
			}
			println(*v)
		}
		f(mut v)
	}
}
