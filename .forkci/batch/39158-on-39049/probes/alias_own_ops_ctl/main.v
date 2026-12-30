import units

type MyDegree = f64

fn (a MyDegree) == (b MyDegree) bool {
	return f64(a) == f64(b) + 1
}

fn (a MyDegree) + (b MyDegree) MyDegree {
	return MyDegree(f64(a) + f64(b) + 7)
}

fn (a MyDegree) < (b MyDegree) bool {
	return f64(a) < f64(b)
}

fn main() {
	println(units.same(MyDegree(2.5), MyDegree(1.5)))
	println(units.same(MyDegree(1.25), MyDegree(1.75)))
	println(f64(units.add(MyDegree(1), MyDegree(2))))
	println(f64(units.total([MyDegree(1), MyDegree(2)])))
	println(units.less(MyDegree(1), MyDegree(2)))
}
