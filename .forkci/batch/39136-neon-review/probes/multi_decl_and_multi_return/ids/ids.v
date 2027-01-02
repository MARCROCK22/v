module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn pair() (Id, Id) {
	return Id(7), Id(8)
}

pub fn run() {
	a, b := Id(1), Id(2)
	println('${a} ${b}')
	c, d := pair()
	println('${c} ${d}')
}
