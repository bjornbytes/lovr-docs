return {
  summary = 'An asynchronous read of a GPU resource.',
  description = [[
    Readbacks track the progress of an asynchronous read of a `Buffer` or `Texture`.  The Readback
    can be polled for completion on the CPU with `Readback:isComplete`, or you can wait for it to
    finish using `Readback:wait`.
  ]],
  extends = 'Object',
  constructors = {
    'Buffer:newReadback',
    'Texture:newReadback'
  },
  example = [[
    texture = lovr.graphics.newTexture(1, 1, { usage = { 'render', 'transfer' } })

    -- Render to the texture with a Pass
    pass = lovr.graphics.newPass(texture)
    pass:setClear(0xff0000)

    -- Don't forget to submit the Pass before you read back the texture!
    lovr.graphics.submit(pass)

    readback = texture:newReadback()
    readback:wait()

    print(readback:getImage():getPixel(0, 0)) --> 1, 0, 0, 1
  ]]
}
