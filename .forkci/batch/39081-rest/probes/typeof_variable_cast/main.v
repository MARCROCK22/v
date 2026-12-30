type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	x := Id(2)
	println(typeof(x).name)
}
