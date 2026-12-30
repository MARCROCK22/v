module lib

pub type Num = int

pub fn Num.new() Num {
	return Num(4)
}

pub fn f() int {
	return int(Num.new())
}
