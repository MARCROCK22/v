import ids

type Node = string

fn (n Node) str() string {
	return 'main-node(${string(n)})'
}

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	ids.run()
	println(Node('a'))
	println(Id('b'))
}
