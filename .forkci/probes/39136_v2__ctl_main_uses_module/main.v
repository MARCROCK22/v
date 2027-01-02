import ids

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	x := ids.Id(7)
	y := Id(4)
	println(x)
	println('${x} ${y}')
	println(ids.Id(8))
	println(y)
}
