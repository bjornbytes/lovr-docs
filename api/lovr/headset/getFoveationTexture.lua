return {
  tag = 'headset-misc',
  summary = 'Get the foveation texture.',
  description = [[
    Returns a foveation texture that can be used for foveated rendering, which renders pixels at a
    reduced rate on the edges of the screen to improve performance.

    The texture is not guaranteed to be the same every frame, and must be called every frame to get
    the current texture.

    Normally you won't need to do anything with this texture, because LÖVR attaches it automatically
    to the default headset pass.  It is exposed for certain advanced use cases, like attaching it to
    custom render passes that need to use foveated rendering.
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
    'lovr.headset.getPass',
    'Pass:setCanvas'
  }
}
