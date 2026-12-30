import time

fn f(a time.Time, b time.Time) string {
	c := a - b
	return '${c.milliseconds()} ${typeof(c).name}'
}

fn main() {
	t := time.unix(100)
	println(f(t.add(2 * time.second), t))
}
