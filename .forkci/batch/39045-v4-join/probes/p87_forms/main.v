fn show(mut a []int) {
	s := a.str()
	println(s)
	println(a.str().len)
	println(a.str() + '!')
	println('${a.str()}')
	println((a).str())
	println([a.str()])
	println(a.str() == '[1, 2]')
	println(a.clone().str())
	println(a[..1].str())
}

fn main() {
	mut a := [1, 2]
	show(mut a)
}
