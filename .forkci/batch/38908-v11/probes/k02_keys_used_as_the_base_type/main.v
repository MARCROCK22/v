type Id = int
type Name = string

fn takes_int(x int) int {
	return x * 2
}

fn takes_text(x string) int {
	return x.len
}

fn numbers[T](m map[T]string) string {
	mut sum := 0
	mut list := []int{}
	mut own := []T{}
	mut copy := map[T]int{}
	plain := {
		3: 'three'
	}
	mut out := []string{}
	for key, value in m {
		sum += key
		list << key
		own << key
		copy[key] = key
		copy[key]++
		out << m[key]
		out << value
		out << plain[key]
		out << (key in m).str()
		out << (key in plain).str()
		out << (key == 3).str()
		out << takes_int(key).str()
		out << int(key).str()
		out << (key + 1).str()
		out << (key * key).str()
		out << match key {
			3 { 'match' }
			else { 'no match' }
		}
	}
	return '${sum} ${list} ${own} ${copy} ${out}'
}

fn texts[T](m map[T]int) string {
	mut all := ''
	mut out := []string{}
	mut left := m.clone()
	for key, value in m {
		all += key
		out << key + 'x'
		out << key.to_upper()
		out << key[0].ascii_str()
		out << '${key} ${key.len} ${value}'
		out << takes_text(key).str()
		out << m[key].str()
		out << (key == 'a').str()
		left.delete(key)
	}
	return '${all} ${out} ${left.len}'
}

fn main() {
	println(numbers({
		3: 'a'
	}))
	println(numbers({
		Id(3): 'a'
	}))
	println(texts({
		'a': 7
	}))
	println(texts({
		Name('a'): 7
	}))
}
