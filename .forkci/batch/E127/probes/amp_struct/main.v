struct Node {
	n int
}

fn get(flag bool) &Node {
	mut calls := 0
	value := if flag {
		calls = 3
		&Node{
			n: 1
		}
	} else {
		&Node{
			n: 2
		}
	}
	println(calls)
	return value
}

fn main() {
	println(get(true).n)
	println(get(false).n)
}
