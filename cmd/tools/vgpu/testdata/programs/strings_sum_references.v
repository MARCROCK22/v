struct Leaf {
	n int
}

struct Pair {
	left  &Tree = unsafe { nil }
	right &Tree = unsafe { nil }
}

type Tree = Leaf | Pair

const four = Leaf{4}

fn sum(t &Tree) int {
	return match t {
		Leaf { t.n }
		Pair { sum(t.left) + sum(t.right) }
	}
}

fn main() {
	a := &Tree(Pair{
		left:  &Tree(four)
		right: &Tree(Pair{
			left:  &Tree(Leaf{2})
			right: &Tree(four)
		})
	})
	println(sum(a))
}
