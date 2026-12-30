#!/usr/bin/env -S v run

import cache

struct Conf {
	sep string = path_delimiter
	mode int = s_ifdir
}

const joined = 'a' + path_delimiter + 'b'

fn show(sep string) string {
	return sep + path_delimiter
}

fn gen[T](x T) string {
	return '${x}${path_delimiter}'
}

println(path_delimiter.len)
println(path_delimiter.repeat(2).len)
println(max_path_len > 100)
println(s_ifdir == 0o040000)
println(joined.len)
println(Conf{}.sep.len)
println(Conf{}.mode == s_ifdir)
println(show('x').len)
println(gen(1).len)
mut n := 0
for a in args {
	n += a.len
}
println(n == args.join('').len)
println(args[0].len == args.first().len)
println(cache.clear('text'))
println('a${path_delimiter}b'.split(path_delimiter))
max_path_bytes := 3
println(max_path_bytes)
