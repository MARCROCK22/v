import time

fn main() {
	a := 2 * time.second
	b := time.second * 2
	c := time.second + time.millisecond
	println(a)
	println(b)
	println(c)
	println('${2 * time.second}')
	println(typeof(a).name)
	println(typeof(b).name)
}
