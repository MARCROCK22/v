module ids

pub struct Inner {
pub:
	n int
}

pub type Box = Inner

pub fn (b Box) str() string {
	return 'ids-box(${b.n})'
}

pub fn run() {
	println(Box{ n: 7 })
	println('${Box{ n: 8 }}')
	println(Box{ n: 9 }.str())
	x := Box{ n: 10 }
	println(x)
}
