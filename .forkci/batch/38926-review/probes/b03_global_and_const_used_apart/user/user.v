module user

import app.config

pub fn read() int {
	return config.counter
}
