if exists('b:current_syntax')
  finish
endif

syntax match zovComment '//.*$'
syntax region zovBlockComment start='/\*' end='\*/'
syntax region zovString start='"' skip='\\.' end='"'
syntax match zovChar "'\\.'"
syntax match zovChar "'[^\\]'"

syntax match zovNumber '\<\d\+\>'
syntax match zovNumber '\<0[xX]\x\+\>'
syntax match zovNumber '\<\d\+\.\d\+\([eE][-+]\?\d\+\)\?\(f32\|f64\)\?\>'

syntax keyword zovKeyword if else while for return break continue match case defer
syntax keyword zovKeyword fn let mut type struct enum resource use as export test
syntax keyword zovKeyword in nullable null true false orelse
syntax keyword zovConditional if else
syntax keyword zovRepeat while for
syntax keyword zovStatement break return continue defer
syntax keyword zovStorageClass fn let mut type struct enum resource use as export test
syntax keyword zovBoolean true false
syntax keyword zovConstant null

syntax match zovFunction '\<\h\w*\>\ze\s*('
syntax match zovField '\.\h\w*' contained containedin=ALL
syntax match zovOperator '[-+*/%&|^!~<>=?:,;]()\[\]{}'

highlight link zovComment Comment
highlight link zovBlockComment Comment
highlight link zovString String
highlight link zovChar Character
highlight link zovNumber Number
highlight link zovKeyword Keyword
highlight link zovConditional Conditional
highlight link zovRepeat Repeat
highlight link zovStatement Statement
highlight link zovStorageClass StorageClass
highlight link zovBoolean Boolean
highlight link zovConstant Constant
highlight link zovFunction Function
highlight link zovField Identifier
highlight link zovOperator Operator

let b:current_syntax = 'zov'