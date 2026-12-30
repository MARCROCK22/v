module b

import a

const size = 10

pub struct B {
	a.A
pub:
	in1 a.A
	in2 a.A = a.A{}
	w []int = [1].map(it + size)
}
