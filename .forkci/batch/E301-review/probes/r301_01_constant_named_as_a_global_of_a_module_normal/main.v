import config

struct Small {
	low int
}

const state = Small{
	low: 1
}

fn f(_ int) {
	$for field in state.fields {
		println(field.name)
	}
	println(state.low)
	println('end')
}

fn main() {
	f(1)
	config.show()
}
