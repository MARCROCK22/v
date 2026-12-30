import m

const limit = 2

fn main() {
	println(m.get())
	for i in 0 .. limit {
		println(i)
	}
	println('abcd'[..limit])
}
