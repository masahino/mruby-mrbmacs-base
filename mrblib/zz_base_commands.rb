module Mrbmacs
  # The commands base itself defines. mrblib files load in name order and gems
  # that depend on base load after it, so this file, being the last one of
  # base, sees none of the commands those gems add to Command.
  BASE_COMMANDS = Command.instance_methods.freeze
end
