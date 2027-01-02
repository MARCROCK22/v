module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn first() bool {
	return true
}

pub fn show() {
	x := if first() { Id(7) } else { Id(8) }
	println(x)
	y := match first() {
		true { Id(9) }
		else { Id(1) }
	}
	println('${y}')
}
