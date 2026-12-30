@[generated]
module shapes

pub struct Thing {
pub:
	n int
}

pub fn make() Thing {
	return Thing{
		n: 1
	}
}

pub fn show[T](x T) {
	$if T is $struct {
		println('struct')
	} $else {
		println('other')
	}
	$if T is Thing {
		println('it')
	} $else {
		println('not it')
	}
}

pub fn plain(x Thing) {
	$if x is $struct {
		println('struct')
	} $else {
		println('other')
	}
}
