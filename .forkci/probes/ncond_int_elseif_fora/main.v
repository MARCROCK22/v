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





struct H {
	f ?int
}








struct Hn {
	f int
}

fn gshow[T](x T) string {
	return '${T.name}:${x}'
}







fn first() {
mut o := ?int(3)
if o == none {
println(1)
} else if gshow(o).len > 90 {
println(2)
} else {
println(gshow(o))
}
}

fn second() {
mut arr := [?int(3)]
for mut o in arr {
if o == none {
println(1)
} else if gshow(o).len > 90 {
println(2)
} else {
println(gshow(o))
}
}
}

fn main() {
first()
println('----')
second()
}
