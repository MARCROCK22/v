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

fn main() {
	v1 := Box1{}
	println(v1.call(1))
	v2 := Box2{}
	println(v2.call(1))
	v3 := Box3{}
	println(v3.call(1))
	v4 := Box4{}
	println(v4.call(1))
	v5 := Box5{}
	println(v5.call(1))
	v6 := Box6{}
	println(v6.call(1))
	v7 := Box7{}
	println(v7.call(1))
	v8 := Box8{}
	println(v8.call(1))
}
