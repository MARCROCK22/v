module use

import lib.http

pub fn body() int {
	return http.get().body
}
