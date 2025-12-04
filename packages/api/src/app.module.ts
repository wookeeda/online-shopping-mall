import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { AppController } from './app.controller';
import { AppService } from './app.service';

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
      envFilePath: '.env',
    }),
    // TypeORM, Cache, JWT 등의 모듈은 나중에 추가
  ],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
