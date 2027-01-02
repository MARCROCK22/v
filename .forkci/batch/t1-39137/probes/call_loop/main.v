const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	for x in saved {
		println(x)
	}
	for i, x in saved {
		println('${i} ${x}')
	}
	for i in 0 .. saved.len {
		println(saved[i])
	}
}
