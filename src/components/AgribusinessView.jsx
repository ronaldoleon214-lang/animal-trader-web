import React, { useState } from 'react';
import { Dna, Stethoscope, Award, Star, MapPin, CheckCircle2, PhoneCall, ShieldCheck, Sparkles } from 'lucide-react';
import { AGRIBUSINESS_GENETICS, AGRIBUSINESS_VETS, SPONSORS } from '../data/mockData';

const GENETIC_IMAGES = [
  '/assets/cattle-genetics.jpg',
  '/assets/hero-pasture.png',
  '/assets/cattle-genetics.jpg',
];

export function AgribusinessView({ onNotify }) {
  const [section, setSection] = useState('genetics');

  return (
    <div className="space-y-6">
      {/* Rich Visual Banner */}
      <div className="bg-[#18181B] text-white rounded-3xl p-6 sm:p-8 relative overflow-hidden">
        <img
          src="/assets/cattle-genetics.jpg"
          alt="Genética Bovina"
          className="absolute inset-0 w-full h-full object-cover opacity-25"
        />
        <div className="absolute inset-0 bg-gradient-to-r from-[#18181B] via-[#18181B]/90 to-[#18181B]/60" />

        <div className="relative z-10 flex flex-col lg:flex-row lg:items-center justify-between gap-6">
          <div className="max-w-xl space-y-2">
            <span className="inline-flex items-center gap-1.5 text-xs font-bold uppercase tracking-widest text-[#E31B23]">
              <ShieldCheck className="w-4 h-4" />
              Hub de Agronegocios
            </span>
            <h2 className="font-display text-3xl sm:text-4xl font-extrabold uppercase tracking-tight">
              Semen, Embriones, Veterinarios y Patrocinadores
            </h2>
            <p className="text-xs sm:text-sm text-neutral-300 leading-relaxed">
              Potencia la fertilidad y genética de tu hato. Conecta con laboratorios certificados y médicos veterinarios especialistas en reproducción bovina.
            </p>
          </div>

          <div className="grid grid-cols-3 gap-2.5 sm:gap-3 shrink-0">
            <div className="bg-white/10 backdrop-blur-md border border-white/10 rounded-2xl p-3 sm:p-4 text-center">
              <div className="font-display text-2xl sm:text-3xl font-extrabold text-white">1,400+</div>
              <div className="text-[10px] sm:text-[11px] text-neutral-300">Vacas / Eyac.</div>
            </div>
            <div className="bg-white/10 backdrop-blur-md border border-white/10 rounded-2xl p-3 sm:p-4 text-center">
              <div className="font-display text-2xl sm:text-3xl font-extrabold text-[#E31B23]">95%</div>
              <div className="text-[10px] sm:text-[11px] text-neutral-300">Motilidad Cert.</div>
            </div>
            <div className="bg-white/10 backdrop-blur-md border border-white/10 rounded-2xl p-3 sm:p-4 text-center">
              <div className="font-display text-2xl sm:text-3xl font-extrabold text-white">24/7</div>
              <div className="text-[10px] sm:text-[11px] text-neutral-300">Red Veterinaria</div>
            </div>
          </div>
        </div>
      </div>

      {/* Category Switcher (Responsive scrollable/grid on mobile) */}
      <div className="grid grid-cols-1 sm:flex sm:flex-wrap gap-2">
        {[
          { id: 'genetics', label: 'Semen y Embriones', icon: Dna, count: AGRIBUSINESS_GENETICS.length },
          { id: 'vets', label: 'Médicos Veterinarios', icon: Stethoscope, count: AGRIBUSINESS_VETS.length },
          { id: 'sponsors', label: 'Patrocinadores', icon: Award, count: SPONSORS.length },
        ].map((tab) => {
          const Icon = tab.icon;
          const active = section === tab.id;
          return (
            <button
              key={tab.id}
              onClick={() => setSection(tab.id)}
              className={`inline-flex items-center justify-between sm:justify-start gap-2 px-4 py-3 sm:py-2.5 rounded-2xl text-sm font-semibold transition cursor-pointer ${
                active
                  ? 'bg-[#E31B23] text-white shadow-md shadow-[#E31B23]/20'
                  : 'bg-white text-neutral-700 border border-neutral-200 hover:border-[#18181B]'
              }`}
            >
              <span className="inline-flex items-center gap-2">
                <Icon className="w-4 h-4" />
                <span>{tab.label}</span>
              </span>
              <span
                className={`text-[11px] px-2 py-0.5 rounded-full font-bold ${
                  active ? 'bg-white/20 text-white' : 'bg-neutral-100 text-neutral-600'
                }`}
              >
                {tab.count}
              </span>
            </button>
          );
        })}
      </div>

      {/* Genetics Section */}
      {section === 'genetics' && (
        <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
          {AGRIBUSINESS_GENETICS.map((item, idx) => (
            <div
              key={item.id}
              className="group bg-white rounded-3xl border border-neutral-200/90 shadow-sm hover:shadow-xl hover:border-[#E31B23]/40 transition-all overflow-hidden flex flex-col justify-between"
            >
              <div>
                <div className="relative h-40 bg-neutral-100 overflow-hidden">
                  <img
                    src={GENETIC_IMAGES[idx % GENETIC_IMAGES.length]}
                    alt={item.name}
                    className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
                  />
                  <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-black/15 to-transparent" />
                  <span className="absolute top-3 left-3 text-[11px] font-bold uppercase tracking-wider px-3 py-1 rounded-full bg-[#E31B23] text-white shadow">
                    {item.type}
                  </span>
                  <span className="absolute bottom-3 right-3 text-xs font-bold text-emerald-300 bg-black/70 backdrop-blur px-2.5 py-1 rounded-full">
                    {item.fertility}
                  </span>
                </div>

                <div className="p-5 space-y-2.5">
                  <h3 className="font-display text-2xl font-bold uppercase tracking-tight leading-tight">
                    {item.name}
                  </h3>
                  <p className="text-xs text-neutral-600 leading-relaxed">{item.detail}</p>
                  <div className="text-xs text-neutral-500 pt-1">
                    Laboratorio: <strong className="text-[#18181B]">{item.lab}</strong>
                  </div>
                </div>
              </div>

              <div className="p-5 pt-0 space-y-3">
                <div className="pt-3 border-t border-neutral-100 flex items-baseline justify-between">
                  <span className="font-display text-2xl font-extrabold text-[#18181B] tabular-nums">
                    ${item.priceMXN.toLocaleString('es-MX')} MXN
                  </span>
                  <span className="text-xs font-medium text-neutral-500">Mín: {item.minOrder}</span>
                </div>
                <button
                  onClick={() =>
                    onNotify(`Solicitud enviada para ${item.name}. Un asesor genético te contactará.`)
                  }
                  className="w-full py-3 rounded-xl bg-[#18181B] hover:bg-[#E31B23] text-white text-xs font-bold uppercase tracking-wider transition cursor-pointer"
                >
                  Solicitar Pedido
                </button>
              </div>
            </div>
          ))}
        </div>
      )}

      {/* Vets Section */}
      {section === 'vets' && (
        <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
          {AGRIBUSINESS_VETS.map((vet) => (
            <div
              key={vet.id}
              className="bg-white rounded-3xl p-6 border border-neutral-200/90 shadow-sm hover:shadow-lg transition flex flex-col justify-between gap-5"
            >
              <div className="space-y-3.5">
                <div className="flex items-center justify-between">
                  <div className="flex items-center gap-3">
                    <div className="w-12 h-12 rounded-2xl bg-[#18181B] text-white font-display text-xl font-bold flex items-center justify-center">
                      {vet.name.split(' ').slice(1, 3).map((n) => n[0]).join('')}
                    </div>
                    <div>
                      <span className="inline-flex items-center gap-1 text-xs font-bold text-amber-600 bg-amber-50 px-2.5 py-0.5 rounded-full">
                        <Star className="w-3 h-3 fill-amber-500" />
                        {vet.rating}
                      </span>
                    </div>
                  </div>
                  <span className="inline-flex items-center gap-1 text-xs font-semibold text-emerald-700 bg-emerald-50 px-2.5 py-1 rounded-full">
                    <CheckCircle2 className="w-3.5 h-3.5" />
                    Disponible
                  </span>
                </div>

                <div>
                  <h3 className="font-display text-2xl font-bold uppercase tracking-tight">
                    {vet.name}
                  </h3>
                  <p className="text-xs text-neutral-600 leading-relaxed mt-1">{vet.specialty}</p>
                </div>

                <div className="bg-neutral-50 rounded-2xl p-3 space-y-1.5 text-xs text-neutral-600 border border-neutral-100">
                  <div className="flex items-center gap-1.5">
                    <MapPin className="w-3.5 h-3.5 text-[#E31B23] shrink-0" />
                    <span>{vet.region}</span>
                  </div>
                  <div className="font-medium text-[#18181B]">{vet.experience}</div>
                </div>
              </div>

              <button
                onClick={() => onNotify(`Cita/consulta solicitada con ${vet.name}.`)}
                className="w-full py-3 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white text-xs font-bold uppercase tracking-wider flex items-center justify-center gap-2 transition cursor-pointer shadow-md shadow-[#E31B23]/20"
              >
                <PhoneCall className="w-4 h-4" />
                <span>Agendar Visita / Consultar</span>
              </button>
            </div>
          ))}
        </div>
      )}

      {/* Sponsors Section */}
      {section === 'sponsors' && (
        <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-5">
          {SPONSORS.map((sp) => (
            <div
              key={sp.name}
              className="bg-white rounded-3xl p-6 border border-neutral-200/90 shadow-sm hover:shadow-lg hover:border-[#E31B23]/40 transition flex flex-col justify-between gap-4"
            >
              <div>
                <div className="flex items-center justify-between">
                  <span className="text-[10px] font-bold uppercase tracking-widest px-2.5 py-1 rounded-full bg-[#18181B] text-white">
                    Patrocinador {sp.badge}
                  </span>
                  <Award className="w-5 h-5 text-[#E31B23]" />
                </div>
                <h3 className="font-display text-2xl font-bold uppercase tracking-tight mt-4">
                  {sp.name}
                </h3>
                <p className="text-xs text-neutral-500 mt-1">{sp.category}</p>
              </div>
              <button
                onClick={() => onNotify(`Abriendo beneficios exclusivos de ${sp.name}.`)}
                className="w-full py-2.5 rounded-xl bg-neutral-100 hover:bg-[#E31B23] hover:text-white text-xs font-bold uppercase text-[#18181B] transition cursor-pointer"
              >
                Ver convenios →
              </button>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
