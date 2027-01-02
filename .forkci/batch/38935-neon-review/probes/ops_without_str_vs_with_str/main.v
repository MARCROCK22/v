type RankWith = int

fn (r RankWith) str() string {
	return 'r${int(r)}'
}

fn (a RankWith) < (b RankWith) bool {
	return int(a) > int(b)
}

fn (a RankWith) + (b RankWith) RankWith {
	return RankWith(int(a) + int(b) + 100)
}

type RankNo = int

fn (a RankNo) < (b RankNo) bool {
	return int(a) > int(b)
}

fn (a RankNo) + (b RankNo) RankNo {
	return RankNo(int(a) + int(b) + 100)
}

fn opt_of[T](x T) ?[]T {
	return [x]
}

fn main() {
	mut w := opt_of(RankWith(1)) or { [] }
	w << RankWith(2)
	w.sort()
	println('with: ${int(w[0])} ${int(w[1])} ${int(w[0] + w[1])}')
	mut n := opt_of(RankNo(1)) or { [] }
	n << RankNo(2)
	n.sort()
	println('no: ${int(n[0])} ${int(n[1])} ${int(n[0] + n[1])}')
}
