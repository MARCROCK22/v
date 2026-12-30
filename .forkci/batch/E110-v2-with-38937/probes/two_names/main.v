fn first() int {
	return 3
}

fn second() int {
	return first() + 1
}

struct Box {
	a int = first()
	b int = second()
}

fn main() {
	first := 10
	second := 20
	box := Box{}
	println('${box.a} ${box.b}')
	println('${first} ${second}')
}
