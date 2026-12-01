# system {{{

alias ls 'ls -F'

abbr la -- ls -a
abbr lal -- ls -alh
abbr ll -- ls -lh
abbr lla -- ls -alh

abbr v -- $EDITOR

# }}}
# git {{{

abbr --add g -- git
abbr --add ga -- git add
abbr --add gaa -- git add --all
abbr --add gb -- git branch
abbr --add gbd -- git branch --delete
abbr --add gbl -- git blame -b -w -C -C -C
abbr --add gbs -- git bisect
abbr --add gbsb -- git bisect bad
abbr --add gbsg -- git bisect good
abbr --add gbsr -- git bisect reset
abbr --add gbss -- git bisect start
abbr --add gc -- git commit -v
abbr --add gca -- git commit -v --amend
abbr --add gcan -- git commit -v --amend --no-edit
abbr --add gcp -- git cherry-pick
abbr --add gcpa -- git cherry-pick --abort
abbr --add gcpc -- git cherry-pick --continue
abbr --add gd -- git diff
abbr --add gdca -- git diff --cached
abbr --add gdt -- git difftool
abbr --add gf -- git fetch
abbr --add gfa -- git fetch --all --prune --jobs=10
abbr --add gg -- git log --pretty=oneline-detailed --graph --all --decorate --date=iso
abbr --add gl -- git pull
abbr --add gls -- git log --stat
abbr --add glsp -- git log --stat -p
abbr --add gm -- git merge
abbr --add gma -- git merge --abort
abbr --add gmc -- git merge --continue
abbr --add gp -- git push
abbr --add gpf -- git push --force-with-lease
abbr --add grb -- git rebase
abbr --add grba -- git rebase --abort
abbr --add grbc -- git rebase --continue
abbr --add grbi -- git rebase --interactive
abbr --add grbs -- git rebase --skip
abbr --add grm -- git rm
abbr --add grmc -- git rm --cached
abbr --add grs -- git restore --staged
abbr --add gst -- git status
abbr --add gsta -- git stash push
abbr --add gstd -- git stash drop
abbr --add gstl -- git stash list
abbr --add gstp -- git stash pop
abbr --add gsts -- git stash show --text
abbr --add gsw -- git switch
abbr --add gswc -- git switch --create
abbr --add gy -- git apply
abbr --add gyr -- git apply --reverse

# }}}

# vim: foldmethod=marker
