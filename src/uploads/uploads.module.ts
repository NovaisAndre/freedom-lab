import { Module } from '@nestjs/common';
import { UploadsService } from './uploads.service';
import { UploadsController } from './uploads.controller';
import { UploadsRepository } from './uploads.repo';
import { DbModule } from 'src/db/db.module';

@Module({
  imports: [DbModule],
  controllers: [UploadsController],
  providers: [UploadsService, UploadsRepository],
})
export class UploadsModule {}
