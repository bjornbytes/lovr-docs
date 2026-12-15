return {
  tag = 'headset',
  summary = 'Get a Mesh that covers invisible pixels.',
  description = [[
    Returns a `Mesh` that can be rendered to the display to cover edges of the screen that can't be
    seen due to the shape of the lenses in the headset.

    Rendering these pixels is wasteful since they will never be visible, so rendering a mask to the
    depth or stencil buffer at the beginning of the frame can save some GPU performance by using the
    depth or stencil test to reject those pixels early.
  ]],
  arguments = {},
  returns = {
    mask = {
      type = 'Mesh?',
      description = 'The mask mesh.'
    }
  },
  variants = {
    {
      arguments = {},
      returns = { 'mask' }
    }
  },
  notes = [[
    LÖVR has a `DefaultShader` named `mask` that takes care of rendering the mask to the display.

    The mask can change sometimes (for example, if the IPD is adjusted), so it is a good idea to
    call this function every frame, or at least periodically, to get an up to date mask to use.
  ]],
  example = [[
    function lovr.draw(pass)
      local mask = lovr.headset.getMask()

      if mask then
        pass:setColor(0, 0, 0)
        pass:setShader('mask')
        pass:draw(mask)
        pass:setShader()
        pass:setColor(1, 1, 1)
      end

      -- carry on
    end
  ]]
}
