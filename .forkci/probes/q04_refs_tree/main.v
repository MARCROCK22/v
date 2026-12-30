struct Tree {
	n    int
	next &Tree = unsafe { nil }
}

fn (a Tree) == (b Tree) bool {
	return a.n == b.n
}

fn same_fields[T](a T, b T) string {
	mut s := ''
	$for f in T.fields {
		r := a.$(f.name) == b.$(f.name)
		s += '${f.name} ${r};'
	}
	return s
}

fn main() {
	// USED: _ = Tree{n: 1} == Tree{n: 2}
	a := Tree{1, &Tree{
		n: 2
	}}
	b := Tree{1, &Tree{
		n: 2
	}}
	println(same_fields(a, b))
	println(same_fields(Tree{ n: 1 }, Tree{ n: 1 }))
}
