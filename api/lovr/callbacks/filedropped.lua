return {
  tag = 'callbacks',
  summary = 'Called when a file is dropped onto the desktop window.',
  description = [[
    The `lovr.filedropped` callback is called when a file or directory is dropped onto the desktop
    window.
  ]],
  arguments = {
    path = {
      type = 'string',
      description = 'The absolute path of the file that was dropped.'
    }
  },
  returns = {},
  variants = {
    {
      arguments = { 'path' },
      returns = {}
    }
  },
  related = {
    'lovr.filechanged'
  }
}
