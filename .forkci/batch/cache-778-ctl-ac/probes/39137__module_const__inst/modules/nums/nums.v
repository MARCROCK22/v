module nums

pub const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

pub fn show() {
	println(saved)
	for x in saved {
		println(x)
	}
}
