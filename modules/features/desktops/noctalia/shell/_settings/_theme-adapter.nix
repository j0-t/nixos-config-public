{
  lib,
  targets,
}:
lib.mapAttrs (
  _: target:
    {
      input_path = "${target.template}";
      output_path = "$XDG_CACHE_HOME/themes/${target.output}";
    }
    // lib.optionalAttrs (target.reload != "") {
      post_hook = target.reload;
    }
    // lib.optionalAttrs (target.postAction != "") {
      post_action = target.postAction;
    }
)
targets
