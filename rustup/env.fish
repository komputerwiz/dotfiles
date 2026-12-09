set -gx RUSTUP_HOME "{{rustup_home}}"
set -gx CARGO_HOME "{{cargo_home}}"

fish_add_path --global --move --prepend "$CARGO_HOME/bin"
