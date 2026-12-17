return {
  tag = 'headset-misc',
  summary = 'Get the foveation texture.',
  description = [[
    Returns a foveation texture that can be used for foveated rendering, which renders pixels at a
    reduced rate on the edges of the screen to improve performance.

    The texture is not guaranteed to be the same every frame, and must be called every frame to get
    the current texture.

    Normally you won't need to do anything with this texture, it is exposed for certain advanced use
    cases.  The foveation texture can be attached to a custom `Pass` using `Pass:setCanvas`.
  ]],
  arguments = {},
  returns = {
    texture = {
      type = 'Texture?',
      description = 'The foveation texture.'
    }
  },
  variants = {
    {
      arguments = {},
      returns = { 'texture' }
    }
  },
  notes = [[
    This function may return `nil` if the headset is not being rendered to this frame, or if
    foveation is disabled.
  ]],
  related = {
    'lovr.headset.setFoveation',
    'lovr.headset.getDepthTexture',
    'lovr.headset.getTexture',
    'lovr.headset.getPass'
  }
}
