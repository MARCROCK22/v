import lib { Mode }

fn main() {
	println(Mode.num())
	g := Mode.num
	println(g())
}
