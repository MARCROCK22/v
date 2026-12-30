import config

struct Small {
	low int
}

const state = Small{
	low: 1
}

fn f[T](_ T) {
	println(state.low)
	println('end')
}

fn main() {
	f(1)
	println(config.state.wide)
}
