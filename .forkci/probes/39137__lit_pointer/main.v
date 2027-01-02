const saved = [1, 2]!

fn main() {
	p := &saved
	println(p[1])
	println((*p)[0])
}
