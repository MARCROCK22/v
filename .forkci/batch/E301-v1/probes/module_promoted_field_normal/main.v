import config

struct Own {
	config.Common
}

fn show() {
	own := Own{}
	$for field in own.part.fields {
		println(field.name)
	}
	println(own.part.depth)
}

fn main() {
	show()
}
