import other

struct Box[K, V] {
	k K
	v V
}

fn (b Box[K, V]) str() string {
	return 'main ${b.k} ${b.v}'
}

fn show_box() {
	println(other.box())
	println('${other.box()}')
	println(other.box().str())
}

fn show_twin_box() {
	println(other.twin_box())
	println('${other.twin_box()}')
	println(other.twin_box().str())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(Box[int, string]{4, 'x'})
}
