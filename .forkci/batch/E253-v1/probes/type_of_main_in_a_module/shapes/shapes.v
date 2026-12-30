@[generated]
module shapes

pub struct thing {
pub:
	n int
}

pub fn make() thing {
	return thing{
		n: 1
	}
}

pub fn show[T](x T) {
	$if T is $struct {
		println('struct')
	} $else {
		println('other')
	}
	$if T is thing {
		println('it')
	} $else {
		println('not it')
	}
}

pub fn plain(x thing) {
	$if x is $struct {
		println('struct')
	} $else {
		println('other')
	}
}
