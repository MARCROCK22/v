import time

type Duration = int

fn (d Duration) str() string {
	return 'main ${int(d)}'
}

fn main() {
	x := time.Duration(1500 * time.millisecond)
	println(x)
	println('${x + x}')
	println(x.str())
	println(Duration(4))
}
