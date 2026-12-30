module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn (i Id) twice() Id {
	return Id(int(i) * 2)
}

pub fn show() {
	x := Id(7)
	println(x.twice())
	println('${x.twice()}')
	println(Id(4).twice())
}
