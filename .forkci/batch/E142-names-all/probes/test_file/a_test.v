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

fn test_box1() {
	value := Box1{}
	assert value.call(1) == 101
}

fn test_box2() {
	value := Box2{}
	assert value.call(1) == 201
}

fn test_box3() {
	value := Box3{}
	assert value.call(1) == 301
}

fn test_box4() {
	value := Box4{}
	assert value.call(1) == 401
}

fn test_box5() {
	value := Box5{}
	assert value.call(1) == 501
}

fn test_box6() {
	value := Box6{}
	assert value.call(1) == 601
}

fn test_box7() {
	value := Box7{}
	assert value.call(1) == 701
}

fn test_box8() {
	value := Box8{}
	assert value.call(1) == 801
}
