module main

struct Qst {
mut:
	x int
}

fn (q Qst) get() int {
	return q.x
}

interface Ifc {
	get() int
}

type Sum = int | string
type Id = int
type Fun = fn () int

enum Enm {
	a
	b
}

struct Box {}











fn two[T, U](x T, y U) string {
	return '${T.name},${U.name}:${x},${y}'
}


struct Pair[T] {
	v T
}




fn (b Box) two[T, U](x T, y U) string {
	return '${T.name},${U.name}:${x},${y}'
}

struct Hold[T] {
	h T
}





fn run[T](zz T) {
mut m := {
'k': zz
}
for _, mut o in m {
println(two('z', o))
println(two(o, 'z'))
}
}
fn first() {
mut o := 3
println(two('z', o))
println(two(o, 'z'))
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
