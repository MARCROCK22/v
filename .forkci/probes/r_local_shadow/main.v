module main

import cache
import cache as words
import re

struct Mine {
	clear fn (int) int = unsafe { nil }
	words []string
}

fn (m Mine) first() int {
	return 42
}

fn with_param(words []string) string {
	return '${words.len} ${words.first()} ${words[0]}'
}

fn main() {
	println(re.total())
	println(cache.clear('text'))
	println(words.clear('text'))
	println(words.first())
	println(with_param(['x', 'y', 'z']))
	m := Mine{
		words: ['w']
		clear: fn (n int) int {
			return n
		}
	}
	println(m.words.first())
	println(m.clear(3) + m.first())
}
