module shapes

@[params]
pub struct Options {
pub:
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	id    int
}

pub fn sum(o Options) int {
	return o.same[0] + o.same[1] + o.same[2] + o.count[2] + o.id
}
