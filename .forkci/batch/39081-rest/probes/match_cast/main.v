type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn yes() bool {
	return true
}

fn main() {
	println(match yes() {
		true { Id(2) }
		else { Id(0) }
	})
}
