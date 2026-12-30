fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

struct Holder {
mut:
	o ?int
	all []?int
}

struct Node {
	n    int
	next ?&Node
}

fn name_of[T](x T) string {
	return T.name
}

fn run(a Node) {
	next := a.next
	if next != none {
		println(name_of(next))
		println(id(next).n)
	}
}

fn main() {
	run(Node{
		n: 1
		next: &Node{
			n: 2
		}
	})
}
