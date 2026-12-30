type Id = int

fn (v Id) tag[T](x T) string {
	return '${int(v)}:${x}'
}

fn run(v Id) {
	f := v.tag[int]
	println(f(5))
}

fn main() {
	run(Id(3))
}
