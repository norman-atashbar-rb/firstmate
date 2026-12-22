# Sourced lab environment for the phase-switch live run.
E=/Users/norman/.no-mistakes/evidence/01MADTV8X41QHS2X76V2C86T95
WT=/Users/norman/.no-mistakes/worktrees/5456e46ed23b/01MADTV8X41QHS2X76V2C86T95
LAB=$(cat "$E/.labpath")
T() { TMUX_TMPDIR="$LAB/tmux" tmux -L fm-lab "$@"; }
SOCK="$LAB/tmux/tmux-$(id -u)/fm-lab"
labenv() {
  env -u NO_MISTAKES_GATE -u FM_GATE_REFUSE_BYPASS -u FM_ROOT_OVERRIDE -u FM_STATE_OVERRIDE -u FM_DATA_OVERRIDE -u FM_CONFIG_OVERRIDE -u FM_PROJECTS_OVERRIDE \
    TMUX_TMPDIR="$LAB/tmux" TMUX="$SOCK,$(cat "$LAB/.tmuxpid" 2>/dev/null || echo 0),0" TMUX_PANE="$(cat "$LAB/.tmuxpane" 2>/dev/null)" \
    PATH="$LAB/fakebin:$PATH" FM_HOME="$LAB" "$@"
}
