import lib

enum Mode {
	y
	on
}

fn main() {
	lib.all[Mode]()
	lib.all[lib.Mode]()
}
