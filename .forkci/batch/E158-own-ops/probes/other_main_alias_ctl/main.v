import lib

type MyPoint = int

fn (a MyPoint) + (b MyPoint) MyPoint {
	return MyPoint(int(a) + int(b) + 10)
}

fn (a MyPoint) - (b MyPoint) MyPoint {
	return MyPoint(int(a) - int(b) - 21)
}

fn main() {
	println(int(lib.f(MyPoint(1), MyPoint(2))))
}
