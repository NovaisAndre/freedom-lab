-- migrate:up
-- Each row represents ONE successfully written chunk

CREATE TABLE upload_chunks (
  upload_id UUID NOT NULL,
  chunk_index INT NOT NULL,
  size INT NOT NULL,
  checksum TEXT,
  created_at TIMESTAMPTZ DEFAULT now(),

  PRIMARY KEY (upload_id, chunk_index),

  CONSTRAINT fk_upload_chunks_upload
    FOREIGN KEY (upload_id)
    REFERENCES uploads(id)
    ON DELETE CASCADE
);

-- Speeds up "how many chunks do I have?"
CREATE INDEX idx_upload_chunks_upload_id
  ON upload_chunks (upload_id);

-- Consistency Trigger
CREATE OR REPLACE FUNCTION increment_received_chunks()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE uploads
  SET received_chunks = received_chunks + 1,
      status = 'uploading'
  WHERE id = NEW.upload_id;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_increment_received_chunks
AFTER INSERT ON upload_chunks
FOR EACH ROW
EXECUTE FUNCTION increment_received_chunks();




-- migrate:down

