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

pub fn inside() {
	show(Thing{
		n: 2
	})
}

fn show[T](x T) {
	$if T is $struct {
		println('struct')
	} $else {
		println('other')
	}
}
