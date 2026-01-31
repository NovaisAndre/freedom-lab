@Post('uploads/:id/chunks/:index')
async uploadChunk(
  @Param('id') uploadId: string,
  @Param('index') index: number,
  @Req() req: Request
) {
  const filePath = this.uploadPath(uploadId);

  const writeStream = fs.createWriteStream(filePath, {
    flags: 'r+',
    start: index * CHUNK_SIZE,
  });

  await pipeline(req, writeStream);

  await this.uploadRepo.markChunkReceived(uploadId, index);
}

