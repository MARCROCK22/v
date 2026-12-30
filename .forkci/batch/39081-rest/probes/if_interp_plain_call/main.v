type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn yes() bool {
	return true
}

fn make() Id {
	return Id(2)
}

fn main() {
	println('${if yes() { make() } else { Id(0) }}')
}
