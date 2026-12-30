import time

fn f[T](a T, b T) string {
	c := a - b
	return '${c.milliseconds()} ${typeof(c).name}'
}

fn main() {
	t := time.unix(100)
	println(f(t.add(2 * time.second), t))
}
