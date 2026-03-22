# 🛢️ Lastro Study — App de Estudos Petrobras

App offline para concurso **Petrobras — Operação de Lastro** (Cesgranrio 2026).

## Conteúdo
- 📖 48 aulas completas (Mecânica, Hidrostática, Eletricidade, Geometria, Matemática, Português)
- 🃏 ~200 flashcards com sistema Leitner de repetição espaçada
- 📋 150 questões no formato Cesgranrio (5 alternativas A-E)
- 🎯 4 simulados temáticos baseados em provas reais (2023.1 e 2023.2)
- ⏱️ Timer Pomodoro integrado
- 📊 Estatísticas e caderno de erros

## Deploy Rápido

### 1. Vercel (Web)
```bash
npm i -g vercel
vercel --prod
```

### 2. Testar local
```bash
npx serve public -l 3000
# Abra http://localhost:3000
```

### 3. APK Android (Capacitor)
```bash
npm install
npx cap init "Lastro Study" com.petrobras.lastro --web-dir public
npx cap add android
npx cap sync android
npx cap open android   # Abre no Android Studio
# No Android Studio: Build → Build APK
```

> ⚠️ Precisa do Android Studio instalado para gerar o APK.

## Sync entre dispositivos (Supabase)

### Setup
1. Crie um projeto no [supabase.com](https://supabase.com)
2. Execute o SQL abaixo no SQL Editor do Supabase
3. No app, clique no ícone ☁️ e configure URL + Anon Key

### SQL para criar a tabela
```sql
CREATE TABLE study_progress (
  user_id TEXT PRIMARY KEY,
  data JSONB NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE study_progress ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can manage own data"
  ON study_progress FOR ALL
  USING (true) WITH CHECK (true);
```

### Como funciona
- **Offline**: tudo funciona normal via localStorage
- **Online**: ao salvar progresso, sincroniza com Supabase
- **Ao abrir**: se existir versão mais recente na nuvem, pergunta se quer carregar
- **Multi-device**: use o mesmo `user_id` no celular e PC

## PWA (Progressive Web App)
O app já é uma PWA completa:
- ✅ Service Worker para cache offline
- ✅ Manifest para instalação
- ✅ Funciona sem internet após primeiro acesso
- ✅ No Android: Chrome → ⋮ → "Adicionar à tela inicial"

## Stack
HTML/CSS/JS vanilla — zero dependências em produção.
Capacitor apenas para empacotar como APK nativo.
