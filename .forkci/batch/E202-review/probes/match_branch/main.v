import m

const limit = 10

fn main() {
	println(m.get())
	n := 10
	match n {
		limit { println('yes') }
		else { println('no') }
	}
}
