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
	println(MyDegree(2) == MyDegree(1))
	println(units.run())
}
