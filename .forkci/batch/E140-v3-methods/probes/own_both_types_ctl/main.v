import lib

struct MyPoint {
	x int
}

fn (a MyPoint) + (b MyPoint) MyPoint {
	return MyPoint{a.x + b.x}
}

fn (a MyPoint) - (b MyPoint) MyPoint {
	return MyPoint{a.x - b.x}
}

fn (p MyPoint) next() MyPoint {
	return MyPoint{p.x + 10}
}

fn (p MyPoint) pair() []MyPoint {
	return [p, p.next()]
}

fn (p MyPoint) maybe() ?MyPoint {
	return if p.x > 0 { p.next() } else { none }
}

fn (p MyPoint) both() map[string]MyPoint {
	return {
		'a': p
		'b': p.next()
	}
}

fn (p MyPoint) three() [3]MyPoint {
	return [p, p.next(), p]!
}

fn main() {
	println(lib.own())
	println(lib.f(MyPoint{1}, MyPoint{2}))
	println(lib.f(lib.Point{'a'}, lib.Point{'b'}))
}
