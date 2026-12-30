struct Item {
	n int
}

type Node = &Item | []int | string

fn main() {
	mut xs := [Node(&Item{4}), Node([1, 2]), Node('ab')]
	for mut x in xs {
		if mut x is &Item {
			old := x
			n := 1
			println(old.n + n)
		}
		if mut x is []int {
			old := x
			n := 1
			x << 3
			println('${old} ${n} ${x}')
		}
		if mut x is string {
			old := x
			n := 1
			println('${old} ${n}')
		}
	}
}
