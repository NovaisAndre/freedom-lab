-- migrate:up
CREATE TABLE uploads (
  id UUID PRIMARY KEY,
  filename TEXT NOT NULL,
  total_size BIGINT NOT NULL,
  chunk_size INT NOT NULL,
  total_chunks INT NOT NULL,
  received_chunks INT DEFAULT 0,
  status TEXT NOT NULL CHECK (status IN (
    'initialized',
    'uploading',
    'completed',
    'failed'
  )),
  storage_node TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- migrate:down

