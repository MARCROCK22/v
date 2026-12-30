struct P {
	x int
}

fn part[T](s T, p P) string {
	x := p[0..1]
	return '${s} ${x}'
}

fn main() {
	println(part(1, P{1}))
}
