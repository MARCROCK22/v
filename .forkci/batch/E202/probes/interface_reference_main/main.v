import api

const logger = &api.Impl{
	n: 99
}

fn main() {
	println(logger.value())
	println(api.read(logger))
	println(api.current())
}
