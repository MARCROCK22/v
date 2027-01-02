module ids

pub struct Inner {
pub:
	n int
}

pub type Box = Inner

pub fn (b Box) str() string {
	return 'ids-box(${b.n})'
}

fn show_shared(shared b Box) {
	rlock b {
		println(b)
		println('${b}')
	}
}

pub fn run() {
	shared b := Box{
		n: 7
	}
	show_shared(shared b)
}
