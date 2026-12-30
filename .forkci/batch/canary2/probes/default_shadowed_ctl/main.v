import boxes

struct Local {
	size int
}

fn main() {
	local := Local{99}
	println(boxes.Box{}.n)
	println(local.size)
}
