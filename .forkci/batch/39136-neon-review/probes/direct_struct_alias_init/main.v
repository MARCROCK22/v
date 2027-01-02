import ids

type Box = string

fn (b Box) str() string {
	return 'main-box(${string(b)})'
}

fn main() {
	ids.run()
	println(Box('a'))
}
