module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn run() {
	f := fn () Id {
		return Id(7)
	}
	x := f()
	println(x)
	println(f())
}
