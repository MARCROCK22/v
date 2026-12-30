import lib

type Num = u8

fn Num.new() Num {
	return Num(1)
}

fn main() {
	println(lib.f())
	println(Num.new())
}
