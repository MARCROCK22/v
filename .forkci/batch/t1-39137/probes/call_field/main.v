const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

struct Box {
	p [2]int
}

fn main() {
	b := Box{
		p: saved
	}
	println(b.p)
	println(b)
}
