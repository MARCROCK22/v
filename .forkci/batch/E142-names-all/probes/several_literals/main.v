struct Box1 {
	a fn (int) int = fn (n int) int {
		return n + 100
	}
	b fn (int) int = fn (n int) int {
		return n + 150
	}
}

struct Box2 {
	a fn (int) int = fn (n int) int {
		return n + 200
	}
	b fn (int) int = fn (n int) int {
		return n + 250
	}
}

struct Box3 {
	a fn (int) int = fn (n int) int {
		return n + 300
	}
	b fn (int) int = fn (n int) int {
		return n + 350
	}
}

struct Box4 {
	a fn (int) int = fn (n int) int {
		return n + 400
	}
	b fn (int) int = fn (n int) int {
		return n + 450
	}
}

struct Box5 {
	a fn (int) int = fn (n int) int {
		return n + 500
	}
	b fn (int) int = fn (n int) int {
		return n + 550
	}
}

struct Box6 {
	a fn (int) int = fn (n int) int {
		return n + 600
	}
	b fn (int) int = fn (n int) int {
		return n + 650
	}
}

struct Box7 {
	a fn (int) int = fn (n int) int {
		return n + 700
	}
	b fn (int) int = fn (n int) int {
		return n + 750
	}
}

struct Box8 {
	a fn (int) int = fn (n int) int {
		return n + 800
	}
	b fn (int) int = fn (n int) int {
		return n + 850
	}
}

fn use1() int {
	x := Box1{}
	y := Box1{}
	return x.a(1) * 1000 + y.b(1)
}

fn use2() int {
	x := Box2{}
	y := Box2{}
	return x.a(1) * 1000 + y.b(1)
}

fn use3() int {
	x := Box3{}
	y := Box3{}
	return x.a(1) * 1000 + y.b(1)
}

fn use4() int {
	x := Box4{}
	y := Box4{}
	return x.a(1) * 1000 + y.b(1)
}

fn use5() int {
	x := Box5{}
	y := Box5{}
	return x.a(1) * 1000 + y.b(1)
}

fn use6() int {
	x := Box6{}
	y := Box6{}
	return x.a(1) * 1000 + y.b(1)
}

fn use7() int {
	x := Box7{}
	y := Box7{}
	return x.a(1) * 1000 + y.b(1)
}

fn use8() int {
	x := Box8{}
	y := Box8{}
	return x.a(1) * 1000 + y.b(1)
}

fn main() {
	println(use1())
	println(use2())
	println(use3())
	println(use4())
	println(use5())
	println(use6())
	println(use7())
	println(use8())
}
