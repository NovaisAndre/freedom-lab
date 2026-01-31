import { Injectable } from '@nestjs/common';
import { Pool } from 'pg';

interface CreateUpload {
  id: string;
  filename: string;
  totalSize: number;
  chunkSize: number;
  totalChunks: number;
  storageNode: string;
}

@Injectable()
export class UploadsRepository {
  constructor(private readonly pool: Pool) {}
  async createUpload(data: CreateUpload) {
    await this.pool.query(
      `
      INSERT INTO uploads (
        id,
        filename,
        total_size,
        chunk_size,
        total_chunks,
        status,
        storage_node
      )
      VALUES ($1, $2, $3, $4, $5, 'initialized', $6)
      `,
      [
        data.id,
        data.filename,
        data.totalSize,
        data.chunkSize,
        data.totalChunks,
        data.storageNode,
      ],
    );
  }
}
