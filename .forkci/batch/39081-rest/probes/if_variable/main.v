type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn yes() bool {
	return true
}

fn main() {
	x := if yes() { Id(2) } else { Id(0) }
	println(x)
	println('${x}')
}
