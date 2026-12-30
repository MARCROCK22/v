struct Node {
mut:
	name string = 'node'
	next map[string]Node
}

fn main() {
	nodes := map[string]Node{}
	println(nodes['a'].next['b'].name)
}
