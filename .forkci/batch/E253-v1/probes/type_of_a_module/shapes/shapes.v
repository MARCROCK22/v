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

pub fn inside() {
	show(thing{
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
