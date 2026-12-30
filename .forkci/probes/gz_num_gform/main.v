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





fn show[T](x T) string {
	return '${T.name}:${x}'
}

fn same[T](x T) T {
	return x
}







struct Pair[T] {
	v T
}


fn (b Box) show[T](x T) string {
	return '${T.name}:${x}'
}



struct Hold[T] {
	h T
}





fn run[T](zz T) {
mut m := {
'k': zz
}
for _, mut o in m {
o++
c := same(o)
println(c + 1)
o += 2
println(c + o)
println(same(o) + 1)
println(show(o + 1))
d := dump(o)
o++
println(d)
println(d + o)
}
}
fn first() {
mut o := 3
o++
c := same(o)
println(c + 1)
o += 2
println(c + o)
println(same(o) + 1)
println(show(o + 1))
d := dump(o)
o++
println(d)
println(d + o)
}

fn second() {
run(3)
}

fn main() {
first()
println('----')
second()
}
