type Any = int | string

fn (v Any) tag(x int) string {
	return '${x}'
}

fn main() {
	v := Any(1)
	f := v.tag
	println(f(5))
}
