import React, { useState } from 'react';
import {
  Gavel,
  Users,
  Stethoscope,
  ShoppingBag,
  ArrowRight,
  Globe,
  ShieldCheck,
  Dna,
  Smartphone,
  CheckCircle2,
  ArrowUpRight,
  TrendingUp,
  XCircle,
  Zap,
} from 'lucide-react';
import { BrandLogo } from './BrandLogo';

export function LandingPage({ onEnterApp, onOpenAuth }) {
  const [modelTab, setModelTab] = useState('ganado');
  const pillars = [
    {
      num: '01',
      icon: Gavel,
      tab: 'auctions',
      title: 'Subastas Online en Vivo',
      desc: 'Puja en tiempo real por lotes de ganado de registro, pajillas Wagyu y embriones con conversión MXN / USD / GTQ.',
      badge: '4 Lotes Activos',
    },
    {
      num: '02',
      icon: Users,
      tab: 'feed',
      title: 'Red Social Ganadera',
      desc: 'Conecta con criadores del mundo, comparte ejemplares de tu rancho, comenta y construye reputación comercial.',
      badge: 'Comunidad Global',
    },
    {
      num: '03',
      icon: Dna,
      tab: 'agribusiness',
      title: 'Semen, Embriones y Vets',
      desc: 'Genética élite e inseminación artificial (1 eyaculado rinde hasta 1,400 vacas) y directorio veterinario certificado.',
      badge: 'Alta Genética',
    },
    {
      num: '04',
      icon: ShoppingBag,
      tab: 'marketplace',
      title: 'Marketplace & Alimentos',
      desc: 'Publica ganado en pie, forrajes, alimento balanceado y equipo agropecuario con contacto directo sin intermediarios.',
      badge: 'Trato Directo',
    },
  ];

  const viejoNuevo =
    modelTab === 'ganado'
      ? [
          {
            axis: 'Qué (What)',
            icon: ShoppingBag,
            old: 'Venta de ganado de forma tradicional y local.',
            now: 'Trading virtual en red social con catálogo verificado de ejemplares.',
            metric: 'Catálogo Global',
          },
          {
            axis: 'Quién (Who)',
            icon: Users,
            old: 'Siempre los mismos clientes locales o intermediarios.',
            now: 'Criadores, ganaderías de registro y compradores internacionales.',
            metric: 'Red Mundial',
          },
          {
            axis: 'Cómo (How)',
            icon: Smartphone,
            old: 'Venta presencial limitada a la misma ganadería.',
            now: 'Tienda virtual, subastas cronometradas y baúl digital público.',
            metric: 'Subastas 24/7',
          },
          {
            axis: 'Valor (Value)',
            icon: TrendingUp,
            old: 'Mercado limitado, poco alcance y lenta rotación.',
            now: 'Gran alcance al público objetivo y contacto directo sin intermediarios.',
            metric: 'Trato Directo',
          },
        ]
      : [
          {
            axis: 'Qué (What)',
            icon: Dna,
            old: 'Venta de pajillas de forma tradicional en ferias o ranchos.',
            now: 'Comercialización digital de semen y embriones certificados en línea.',
            metric: 'Genética Élite',
          },
          {
            axis: 'Quién (Who)',
            icon: Users,
            old: 'Mismos compradores de la región con poca variedad genética.',
            now: 'Ganaderos buscando mejorar su hato en cualquier estado o país.',
            metric: '1,400+ Vacas/Eyac.',
          },
          {
            axis: 'Cómo (How)',
            icon: Smartphone,
            old: 'Catálogos impresos y pedidos telefónicos lentos.',
            now: 'Subastas por lotes de pajillas + directorio veterinario integrado.',
            metric: 'Envío Criogénico',
          },
          {
            axis: 'Valor (Value)',
            icon: TrendingUp,
            old: 'Poca visibilidad de sementales campeones fuera de su zona.',
            now: 'Contacto directo con vendedores de pajillas y laboratorios aliados.',
            metric: 'Alta Rentabilidad',
          },
        ];

  return (
    <div className="min-h-screen bg-[#F6F5F3] text-[#18181B]">
      {/* Sticky Header */}
      <header className="sticky top-0 z-40 bg-[#18181B]/95 backdrop-blur-md border-b border-white/10">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 flex items-center justify-between gap-4">
          <BrandLogo variant="light" size="sm" />

          <nav className="hidden lg:flex items-center gap-8 text-sm font-medium text-neutral-300 whitespace-nowrap">
            <a href="#mision" className="hover:text-white transition">Misión y Visión</a>
            <a href="#ecosistema" className="hover:text-white transition">Ecosistema</a>
            <a href="#genetica" className="hover:text-white transition">Genética IA</a>
            <a href="#modelo" className="hover:text-white transition">Modelo de Negocio</a>
          </nav>

          <div className="flex items-center gap-3">
            <button
              onClick={() => onOpenAuth('login')}
              className="hidden sm:inline-flex px-4 py-2 text-sm font-medium text-neutral-200 hover:text-white transition cursor-pointer"
            >
              Iniciar Sesión
            </button>
            <button
              onClick={() => onEnterApp('auctions')}
              className="inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white text-sm font-semibold shadow-lg shadow-[#E31B23]/25 transition cursor-pointer"
            >
              <span>Abrir Web App</span>
              <ArrowRight className="w-4 h-4" />
            </button>
          </div>
        </div>
      </header>

      {/* Hero Section */}
      <section className="relative bg-[#18181B] text-white overflow-hidden">
        <div className="absolute inset-0">
          <img
            src="/assets/hero-pasture.png"
            alt="Ganadería Animal Trader"
            className="w-full h-full object-cover opacity-35 scale-105"
          />
          <div className="absolute inset-0 bg-gradient-to-r from-[#18181B] via-[#18181B]/85 to-[#18181B]/45" />
          <div className="absolute inset-0 bg-grid-subtle opacity-50" />
          <div className="absolute -top-24 -right-24 w-96 h-96 bg-[#E31B23]/20 rounded-full blur-3xl" />
        </div>

        <div className="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-12 pb-24 lg:pt-16 lg:pb-28 grid lg:grid-cols-12 gap-10 items-center">
          <div className="lg:col-span-7 space-y-6">
            <h1 className="font-display text-5xl sm:text-6xl lg:text-[5rem] font-extrabold uppercase tracking-tight leading-[0.92]">
              Conecta, Subasta y{' '}
              <span className="text-[#E31B23]">Haz Trading</span>{' '}
              Ganadero
            </h1>

            <p className="text-base sm:text-lg text-neutral-300 max-w-xl leading-relaxed">
              Animal Trader es la red social con enfoque comercial para ganaderos y criadores de registro en cualquier parte del mundo. Compra y vende ganado, pajillas de semen, embriones, alimentos y servicios veterinarios en un solo ecosistema.
            </p>

            <div className="flex flex-wrap items-center gap-3.5">
              <button
                onClick={() => onEnterApp('feed')}
                className="inline-flex items-center gap-2.5 px-7 py-3.5 rounded-2xl bg-[#E31B23] hover:bg-[#B9131A] text-white font-semibold shadow-xl shadow-[#E31B23]/30 transition cursor-pointer"
              >
                <span>Entrar a la Plataforma</span>
                <ArrowRight className="w-5 h-5" />
              </button>
              <button
                onClick={() => onEnterApp('auctions')}
                className="inline-flex items-center gap-2.5 px-6 py-3.5 rounded-2xl bg-white/10 hover:bg-white/15 border border-white/15 text-white font-semibold backdrop-blur-md transition cursor-pointer"
              >
                <Gavel className="w-5 h-5 text-[#E31B23]" />
                <span>Ver Subastas en Vivo</span>
              </button>
            </div>

            {/* Bento Stats Strip */}
            <div className="grid grid-cols-3 gap-3 pt-2 max-w-xl">
              <div className="bg-white/5 border border-white/10 backdrop-blur-sm rounded-2xl p-3.5">
                <div className="font-display text-3xl font-extrabold text-white tabular-nums">1,400+</div>
                <div className="text-[11px] text-neutral-400">Vacas por eyaculado con IA</div>
              </div>
              <div className="bg-white/5 border border-white/10 backdrop-blur-sm rounded-2xl p-3.5">
                <div className="font-display text-3xl font-extrabold text-[#E31B23] tabular-nums">41 Mil MDD</div>
                <div className="text-[11px] text-neutral-400">Mercado agroexportador</div>
              </div>
              <div className="bg-white/5 border border-white/10 backdrop-blur-sm rounded-2xl p-3.5">
                <div className="font-display text-3xl font-extrabold text-white tabular-nums">24/7</div>
                <div className="text-[11px] text-neutral-400">Subastas y trato directo</div>
              </div>
            </div>
          </div>

          {/* App Mockup + Floating Live Auction Card */}
          <div className="lg:col-span-5 flex justify-center relative">
            <div className="relative">
              <div className="absolute -inset-8 bg-[#E31B23]/25 blur-3xl rounded-full" />
              <img
                src="/assets/app-mockup.png"
                alt="Animal Trader App Móvil"
                className="relative w-64 sm:w-72 lg:w-[21rem] drop-shadow-2xl"
              />

              <div
                onClick={() => onEnterApp('auctions')}
                className="hidden sm:flex items-center gap-3.5 absolute -left-8 bottom-10 bg-[#18181B]/95 backdrop-blur-xl border border-white/15 rounded-2xl p-3.5 shadow-2xl cursor-pointer hover:border-[#E31B23] transition"
              >
                <div className="w-10 h-10 rounded-xl bg-[#E31B23] flex items-center justify-center shrink-0">
                  <TrendingUp className="w-5 h-5 text-white" />
                </div>
                <div>
                  <div className="flex items-center gap-1.5 text-[10px] font-bold uppercase tracking-wider text-emerald-400">
                    <span className="w-1.5 h-1.5 rounded-full bg-emerald-400 animate-pulse" />
                    Subasta Activa • Lote 01
                  </div>
                  <div className="text-xs font-bold text-white">VBV ROA RED GALAXY Y46</div>
                  <div className="text-xs font-extrabold text-[#ff6b70] tabular-nums">$13,000.00 MXN • 14 pujas</div>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Organic curve bottom */}
        <div className="absolute bottom-0 left-0 right-0 overflow-hidden leading-none">
          <svg viewBox="0 0 1440 64" className="w-full h-10 sm:h-12 fill-[#F6F5F3]" preserveAspectRatio="none">
            <path d="M0,24 C360,72 1080,0 1440,44 L1440,64 L0,64 Z" />
          </svg>
        </div>
      </section>

      {/* Mission, Vision & Manifesto Bento */}
      <section id="mision" className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-6 pb-10">
        <div className="grid md:grid-cols-12 gap-5">
          {/* Misión */}
          <div className="md:col-span-6 bg-white rounded-3xl p-7 sm:p-8 shadow-sm border border-neutral-200/90 relative overflow-hidden flex flex-col justify-between">
            <div className="absolute left-0 top-0 bottom-0 w-1.5 bg-[#E31B23]" />
            <div>
              <div className="flex items-center justify-between mb-5">
                <div className="inline-flex items-center gap-2.5">
                  <div className="w-11 h-11 rounded-2xl bg-[#E31B23]/10 text-[#E31B23] flex items-center justify-center">
                    <ShieldCheck className="w-5 h-5" />
                  </div>
                  <span className="text-[11px] font-bold uppercase tracking-widest text-[#E31B23]">
                    01 • Propósito
                  </span>
                </div>
                <span className="font-display text-4xl font-extrabold text-neutral-100 select-none">MISIÓN</span>
              </div>
              <h2 className="font-display text-3xl sm:text-4xl font-extrabold uppercase tracking-tight mb-3">
                Nuestra Misión
              </h2>
              <p className="text-sm sm:text-base text-neutral-600 leading-relaxed">
                Poner al alcance a las mejores ganaderías y criadores de ganado de registro, enlazando su pasión por esta actividad productiva para realizar compra o venta segura, contribuyendo al mejor desarrollo de las razas bovinas.
              </p>
            </div>
            <div className="mt-6 pt-4 border-t border-neutral-100 flex flex-wrap gap-2">
              <span className="text-[11px] font-semibold px-3 py-1 rounded-full bg-neutral-100 text-neutral-700">
                Ganaderías de Registro
              </span>
              <span className="text-[11px] font-semibold px-3 py-1 rounded-full bg-neutral-100 text-neutral-700">
                Compra y Venta Segura
              </span>
            </div>
          </div>

          {/* Visión */}
          <div className="md:col-span-6 bg-[#18181B] text-white rounded-3xl p-7 sm:p-8 shadow-xl relative overflow-hidden flex flex-col justify-between">
            <img
              src="/assets/cattle-genetics.jpg"
              alt="Visión Animal Trader"
              className="absolute inset-0 w-full h-full object-cover opacity-15"
            />
            <div className="absolute inset-0 bg-gradient-to-br from-[#18181B] via-[#18181B]/90 to-[#E31B23]/20" />
            <div className="relative">
              <div className="flex items-center justify-between mb-5">
                <div className="inline-flex items-center gap-2.5">
                  <div className="w-11 h-11 rounded-2xl bg-[#E31B23] text-white flex items-center justify-center shadow-lg shadow-[#E31B23]/30">
                    <Globe className="w-5 h-5" />
                  </div>
                  <span className="text-[11px] font-bold uppercase tracking-widest text-[#ff7b80]">
                    02 • Alcance Global
                  </span>
                </div>
                <span className="font-display text-4xl font-extrabold text-white/10 select-none">VISIÓN</span>
              </div>
              <h2 className="font-display text-3xl sm:text-4xl font-extrabold uppercase tracking-tight mb-3">
                Nuestra Visión
              </h2>
              <p className="text-sm sm:text-base text-neutral-300 leading-relaxed">
                Ser una red comercial que compita a nivel mundial, brindando soluciones tecnológicas en el ámbito de la Ganadería de Genética que permitan coadyuvar al desarrollo sostenible de esta actividad económica.
              </p>
            </div>
            <div className="relative mt-6 pt-4 border-t border-white/10 flex flex-wrap gap-2">
              <span className="text-[11px] font-semibold px-3 py-1 rounded-full bg-white/10 text-white border border-white/10">
                Competitividad Mundial
              </span>
              <span className="text-[11px] font-semibold px-3 py-1 rounded-full bg-white/10 text-white border border-white/10">
                Ganadería de Genética
              </span>
            </div>
          </div>

          {/* Manifesto Editorial Banner */}
          <div className="md:col-span-12 bg-gradient-to-r from-[#E31B23] via-[#C8161D] to-[#9E1016] text-white rounded-3xl px-7 py-6 sm:px-9 sm:py-7 flex flex-col lg:flex-row items-center justify-between gap-5 shadow-xl shadow-[#E31B23]/20 relative overflow-hidden">
            <div className="absolute inset-0 bg-grid-subtle opacity-30" />
            <div className="relative flex items-center gap-4 text-center lg:text-left">
              <span className="hidden sm:flex font-display text-6xl font-extrabold text-white/25 leading-none select-none">“</span>
              <div>
                <p className="font-display text-2xl sm:text-3xl font-extrabold uppercase tracking-wide leading-tight">
                  El ganadero no solo produce leche y carne, produce el futuro.
                </p>
                <p className="text-xs text-white/80 uppercase tracking-widest font-semibold mt-1">
                  Tres claves del campo: Amor • Afición • Sacrificio
                </p>
              </div>
            </div>
            <button
              onClick={() => onEnterApp('feed')}
              className="relative shrink-0 inline-flex items-center gap-2 px-5 py-3 rounded-2xl bg-[#18181B] hover:bg-black text-white text-xs font-bold uppercase tracking-wider transition cursor-pointer shadow-lg"
            >
              <span>Unirme a la Red</span>
              <ArrowRight className="w-4 h-4" />
            </button>
          </div>
        </div>
      </section>

      {/* Ecosystem / Interactive Modules */}
      <section id="ecosistema" className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">
        <div className="flex flex-col md:flex-row md:items-end justify-between gap-4 mb-7">
          <div>
            <span className="text-xs font-bold uppercase tracking-widest text-[#E31B23]">
              Sistema Completo en Web
            </span>
            <h2 className="font-display text-4xl sm:text-5xl font-extrabold uppercase tracking-tight mt-0.5">
              Todo el Poder de la App, Ahora en tu Navegador
            </h2>
          </div>
          <button
            onClick={() => onEnterApp('feed')}
            className="inline-flex items-center gap-2 text-sm font-semibold text-[#E31B23] hover:text-[#B9131A] cursor-pointer shrink-0"
          >
            <span>Explorar todos los módulos</span>
            <ArrowRight className="w-4 h-4" />
          </button>
        </div>

        <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-5">
          {pillars.map((item) => {
            const Icon = item.icon;
            return (
              <div
                key={item.title}
                onClick={() => onEnterApp(item.tab)}
                className="group bg-white rounded-3xl p-6 border border-neutral-200/90 shadow-sm hover:shadow-xl hover:-translate-y-1 hover:border-[#E31B23]/50 transition-all duration-300 cursor-pointer flex flex-col justify-between"
              >
                <div>
                  <div className="flex items-center justify-between mb-5">
                    <div className="w-11 h-11 rounded-2xl bg-[#18181B] group-hover:bg-[#E31B23] text-white flex items-center justify-center transition-colors">
                      <Icon className="w-5 h-5" />
                    </div>
                    <span className="font-display text-2xl font-extrabold text-neutral-200 group-hover:text-[#E31B23]/30 transition-colors">
                      {item.num}
                    </span>
                  </div>
                  <span className="inline-block text-[10px] font-bold uppercase tracking-wider px-2.5 py-1 rounded-full bg-neutral-100 text-neutral-600 mb-2.5">
                    {item.badge}
                  </span>
                  <h3 className="font-display text-2xl font-bold uppercase tracking-tight mb-1.5">
                    {item.title}
                  </h3>
                  <p className="text-sm text-neutral-600 leading-relaxed">{item.desc}</p>
                </div>

                <div className="mt-5 pt-3.5 border-t border-neutral-100 flex items-center justify-between text-xs font-bold uppercase tracking-wider text-[#E31B23]">
                  <span>Abrir módulo</span>
                  <ArrowUpRight className="w-4 h-4 group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-transform" />
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* Genetics & Artificial Insemination Highlight */}
      <section id="genetica" className="bg-white border-y border-neutral-200/80 py-12">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 grid lg:grid-cols-12 gap-10 items-center">
          <div className="lg:col-span-6 space-y-4">
            <span className="text-xs font-bold uppercase tracking-widest text-[#E31B23]">
              Semen, Embriones y Veterinarios
            </span>
            <h2 className="font-display text-4xl sm:text-5xl font-extrabold uppercase tracking-tight">
              Mejoramiento Genético sin Fronteras
            </h2>
            <p className="text-sm sm:text-base text-neutral-600 leading-relaxed">
              La inseminación artificial es indispensable para acceder a animales de altas producciones en corto tiempo y competir en el mercado actual.
            </p>
            <ul className="space-y-2.5 pt-1">
              {[
                'Mejor aprovechamiento del macho: un eyaculado diluido y congelado alcanza hasta para 1,400 vacas.',
                'Mejoramiento genético más rápido y económico que mantener sementales de monta libre.',
                'Mayor fertilidad y control sanitario del rebaño.',
                'Uso de sementales campeones a grandes distancias mediante semen congelado y embriones.',
              ].map((point) => (
                <li key={point} className="flex items-start gap-2.5 text-sm text-neutral-700">
                  <CheckCircle2 className="w-5 h-5 text-[#E31B23] shrink-0 mt-0.5" />
                  <span>{point}</span>
                </li>
              ))}
            </ul>
            <div className="pt-2">
              <button
                onClick={() => onEnterApp('agribusiness')}
                className="inline-flex items-center gap-2.5 px-6 py-3 rounded-2xl bg-[#18181B] hover:bg-[#E31B23] text-white text-sm font-semibold transition cursor-pointer shadow-md"
              >
                <Stethoscope className="w-4 h-4" />
                <span>Ver Catálogo Genético y Veterinarios</span>
              </button>
            </div>
          </div>

          <div className="lg:col-span-6 grid grid-cols-2 gap-4">
            <div className="relative rounded-3xl overflow-hidden shadow-lg border border-neutral-200 bg-neutral-900 aspect-[4/3]">
              <img
                src="/assets/cattle-genetics.jpg"
                alt="Genética Bovina"
                className="w-full h-full object-cover"
              />
              <div className="absolute inset-0 bg-gradient-to-t from-black/75 via-transparent to-transparent flex items-end p-4">
                <div>
                  <div className="text-[10px] font-bold uppercase tracking-wider text-[#ff7b80]">Inseminación Artificial</div>
                  <div className="text-sm font-bold text-white">Hasta 1,400 vacas por eyaculado</div>
                </div>
              </div>
            </div>
            <div className="relative rounded-3xl overflow-hidden shadow-lg border border-neutral-200 bg-neutral-900 aspect-[4/3]">
              <img
                src="/assets/hero-pasture.png"
                alt="Ganadería en Pastoreo"
                className="w-full h-full object-cover"
              />
              <div className="absolute inset-0 bg-gradient-to-t from-black/75 via-transparent to-transparent flex items-end p-4">
                <div>
                  <div className="text-[10px] font-bold uppercase tracking-wider text-[#ff7b80]">Red Veterinaria</div>
                  <div className="text-sm font-bold text-white">Especialistas en transferencia</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Business Model Transformation — Interactive Comparison Matrix */}
      <section id="modelo" className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div className="flex flex-col lg:flex-row lg:items-end justify-between gap-5 mb-7">
          <div>
            <span className="text-xs font-bold uppercase tracking-widest text-[#E31B23]">
              Evolución Comercial
            </span>
            <h2 className="font-display text-4xl sm:text-5xl font-extrabold uppercase tracking-tight mt-0.5">
              Del Rancho Tradicional al Trading Digital
            </h2>
          </div>

          {/* Interactive Switcher from Slides 20 & 21 */}
          <div className="inline-flex p-1.5 rounded-2xl bg-white border border-neutral-200 shadow-sm self-start lg:self-auto">
            <button
              onClick={() => setModelTab('ganado')}
              className={`px-4 py-2 rounded-xl text-xs font-bold uppercase tracking-wider transition cursor-pointer ${
                modelTab === 'ganado'
                  ? 'bg-[#E31B23] text-white shadow-sm'
                  : 'text-neutral-600 hover:text-[#18181B]'
              }`}
            >
              Trading de Ganado
            </button>
            <button
              onClick={() => setModelTab('pajillas')}
              className={`px-4 py-2 rounded-xl text-xs font-bold uppercase tracking-wider transition cursor-pointer ${
                modelTab === 'pajillas'
                  ? 'bg-[#18181B] text-white shadow-sm'
                  : 'text-neutral-600 hover:text-[#18181B]'
              }`}
            >
              Venta de Pajillas
            </button>
          </div>
        </div>

        <div className="space-y-3.5">
          {viejoNuevo.map((item) => {
            const Icon = item.icon;
            return (
              <div
                key={item.axis}
                className="group bg-white rounded-3xl border border-neutral-200/90 shadow-sm hover:shadow-lg hover:border-[#E31B23]/40 transition-all overflow-hidden grid md:grid-cols-12 items-stretch"
              >
                {/* Axis Badge */}
                <div className="md:col-span-3 p-5 bg-neutral-50 border-b md:border-b-0 md:border-r border-neutral-200/70 flex items-center gap-3.5">
                  <div className="w-11 h-11 rounded-2xl bg-[#18181B] group-hover:bg-[#E31B23] text-white flex items-center justify-center shrink-0 transition-colors">
                    <Icon className="w-5 h-5" />
                  </div>
                  <div>
                    <div className="text-[10px] font-bold uppercase tracking-widest text-neutral-400">Eje de Valor</div>
                    <div className="font-display text-2xl font-extrabold uppercase tracking-tight text-[#18181B]">
                      {item.axis}
                    </div>
                  </div>
                </div>

                {/* Before */}
                <div className="md:col-span-4 p-5 flex items-center gap-3 border-b md:border-b-0 md:border-r border-neutral-100">
                  <XCircle className="w-5 h-5 text-neutral-300 shrink-0" />
                  <div>
                    <span className="text-[10px] font-bold uppercase tracking-wider text-neutral-400 block">
                      Antes • Tradicional
                    </span>
                    <p className="text-sm text-neutral-500">{item.old}</p>
                  </div>
                </div>

                {/* After (Animal Trader) */}
                <div className="md:col-span-5 p-5 bg-[#18181B] text-white flex items-center justify-between gap-4 relative overflow-hidden">
                  <div className="absolute right-0 top-0 bottom-0 w-1 bg-[#E31B23]" />
                  <div className="flex items-start gap-3">
                    <Zap className="w-5 h-5 text-[#E31B23] shrink-0 mt-0.5" />
                    <div>
                      <span className="text-[10px] font-bold uppercase tracking-wider text-[#ff7b80] block">
                        Ahora • Con Animal Trader
                      </span>
                      <p className="text-sm font-medium text-white">{item.now}</p>
                    </div>
                  </div>
                  <span className="hidden sm:inline-block shrink-0 text-[10px] font-bold uppercase tracking-wider px-2.5 py-1 rounded-full bg-white/10 text-white border border-white/10">
                    {item.metric}
                  </span>
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* App Screens Showcase & Final CTA */}
      <section className="bg-[#18181B] text-white py-14 relative overflow-hidden">
        <div className="absolute inset-0 bg-grid-subtle opacity-40" />
        <div className="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 grid lg:grid-cols-12 gap-10 items-center">
          <div className="lg:col-span-5 space-y-5">
            <div className="inline-flex items-center gap-2 text-xs font-bold uppercase tracking-widest text-[#E31B23]">
              <Smartphone className="w-4 h-4" />
              Experiencia Unificada
            </div>
            <h2 className="font-display text-4xl sm:text-5xl font-extrabold uppercase tracking-tight leading-[0.95]">
              Listo para Hacer Trading Ganadero
            </h2>
            <p className="text-neutral-300 text-sm leading-relaxed">
              Prueba ahora mismo la versión web interactiva con subastas en vivo, muro social, catálogo de genética, directorio veterinario y tu baúl de razas.
            </p>
            <div className="flex flex-wrap gap-3 pt-1">
              <button
                onClick={() => onEnterApp('auctions')}
                className="px-6 py-3.5 rounded-2xl bg-[#E31B23] hover:bg-[#B9131A] text-white font-semibold text-sm transition cursor-pointer shadow-lg shadow-[#E31B23]/25"
              >
                Entrar a Subastas
              </button>
              <button
                onClick={() => onEnterApp('profile')}
                className="px-6 py-3.5 rounded-2xl bg-white/10 hover:bg-white/20 text-white font-semibold text-sm transition cursor-pointer"
              >
                Ver Perfil de Ganadero
              </button>
            </div>
          </div>

          <div className="lg:col-span-7 relative">
            <div className="absolute -inset-6 bg-[#E31B23]/20 blur-3xl rounded-full" />
            <div className="relative bg-white/5 border border-white/10 backdrop-blur-xl rounded-3xl p-4 sm:p-6 shadow-2xl">
              <img
                src="/assets/app-screens.png"
                alt="Pantallas de Animal Trader"
                className="w-full object-contain drop-shadow-2xl"
              />
            </div>
          </div>
        </div>
      </section>

      {/* Footer */}
      <footer className="bg-[#121215] text-neutral-400 py-8 border-t border-white/10">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col sm:flex-row items-center justify-between gap-4">
          <BrandLogo variant="light" size="sm" />
          <p className="text-xs text-center sm:text-right">
            Animal Trader • Red Social &amp; Trading Ganadero Mundial. Prototipo Web Frontend interactivo.
          </p>
        </div>
      </footer>
    </div>
  );
}
