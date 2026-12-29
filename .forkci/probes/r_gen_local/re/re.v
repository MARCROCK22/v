module re

const field = 'abc'
const method = [1, 2]
const err = 'my err'
const it = 'x'
const a = 'aa'
const b = 'bb'
const item = [1, 2, 3]
const value = 'priv'

pub fn len() int {
	return field.len + method.len + err.len + it.len + a.len + b.len + item.len + value.len
}
