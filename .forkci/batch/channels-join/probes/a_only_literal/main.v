type Jobs = chan int

fn main() {
	_ = Jobs{cap: 1}
	println('done')
}
