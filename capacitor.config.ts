import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.petrobras.lastro',
  appName: 'Lastro Study',
  webDir: 'public',
  server: {
    // Em dev, pode apontar pro Vercel:
    // url: 'https://seu-app.vercel.app',
    // cleartext: true
  },
  android: {
    buildOptions: {
      keystorePath: undefined,
      keystoreAlias: undefined,
    }
  },
  plugins: {
    SplashScreen: {
      launchShowDuration: 1500,
      backgroundColor: '#0f172a',
    }
  }
};

export default config;
