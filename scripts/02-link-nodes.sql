-- Circular ring handshake commands.
-- Run the block for YOUR node. Replace SOURCE_LOG_FILE and SOURCE_LOG_POS
-- with the values from SHOW MASTER STATUS on the source node.

-- ─── NODE 2 (Ella) → replicates from Node 1 (Matt: <NODE_1_TAILSCALE_IP>) ─────────
STOP REPLICA;
CHANGE REPLICATION SOURCE TO
  SOURCE_HOST     = '<NODE_1_TAILSCALE_IP>',
  SOURCE_USER     = 'repl_user',
  SOURCE_PASSWORD = '<REPL_PASSWORD>',
  SOURCE_LOG_FILE = 'mysql-bin.000004',   -- replace with actual value
  SOURCE_LOG_POS  = 157;                  -- replace with actual value
START REPLICA;

-- ─── NODE 3 (Migol) → replicates from Node 2 (Ella: <NODE_2_TAILSCALE_IP>) ────────
STOP REPLICA;
CHANGE REPLICATION SOURCE TO
  SOURCE_HOST     = '<NODE_2_TAILSCALE_IP>',
  SOURCE_USER     = 'repl_user',
  SOURCE_PASSWORD = '<REPL_PASSWORD>',
  SOURCE_LOG_FILE = 'mysql-bin.000006',   -- replace with actual value
  SOURCE_LOG_POS  = 852;                  -- replace with actual value
START REPLICA;

-- ─── NODE 4 (Ablay) → replicates from Node 3 (Migol: <NODE_3_TAILSCALE_IP>) ────────
STOP REPLICA;
CHANGE REPLICATION SOURCE TO
  SOURCE_HOST     = '<NODE_3_TAILSCALE_IP>',
  SOURCE_USER     = 'repl_user',
  SOURCE_PASSWORD = '<REPL_PASSWORD>',
  SOURCE_LOG_FILE = 'mysql-bin.000002',   -- replace with actual value
  SOURCE_LOG_POS  = 157;                  -- replace with actual value
START REPLICA;

-- ─── NODE 1 (Matt) → replicates from Node 4 (Ablay: <NODE_4_TAILSCALE_IP>) ────────
-- This closes the ring.
STOP REPLICA;
CHANGE REPLICATION SOURCE TO
  SOURCE_HOST     = '<NODE_4_TAILSCALE_IP>',
  SOURCE_USER     = 'repl_user',
  SOURCE_PASSWORD = '<REPL_PASSWORD>',
  SOURCE_LOG_FILE = 'mysql-bin.000001',   -- replace with actual value
  SOURCE_LOG_POS  = 851;                  -- replace with actual value
START REPLICA;
