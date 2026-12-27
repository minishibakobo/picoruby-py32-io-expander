$LOADED_FEATURES << "i2c" unless $LOADED_FEATURES.include?("i2c")

class FakeI2C
  attr_reader :writes, :reads

  def initialize
    @writes = []
    @reads = []
    @read_queue = []
    @write_returns = nil
  end

  attr_accessor :write_returns

  def queue_read(bytes)
    @read_queue << bytes
  end

  def write(addr, *args, **opts)
    @writes << { addr: addr, args: args, opts: opts }
    @write_returns || args.flatten.size
  end

  def read(addr, length, reg = nil, **opts)
    @reads << { addr: addr, length: length, reg: reg, opts: opts }
    @read_queue.shift || ("\x00".b * length)
  end
end

require "py32_io_expander"
