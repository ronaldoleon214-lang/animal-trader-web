import React, { useState } from 'react';
import { X, Mail, Lock, User, Phone, ArrowRight } from 'lucide-react';
import { BrandLogo } from './BrandLogo';

export function AuthModal({ isOpen, initialMode = 'login', onClose, onSuccess }) {
  const [mode, setMode] = useState(initialMode);
  const [name, setName] = useState('José López');
  const [phone, setPhone] = useState('+52 993 123 4567');
  const [email, setEmail] = useState('jose.lopez@montelargo.mx');
  const [password, setPassword] = useState('••••••••');

  if (!isOpen) return null;

  const handleSubmit = (e) => {
    e.preventDefault();
    onSuccess({
      name: mode === 'register' && name.trim() ? name.trim() : 'José López',
      email,
    });
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/75 backdrop-blur-sm p-4">
      <div className="relative w-full max-w-md rounded-3xl bg-[#1F1F1F] text-white shadow-2xl border border-white/10 overflow-hidden">
        {/* Top cattle photo header matching image11.png */}
        <div className="relative h-36 overflow-hidden">
          <img
            src="/assets/cattle-brahman-red.png"
            alt="Ganado Brahman"
            className="w-full h-full object-cover opacity-60"
          />
          <div className="absolute inset-0 bg-gradient-to-b from-black/30 via-transparent to-[#1F1F1F]" />
          <button
            onClick={onClose}
            className="absolute top-4 right-4 p-2 rounded-full bg-black/50 text-white/80 hover:text-white hover:bg-black/80 transition"
            aria-label="Cerrar"
          >
            <X className="w-4 h-4" />
          </button>
          <div className="absolute bottom-3 left-6">
            <BrandLogo variant="light" size="sm" />
          </div>
        </div>

        <form onSubmit={handleSubmit} className="p-6 pt-3 space-y-4">
          <div className="flex items-center justify-between">
            <h2 className="font-display text-3xl font-bold uppercase tracking-wide">
              {mode === 'login' ? 'Iniciar Sesión' : 'Crear Cuenta'}
            </h2>
            <span className="text-xs px-2.5 py-1 rounded-full bg-[#E31B23]/20 text-[#ff6b70] font-medium">
              Acceso Demo Web
            </span>
          </div>

          {mode === 'register' && (
            <>
              <div className="relative">
                <User className="w-4 h-4 text-neutral-400 absolute left-3.5 top-3.5" />
                <input
                  type="text"
                  value={name}
                  onChange={(e) => setName(e.target.value)}
                  placeholder="Nombre completo"
                  className="w-full bg-[#2E2E2E] border border-white/10 rounded-xl pl-10 pr-4 py-3 text-sm text-white placeholder:text-neutral-400 focus:outline-none focus:border-[#E31B23]"
                  required
                />
              </div>
              <div className="relative">
                <Phone className="w-4 h-4 text-neutral-400 absolute left-3.5 top-3.5" />
                <input
                  type="tel"
                  value={phone}
                  onChange={(e) => setPhone(e.target.value)}
                  placeholder="Número telefónico"
                  className="w-full bg-[#2E2E2E] border border-white/10 rounded-xl pl-10 pr-4 py-3 text-sm text-white placeholder:text-neutral-400 focus:outline-none focus:border-[#E31B23]"
                />
              </div>
            </>
          )}

          <div className="relative">
            <Mail className="w-4 h-4 text-neutral-400 absolute left-3.5 top-3.5" />
            <input
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="Correo electrónico"
              className="w-full bg-[#2E2E2E] border border-white/10 rounded-xl pl-10 pr-4 py-3 text-sm text-white placeholder:text-neutral-400 focus:outline-none focus:border-[#E31B23]"
              required
            />
          </div>

          <div className="relative">
            <Lock className="w-4 h-4 text-neutral-400 absolute left-3.5 top-3.5" />
            <input
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="Contraseña"
              className="w-full bg-[#2E2E2E] border border-white/10 rounded-xl pl-10 pr-4 py-3 text-sm text-white placeholder:text-neutral-400 focus:outline-none focus:border-[#E31B23]"
              required
            />
          </div>

          <button
            type="submit"
            className="w-full bg-[#E31B23] hover:bg-[#B9131A] text-white font-semibold py-3.5 rounded-xl flex items-center justify-center gap-2 transition shadow-lg shadow-[#E31B23]/25 cursor-pointer"
          >
            <span>{mode === 'login' ? 'Entrar a Animal Trader' : 'Unirme Ahora'}</span>
            <ArrowRight className="w-4 h-4" />
          </button>

          <button
            type="button"
            onClick={() => onSuccess({ name: 'José López', email: 'google-demo@animaltrader.mx' })}
            className="w-full bg-white text-[#1F1F1F] hover:bg-neutral-100 font-semibold py-3 rounded-xl flex items-center justify-center gap-2.5 transition text-sm cursor-pointer"
          >
            <svg className="w-4 h-4" viewBox="0 0 24 24">
              <path fill="#EA4335" d="M12 5c1.6 0 3 .6 4.1 1.6l3.1-3.1C17.3 1.7 14.8 1 12 1 7.4 1 3.5 3.6 1.6 7.4l3.7 2.9C6.2 7.2 8.9 5 12 5z" />
              <path fill="#4285F4" d="M23.5 12.3c0-.8-.1-1.6-.2-2.3H12v4.5h6.5c-.3 1.5-1.1 2.8-2.4 3.6l3.7 2.9c2.2-2 3.7-5 3.7-8.7z" />
              <path fill="#FBBC05" d="M5.3 14.7c-.2-.8-.4-1.7-.4-2.7s.2-1.9.4-2.7L1.6 6.4C.6 8.1 0 10 0 12s.6 3.9 1.6 5.6l3.7-2.9z" />
              <path fill="#34A853" d="M12 23c3.2 0 6-1.1 8-3l-3.7-2.9c-1.1.7-2.5 1.2-4.3 1.2-3.1 0-5.8-2.1-6.7-5l-3.7 2.9C3.5 20.4 7.4 23 12 23z" />
            </svg>
            Continuar con Google
          </button>

          <div className="pt-2 flex items-center justify-between text-xs text-neutral-400">
            <button
              type="button"
              onClick={() => setMode(mode === 'login' ? 'register' : 'login')}
              className="hover:text-white underline underline-offset-4 cursor-pointer"
            >
              {mode === 'login' ? '¿No tienes cuenta? Regístrate' : '¿Ya tienes cuenta? Inicia sesión'}
            </button>
            <span>Sin backend • Demo interactiva</span>
          </div>
        </form>
      </div>
    </div>
  );
}
