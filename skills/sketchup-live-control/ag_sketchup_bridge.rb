# ag_sketchup_bridge.rb — Non-blocking Live AI Bridge for SketchUp
# Install in: %APPDATA%\SketchUp\SketchUp <YEAR>\SketchUp\Plugins\ag_sketchup_bridge.rb

require 'sketchup'
require 'socket'
require 'json'

module AGSketchUpBridge
  PORT = 9876

  def self.start_server
    return if @server

    @server = TCPServer.new('127.0.0.1', PORT)
    @timer = UI.start_timer(0.15, true) { poll_clients }
    puts "[AGBridge] Listening on 127.0.0.1:#{PORT}"
  rescue StandardError => e
    puts "[AGBridge] Failed to start: #{e.message}"
  end

  def self.poll_clients
    return unless @server

    client = @server.accept_nonblock
    raw = client.read
    req = JSON.parse(raw)
    result = execute_command(req)
    client.write(result.to_json)
    client.close
  rescue IO::WaitReadable, Errno::EAGAIN, Errno::EWOULDBLOCK
    # No pending client; return immediately so SketchUp UI stays responsive
  rescue StandardError => e
    begin
      client&.write({ ok: false, error: e.message }.to_json)
      client&.close
    rescue StandardError
      nil
    end
  end

  def self.execute_command(req)
    model = Sketchup.active_model
    action = req['action']

    case action
    when 'list_named'
      items = model.entities.select { |e| e.respond_to?(:name) && !e.name.empty? }.map do |e|
        bb = e.bounds
        { name: e.name, type: e.typename, tag: e.layer&.name, center_mm: [bb.center.x.to_mm, bb.center.y.to_mm, bb.center.z.to_mm] }
      end
      { ok: true, items: items }

    when 'move_by_name'
      target = model.entities.find { |e| e.respond_to?(:name) && e.name == req['name'] }
      return { ok: false, error: "Entity '#{req['name']}' not found" } unless target

      dx, dy, dz = (req['delta_mm'] || [0, 0, 0]).map(&:mm)
      model.start_operation("AG: Move #{req['name']}", true)
      target.transform!(Geom::Transformation.translation(Geom::Vector3d.new(dx, dy, dz)))
      model.commit_operation
      { ok: true, moved: req['name'] }

    when 'eval_ruby'
      op_name = req['op_name'] || 'AG: Ruby Edit'
      model.start_operation(op_name, true)
      begin
        res = eval(req['code'], TOPLEVEL_BINDING)
        model.commit_operation
        { ok: true, result: res.to_s }
      rescue StandardError => e
        model.abort_operation
        { ok: false, error: e.message }
      end

    else
      { ok: false, error: "Unknown action: #{action}" }
    end
  end

  unless file_loaded?(__FILE__)
    UI.menu('Plugins').add_item('Start AG AI Bridge (Port 9876)') { start_server }
    start_server
    file_loaded(__FILE__)
  end
end
