module api

pub interface Logger {
	value() int
}

pub struct Impl {
pub:
	n int
}

pub fn (logger &Impl) value() int {
	return logger.n
}

__global logger &Logger

fn init() {
	logger = &Impl{
		n: 7
	}
}

pub fn read(l &Logger) int {
	return l.value()
}

pub fn current() int {
	return read(logger)
}
