package.path = package.path .. ";test/?.lua"

local assert = require('assert')

-- Global mock
require('mock_osm2psql')

local openrailwaymap = require('openrailwaymap')

local way = {
  length = function () return 1 end,
}

-- Platforms

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['railway'] = 'platform',
    ['name'] = 'name',
    ['ref'] = '1;2',
    ['height'] = '0.3',
    ['surface'] = 'concrete',
    ['elevator'] = 'yes',
    ['shelter'] = 'yes',
    ['lit'] = 'yes',
    ['bin'] = 'yes',
    ['bench'] = 'yes',
    ['wheelchair'] = 'yes',
    ['departures_board'] = 'yes',
    ['tactile_paving'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', name = 'name', bench = true, shelter = true, elevator = true, departures_board = true, surface = 'concrete', height = '0.3', bin = true, ref = '{"1","2"}', tactile_paving = true, wheelchair = true, lit = true, mode = 'rail' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['train'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', mode = 'rail' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['tram'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', mode = 'tram' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['subway'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', mode = 'subway' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['light_rail'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', mode = 'light_rail' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['bus'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['trolleybus'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['share_taxi'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['ferry'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {})

osm2pgsql.process_way({
  id = 123,
  type = 'way',
  tags = {
    ['public_transport'] = 'platform',
  },
  is_closed = true,
  as_polygon = function()
    return way
  end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'way-123', way = way },
  },
})

osm2pgsql.process_way({
  id = 123,
  type = 'way',
  tags = {
    ['public_transport'] = 'platform',
  },
  is_closed = false,
  as_linestring = function()
    return way
  end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'way-123', way = way },
  },
})

osm2pgsql.process_relation({
  id = 123,
  type = 'relation',
  tags = {
    ['public_transport'] = 'platform',
  },
  as_multipolygon = function()
    return way
  end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'relation-123', way = way },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['railway'] = 'platform',
    ['subway'] = 'yes',
    ['layer'] = '-2',
    ['level'] = '-1',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', layer = '-2', level = '-1', mode = 'subway' },
  },
})

osm2pgsql.process_way({
  id = 123,
  type = 'way',
  tags = {
    ['railway'] = 'platform',
    ['tram'] = 'yes',
    ['layer'] = '1',
    ['level'] = '1',
  },
  is_closed = true,
  as_polygon = function()
    return way
  end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'way-123', way = way, layer = '1', level = '1', mode = 'tram' },
  },
})

osm2pgsql.process_relation({
  id = 123,
  type = 'relation',
  tags = {
    ['railway'] = 'platform',
    ['layer'] = '-1',
    ['level'] = '-2',
  },
  as_multipolygon = function()
    return way
  end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'relation-123', way = way, layer = '-1', level = '-2', mode = 'rail' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['train'] = 'yes',
    ['subway'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', mode = 'rail' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['monorail'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', mode = 'monorail' },
  },
})

osm2pgsql.process_node({
  id = 123,
  type = 'node',
  tags = {
    ['public_transport'] = 'platform',
    ['funicular'] = 'yes',
  },
  as_point = function () end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platforms = {
    { id = 'node-123', mode = 'funicular' },
  },
})

-- Platform edge

osm2pgsql.process_way({
  tags = {
    ['railway'] = 'platform_edge',
    ['ref'] = '4',
    ['height'] = '0.4',
    ['tactile_paving'] = 'yes',
  },
  as_linestring = function()
    return way
  end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platform_edge = {
    { ref = '4', height = '0.4', tactile_paving = true, way = way },
  },
})

osm2pgsql.process_way({
  tags = {
    ['railway'] = 'platform_edge',
    ['public_transport'] = 'platform',
  },
  as_linestring = function()
    return way
  end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platform_edge = {
    { way = way },
  },
  -- Not imported as platform
})

osm2pgsql.process_way({
  tags = {
    ['railway'] = 'platform_edge',
    ['ref'] = '2',
    ['layer'] = '-1',
    ['level'] = '-2',
  },
  as_linestring = function()
    return way
  end,
})
assert.eq(osm2pgsql.get_and_clear_imported_data(), {
  platform_edge = {
    { ref = '2', layer = '-1', level = '-2', way = way },
  },
})
