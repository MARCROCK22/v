type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) half() int {
	return int(i) / 2
}

fn main() {
	a := Id(4)
	println((a * 2).half())
	b := a * 2
	println(b.half())
	c := 2 * a
	println(c.half())
}
