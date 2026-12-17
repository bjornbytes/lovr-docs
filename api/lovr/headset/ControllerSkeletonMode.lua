return {
  summary = 'Different ways to emulate hand tracking data when holding a controller.',
  description = [[
    How hand tracking data should be emulated when holding a controller.

    This is configured by the `t.headset.controllerskeleton` config option in `lovr.conf`.

    `lovr.headset.getSkeleton` also returns a `controller` field in the result table that indicates
    if the skeleton was emulated from controller inputs.
  ]],
  values = {
    {
      name = 'none',
      description = 'Do not return any hand tracking data when holding a controller.'
    },
    {
      name = 'controller',
      description = [[
        Emulate hand tracking data using the input state of the controller, and have the hand joints
        conform to their "true" location on the controller.
      ]]
    },
    {
      name = 'natural',
      description = [[
        Emulate hand tracking data using the input state of the controller, but have the hand joints
        perform gestures based on the controller inputs.  For example, the hand might animate
        between open palm, closed fist, and pointing index finger, depending on which buttons are
        touched or pressed.
      ]]
    }
  },
  related = {
    'lovr.headset.getSkeleton',
    'lovr.conf'
  }
}
