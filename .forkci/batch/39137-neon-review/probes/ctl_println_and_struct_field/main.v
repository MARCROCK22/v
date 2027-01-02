struct Box {
	arr [2]int
}

fn make_pair() [2]int {
	return [42, 43]!
}

const saved = make_pair()

fn main() {
	println(saved)
	b := Box{
		arr: saved
	}
	println('${b.arr}')
}
