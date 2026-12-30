type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Box {
	id &Id
}

fn (i &Id) text() string {
	return '${*i}'
}

fn main() {
	x := Id(7)
	p := &x
	println('local ${*p}')
	println('str ${(*p).str()}')
	b := Box{p}
	println('field ${*b.id}')
	println('receiver ${x.text()}')
	y := *p
	println('copy ${y}')
	println('concat ' + (*p).str())
}
