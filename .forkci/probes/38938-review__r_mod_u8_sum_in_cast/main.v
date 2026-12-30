import m

enum Level {
	e_sum = m.sum
	e_back = m.back
}

fn main() {
	println("${int(Level.e_sum)} ${int(Level.e_sum) == int(m.sum)}")
	println("${int(Level.e_back)} ${int(Level.e_back) == int(m.back)}")
}
