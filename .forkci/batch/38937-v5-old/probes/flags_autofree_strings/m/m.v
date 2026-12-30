module m

const name = 'b'

pub struct Box {
pub:
	a string = name + 'c'
	b []string = ['x', 'y'].map(it + name)
	c string = '${name} ${[1]}'
	d map[string]string = {
		'k': name.repeat(2)
	}
}
