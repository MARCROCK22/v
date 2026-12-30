module main

import veb
import texts
import re

pub struct Context {
	veb.Context
}

pub struct App {}

pub fn (app &App) index(mut ctx Context) veb.Result {
	return $veb.html('templates/index.html')
}

fn main() {
	println(re.total())
	println(texts.title)
	mut ctx := Context{}
	app := &App{}
	app.index(mut ctx)
	println(ctx.res.body)
}
