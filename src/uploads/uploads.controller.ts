import { Body, Controller, Post } from '@nestjs/common';
import { UploadsService } from './uploads.service';
import { InitUploadDto } from './dtos/init-upload.dto';

@Controller('uploads')
export class UploadsController {
  constructor(private readonly uploadsService: UploadsService) {}

  @Post('init')
  async initUpload(@Body() body: InitUploadDto) {
    return this.uploadsService.initUpload(body);
  }
}
