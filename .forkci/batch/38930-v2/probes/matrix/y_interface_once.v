module main

interface Named2 {
	size() int
}

struct YPlain2 {
	n int
}

fn (p YPlain2) size() int {
	return p.n
}

fn case_y_interface_once(round int) {
	thing := Named2(YPlain2{round})
	cb := fn [thing] () int {
		return thing.size()
	}
	check(cb() == round, 1)
}
