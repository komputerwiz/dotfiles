let g:grammarly_client_id = '{{grammarly_client_id}}'
let g:intelephense_license_key = '{{intelephense_license_key}}'
{{#if nvim_python3}}
let g:python3_host_prog = '{{nvim_python3}}'
{{/if}}
{{#if nvim_ruby}}
let g:ruby_host_prog = '{{nvim_ruby}}'
{{/if}}

{{#if (eq dotter.os "windows")}}
" PowerShell needs its own quoting and redirection settings (see :help shell-powershell)
let &shell = '{{nvim_shell}}'
let &shellcmdflag = '-NoLogo -NonInteractive -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();$PSDefaultParameterValues[''Out-File:Encoding'']=''utf8'';$PSStyle.OutputRendering=''plaintext'';Remove-Alias -Force -ErrorAction SilentlyContinue tee;'
let &shellredir = '2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode'
let &shellpipe = '2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode'
set shellquote= shellxquote=
{{else}}
set shell={{nvim_shell}}
{{/if}}
