module lib

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub fn mode() string {
	mut r := []string{}
	$if debug {
		r << 'debug'
	}
	$if prod {
		r << 'prod'
	}
	r << 'end'
	return r.join(' ')
}
