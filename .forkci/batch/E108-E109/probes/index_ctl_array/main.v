type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

fn main() {
	x := [Id(1)]
	println(x[0])
}
