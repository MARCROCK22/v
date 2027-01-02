module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn next(n int) Id {
	return Id(n + 1)
}

pub fn show() {
	println(next(6))
	println('${next(6)}')
	x := next(7)
	println(x)
}
