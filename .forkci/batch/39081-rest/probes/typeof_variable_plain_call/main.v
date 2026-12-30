type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn make() Id {
	return Id(2)
}

fn main() {
	x := make()
	println(typeof(x).name)
}
