struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

struct Leaf {
	size int
}

struct Branch {
	left int
}

type Node = Branch | Leaf

fn show(item &Limits) {
	{
		limits := Node(Leaf{
			size: 7
		})
		if limits !is Leaf {
			return
		}
		println(limits.size)
	}
	println(limits.size + item.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
