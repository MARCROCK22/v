import config

struct Own {
	config.Common
}

fn show[T](_ T) {
	own := Own{}
	$for field in own.part.fields {
		println(field.name)
	}
	println(own.part.depth)
}

fn main() {
	show(1)
}
