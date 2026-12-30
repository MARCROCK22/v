struct Box1 {
	call fn (int) int = fn (n int) int {
		return n + 100
	}
}

struct Box2 {
	call fn (int) int = fn (n int) int {
		return n + 200
	}
}

struct Box3 {
	call fn (int) int = fn (n int) int {
		return n + 300
	}
}

struct Box4 {
	call fn (int) int = fn (n int) int {
		return n + 400
	}
}

struct Box5 {
	call fn (int) int = fn (n int) int {
		return n + 500
	}
}

struct Box6 {
	call fn (int) int = fn (n int) int {
		return n + 600
	}
}

struct Box7 {
	call fn (int) int = fn (n int) int {
		return n + 700
	}
}

struct Box8 {
	call fn (int) int = fn (n int) int {
		return n + 800
	}
}

struct Maker1 {}

fn (m Maker1) make() int {
	value := Box1{}
	return value.call(1)
}

struct Maker2 {}

fn (m Maker2) make() int {
	value := Box2{}
	return value.call(1)
}

struct Maker3 {}

fn (m Maker3) make() int {
	value := Box3{}
	return value.call(1)
}

struct Maker4 {}

fn (m Maker4) make() int {
	value := Box4{}
	return value.call(1)
}

struct Maker5 {}

fn (m Maker5) make() int {
	value := Box5{}
	return value.call(1)
}

struct Maker6 {}

fn (m Maker6) make() int {
	value := Box6{}
	return value.call(1)
}

struct Maker7 {}

fn (m Maker7) make() int {
	value := Box7{}
	return value.call(1)
}

struct Maker8 {}

fn (m Maker8) make() int {
	value := Box8{}
	return value.call(1)
}

fn main() {
	println(Maker1{}.make())
	println(Maker2{}.make())
	println(Maker3{}.make())
	println(Maker4{}.make())
	println(Maker5{}.make())
	println(Maker6{}.make())
	println(Maker7{}.make())
	println(Maker8{}.make())
}
