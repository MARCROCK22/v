import lib

struct Empty {}

fn main() {
	println(lib.name[Empty]())
	println(lib.name[lib.Empty]())
}
