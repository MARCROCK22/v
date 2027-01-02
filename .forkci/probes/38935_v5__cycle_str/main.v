type Outer = []Inner

type Inner = []Outer

fn (o Outer) str() string {
	return 'outer ${o.len}'
}

fn main() {
	x := Outer([]Inner{})
	println(x)
	println('${x}')
	y := [x]
	println('${y}')
}
