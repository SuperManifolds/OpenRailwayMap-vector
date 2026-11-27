--- Vertical levels ---

-- Railway lines and platforms split into one layer per vertical level, from
-- Underground5 to Elevated5. A line's level is its layer, else -1 in a tunnel,
-- +1 on a bridge, else 0. A platform's level is its layer, else its integer
-- level, else 0. Levels are clamped to -5..5.
CREATE OR REPLACE FUNCTION railway_levels(z integer, x integer, y integer)
  RETURNS bytea
  LANGUAGE SQL
  IMMUTABLE
  STRICT
  PARALLEL SAFE
RETURN (
  SELECT
    string_agg(mvt, ''::bytea ORDER BY bucket)
  FROM (
    SELECT
      f.bucket,
      ST_AsMVT(
        tile,
        CASE
          WHEN f.bucket < 0 THEN 'Underground' || -f.bucket
          WHEN f.bucket > 0 THEN 'Elevated' || f.bucket
          ELSE 'Ground'
        END,
        4096,
        'way'
        ORDER BY f.id, f.railway
      ) AS mvt
    FROM (
      SELECT
        id,
        least(5, greatest(-5, coalesce(layer, CASE WHEN tunnel THEN -1 WHEN bridge THEN 1 ELSE 0 END))) AS bucket,
        ST_AsMVTGeom(way, ST_TileEnvelope(z, x, y), extent => 4096, buffer => 64, clip_geom => true) AS way,
        feature AS railway,
        NULL::text AS mode,
        CASE WHEN state IN ('construction', 'proposed') THEN state END AS lifecycle,
        CASE WHEN tunnel THEN 'yes' END AS tunnel,
        CASE WHEN bridge THEN 'yes' END AS bridge,
        name,
        ref
      FROM railway_line
      WHERE
        z >= 8
        AND way && ST_TileEnvelope(z, x, y)
        AND state IN ('present', 'construction', 'proposed')
        AND feature IN ('rail', 'tram', 'subway', 'light_rail', 'narrow_gauge', 'monorail', 'funicular')
        -- railway_line_high's zoom filters, restricted to present, construction and proposed lines
        AND CASE
          WHEN z < 9 THEN
            service IS NULL
              AND (
                feature IN ('rail', 'ferry') AND usage IN ('main', 'branch')
              )
          WHEN z < 10 THEN
            service IS NULL
              AND (
                feature IN ('rail', 'ferry') AND usage IN ('main', 'branch', 'industrial')
                  OR (feature = 'light_rail' AND usage IN ('main', 'branch'))
              )
          WHEN z < 11 THEN
            service IS NULL
              AND (
                feature IN ('rail', 'ferry', 'narrow_gauge', 'light_rail', 'monorail', 'subway', 'tram')
              )
          WHEN z < 12 THEN
            (service IS NULL OR service IN ('spur', 'yard'))
              AND (
                feature IN ('rail', 'ferry', 'narrow_gauge', 'light_rail')
                  OR (feature IN ('monorail', 'subway', 'tram') AND service IS NULL)
              )
          ELSE
            true
        END

      UNION ALL

      SELECT
        id,
        least(5, greatest(-5, coalesce(layer, CASE WHEN level ~ '^-?[0-9]{1,3}$' THEN level::int END, 0))) AS bucket,
        ST_AsMVTGeom(way, ST_TileEnvelope(z, x, y), extent => 4096, buffer => 64, clip_geom => true) AS way,
        'platform' AS railway,
        mode,
        NULL::text AS lifecycle,
        NULL::text AS tunnel,
        NULL::text AS bridge,
        name,
        array_to_string(ref, ';') AS ref
      FROM platforms
      WHERE
        z >= 14
        AND way && ST_TileEnvelope(z, x, y)
        AND mode IS NOT NULL
        AND GeometryType(way) NOT IN ('POINT', 'MULTIPOINT')
    ) AS f
    -- The tile row carries only the mod's properties: no id or bucket
    CROSS JOIN LATERAL (
      SELECT f.railway, f.mode, f.lifecycle, f.tunnel, f.bridge, f.name, f.ref, f.way
    ) AS tile
    WHERE f.way IS NOT NULL
    GROUP BY f.bucket
  ) AS layers
);

DO $do$ BEGIN
  EXECUTE 'COMMENT ON FUNCTION railway_levels IS $tj$' || $$
  {
    "minzoom": 8,
    "maxzoom": 14,
    "vector_layers": [
      {
        "id": "Underground5",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Underground4",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Underground3",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Underground2",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Underground1",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Ground",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Elevated1",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Elevated2",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Elevated3",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Elevated4",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      },
      {
        "id": "Elevated5",
        "fields": {
          "railway": "String",
          "mode": "String",
          "lifecycle": "String",
          "tunnel": "String",
          "bridge": "String",
          "name": "String",
          "ref": "String"
        }
      }
    ]
  }
  $$::json || '$tj$';
END $do$;
