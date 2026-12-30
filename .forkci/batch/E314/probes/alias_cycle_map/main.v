type Tree = map[string]Trees
type Trees = []Tree

fn trees() []Tree {
	return []Tree{}
}

fn main() {
	println(trees())
	x := trees()
	println('${x}')
}
