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








struct Pair[T] {
	v T
}


fn (b Box) show[T](x T) string {
	return '${T.name}:${x}'
}



struct Hold[T] {
	h T
}





fn first() {
mut o := Ifc(Qst{
x: 5
})
println(Box{}.show(dump(o)))
}

fn second() {
mut arr := [Ifc(Qst{
x: 5
})]
for mut o in arr {
println(Box{}.show(dump(o)))
}
}

fn main() {
first()
println('----')
second()
}
