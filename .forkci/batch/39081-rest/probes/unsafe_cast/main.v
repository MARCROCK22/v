type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	println(unsafe { Id(2) })
}
