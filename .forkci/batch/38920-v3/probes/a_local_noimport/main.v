module main



struct Pair {
mut:
	size int
}

fn (p Pair) total() int {
	return (p).size * 2
}

fn (mut p Pair) inc() {
	(p).size++
}

fn main() {
	m := Pair{3}
	println((m).size)
	println((m).total())
	mut k := Pair{1}
	(k).size = 8
	println((k).size)
	(k).inc()
	println(((k)).size)
	mut arr := [3, 1, 2]
	(arr).sort()
	println((arr).len)
	println((arr)[0])
	p := &k
	println((p).size)
}
