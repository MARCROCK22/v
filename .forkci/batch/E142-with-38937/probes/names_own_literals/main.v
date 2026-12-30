struct Box0 {
	v fn (int) int = fn (n int) int {
		return n + 100
	}
}

struct Box1 {
	v fn (int) int = fn (n int) int {
		return n + 200
	}
}

struct Box2 {
	v fn (int) int = fn (n int) int {
		return n + 300
	}
}

struct Box3 {
	v fn (int) int = fn (n int) int {
		return n + 400
	}
}

struct Box4 {
	v fn (int) int = fn (n int) int {
		return n + 500
	}
}

struct Box5 {
	v fn (int) int = fn (n int) int {
		return n + 600
	}
}

struct Box6 {
	v fn (int) int = fn (n int) int {
		return n + 700
	}
}

struct Box7 {
	v fn (int) int = fn (n int) int {
		return n + 800
	}
}

fn use0() {
	b := Box0{}
	println(b.v(4))
}

fn use1() {
	b := Box1{}
	println(b.v(4))
}

fn use2() {
	b := Box2{}
	println(b.v(4))
}

fn use3() {
	b := Box3{}
	println(b.v(4))
}

fn use4() {
	b := Box4{}
	println(b.v(4))
}

fn use5() {
	b := Box5{}
	println(b.v(4))
}

fn use6() {
	b := Box6{}
	println(b.v(4))
}

fn use7() {
	b := Box7{}
	println(b.v(4))
}

fn main() {
	use0()
	use1()
	use2()
	use3()
	use4()
	use5()
	use6()
	use7()
}
