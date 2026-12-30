import lib

struct Settings {
	limit int
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.limit)
}
