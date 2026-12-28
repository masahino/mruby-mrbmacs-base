module Mrbmacs
  # Application class for terminal
  class ApplicationTerminal < Application
    def remember_clipboard(_win)
      super

      str = @clipboard_text || ''
      if Scintilla::PLATFORM == :CURSES_WIN32
        IO.popen('clip.exe', 'r+') { |f| f << str }
      else
        # try pbcopy
        `type pbcopy 2>/dev/null`
        if $?.exitstatus == 0
          IO.popen('pbcopy', 'w') { |f| f << str }
        end
      end
    end

    # yank is shared with every other frontend and lives in
    # Mrbmacs::Command; only the OS clipboard export stays terminal specific.
  end
end
