import lib

struct P {
	n int
}

fn (p P) str() string {
	return 'P${p.n}'
}

fn main() {
	println(lib.kinds([1]))
	println(lib.kinds([P{2}]).len)
}
