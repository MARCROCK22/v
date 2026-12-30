module main

import lib

struct Ban {
	n int
}

enum Mode {
	a
	b
}

type Label = int

struct Crate[T] {
	z T
}

struct Free {
	n int
}

fn main() {
	mine := lib.wrap(Ban{ n: 5 })
	theirs := lib.wrap(lib.Ban{ reason: 'spam' })
	println('mine ${lib.is_bound[Ban](mine)} ${lib.is_bound[lib.Ban](mine)} ${lib.is_bound[Free](mine)}')
	println('theirs ${lib.is_bound[Ban](theirs)} ${lib.is_bound[lib.Ban](theirs)} ${lib.is_bound[Free](theirs)}')
	println('content ${lib.content(mine, Ban{}).n} ${lib.content(theirs, Ban{ n: 6 }).n} ${lib.content(theirs, lib.Ban{}).reason}')
	println('both ${lib.both(mine, Ban{}).n} ${lib.both(theirs, Ban{ n: 6 }).n} ${lib.both(theirs, lib.Ban{}).reason}')
	println('count ${lib.count([mine, theirs, mine], Ban{})} ${lib.count([mine, theirs, mine], lib.Ban{})}')
}
