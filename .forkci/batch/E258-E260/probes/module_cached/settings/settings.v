module settings

type Ports = map[string]int

struct Hidden {
	name string
}

const ports = Ports({
	'http': 80
})

const pairs = {
	'a': [1, 2]!
}

const list = [1, 2]

pub const port = ports['ftp'] or { 7 }
pub const pair = pairs['z'] or { [3, 4]! }
pub const total = if list.len == 2 {
	mut n := 0
	for i in 0 .. 3 {
		n += list[i] or { 10 }
	}
	n
} else {
	0
}

const hidden = find() or { Hidden{'hidden'} }

pub const name = hidden.name
pub const first = list[9] or { 5 }

fn find() !Hidden {
	return error('nothing')
}
