import os

const count = 5
const name = 'plain'
const size = count * 2
const text = os.getenv_opt('V_SURELY_UNSET_NAME') or { '5' }.int()

fn main() {
	println('${count} ${name} ${size} ${text}')
}
