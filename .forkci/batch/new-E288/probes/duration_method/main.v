import time

fn main() {
	d := 2 * time.second
	println(d)
	println(typeof(d).name)
	println(d.milliseconds())
}
