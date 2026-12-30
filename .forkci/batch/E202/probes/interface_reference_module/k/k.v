module k

import api

const logger = &api.Impl{
	n: 99
}

pub fn show() {
	println(logger.value())
	println(api.read(logger))
}
