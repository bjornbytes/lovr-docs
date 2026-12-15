return {
  summary = 'Get the current time.',
  description = [[
    Returns the estimated time that the current frame will be shown on the display.

    Using the display time (instead of the current time) is useful to render objects in the place
    they will be when the frame is shown on the display, which leads to smoother animation.

    This help keeps motion as smooth as possible in VR.  When the headset module is disabled, this
    function is identical to `lovr.timer.getTime`.
  ]],
  arguments = {},
  returns = {
    time = {
      type = 'number',
      description = 'The display time, in seconds.'
    }
  },
  variants = {
    {
      arguments = {},
      returns = { 'time' }
    }
  },
  related = {
    'lovr.timer.getTime'
  }
}
