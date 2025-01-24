import { BusinessError, emitter } from '@kit.BasicServicesKit';
import { textToSpeech } from '@kit.CoreSpeechKit';

export class Speaker {
  private ttsEngine?: textToSpeech.TextToSpeechEngine;
  private speakListener?: textToSpeech.SpeakListener;

  constructor() {
    this.initListener()
    this.createEngine()
  }

  // 初始化监听
  initListener() {
    this.speakListener = {
      // 开始播报回调
      onStart(requestId: string, response: textToSpeech.StartResponse) {

      },

      // 合成完成及播报完成回调
      onComplete(requestId: string, response: textToSpeech.CompleteResponse) {
        if (response.type === 1) {
          emitter.emit("eventId");
        }
      },

      // 停止播报回调
      onStop(requestId: string, response: textToSpeech.StopResponse) {
        if (response.type === 1) {
          emitter.emit("eventId");
        }
      },

      // 返回音频流
      onData(requestId: string, audio: ArrayBuffer, response: textToSpeech.SynthesisResponse) {

      },

      // 错误回调
      onError(requestId: string, errorCode: number, errorMessage: string) {

      }
    };
  }

  // 创建播放引擎
  createEngine() {
    try {
      textToSpeech.createEngine(
        {
          language: 'zh-CN',
          person: 0,
          online: 1,
          extraParams: { "style": 'interaction-broadcast', "locate": 'CN', "name": 'EngineName' }
        },
        (err: BusinessError, textToSpeechEngine: textToSpeech.TextToSpeechEngine) => {
          if (!err) {
            this.ttsEngine = textToSpeechEngine;
            this.ttsEngine.setListener(this.speakListener);
          }
        }
      );
    } catch (error) {
      let message = (error as BusinessError).message;
      let code = (error as BusinessError).code;
    }
  }

  startSpeak(content: string) {
    this.createEngine();
    this.ttsEngine?.speak(
      content,
      {
        requestId: Date.now().toString(),
        extraParams: {
          "queueMode": 0,
          "speed": 1,
          "volume": 2,
          "pitch": 1,
          "languageContext": 'zh-CN',
          "audioType": "pcm",
          "soundChannel": 3,
          "playType": 1
        }
      }
    );
  }

  stopSpeak() {
    this.shutdownEngine();
    this.ttsEngine?.stop();
  }

  shutdownEngine() {
    this.ttsEngine?.shutdown();
  }
}