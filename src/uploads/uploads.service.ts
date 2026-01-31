import { BadRequestException, Injectable } from '@nestjs/common';
import { randomUUID } from 'crypto';
import { UploadsRepository } from './uploads.repo';
import { InitUploadDto } from './dtos/init-upload.dto';

const MIN_CHUNK_SIZE = 1 * 1024 * 1024; // 1MB
const MAX_CHUNK_SIZE = 50 * 1024 * 1024; // 50MB

@Injectable()
export class UploadsService {
  constructor(private readonly repo: UploadsRepository) {}

  async initUpload(dto: InitUploadDto) {
    const { filename, totalSize, chunkSize } = dto;

    if (!filename) {
      throw new BadRequestException('filename is required');
    }

    if (!Number.isInteger(totalSize) || totalSize <= 0) {
      throw new BadRequestException('invalid totalSize');
    }

    if (
      !Number.isInteger(chunkSize) ||
      chunkSize < MIN_CHUNK_SIZE ||
      chunkSize > MAX_CHUNK_SIZE
    ) {
      throw new BadRequestException('invalid chunkSize');
    }

    const totalChunks = Math.ceil(totalSize / chunkSize);

    if (totalChunks > 10_000) {
      throw new BadRequestException('too many chunks');
    }

    const uploadId = randomUUID();

    // for now: single node
    const storageNode = 'pc1';

    await this.repo.createUpload({
      id: uploadId,
      filename,
      totalSize,
      chunkSize,
      totalChunks,
      storageNode,
    });

    return {
      uploadId,
      chunkSize,
      totalChunks,
      storageNode,
    };
  }
}
