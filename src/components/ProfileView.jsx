import React, { useState } from 'react';
import { MapPin, Lock, Globe, Plus, Edit3, ShieldCheck, Award, Gavel, Sparkles } from 'lucide-react';

const VAULT_SPECIMENS = [
  { id: 'v1', name: 'Toro Semental ML-104', breed: 'Beefmaster', age: '30 meses', weight: '810 kg', status: 'Disponible', img: '/assets/cattle-genetics.jpg' },
  { id: 'v2', name: 'Vaquilla Registro ML-218', breed: 'Wagyu', age: '18 meses', weight: '490 kg', status: 'En Subasta', img: '/assets/hero-pasture.png' },
  { id: 'v3', name: 'Lote 20 Pajillas ML-09', breed: 'Beefmaster', age: 'Criopreservado', weight: '95% Motilidad', status: 'Disponible', img: '/assets/cattle-genetics.jpg' },
];

export function ProfileView({ profile, onToggleVault, onAddBreed, onOpenPublish }) {
  const [newBreed, setNewBreed] = useState('');
  const [addingBreed, setAddingBreed] = useState(false);
  const [selectedBreed, setSelectedBreed] = useState('Todas');

  const handleAddBreed = (e) => {
    e.preventDefault();
    if (!newBreed.trim()) return;
    onAddBreed(newBreed.trim());
    setNewBreed('');
    setAddingBreed(false);
  };

  const filteredVault =
    selectedBreed === 'Todas'
      ? VAULT_SPECIMENS
      : VAULT_SPECIMENS.filter((s) => s.breed.toLowerCase() === selectedBreed.toLowerCase());

  return (
    <div className="max-w-5xl mx-auto space-y-6">
      {/* Cover & Avatar Header */}
      <div className="bg-white rounded-3xl border border-neutral-200/80 shadow-sm overflow-hidden">
        <div className="relative h-44 sm:h-56 bg-[#18181B] overflow-hidden">
          <img
            src="/assets/hero-pasture.png"
            alt="Portada del Rancho"
            className="w-full h-full object-cover object-top scale-105 opacity-80"
          />
          <div className="absolute inset-0 bg-gradient-to-t from-black/75 via-black/20 to-transparent" />
          <div className="absolute top-4 left-4 right-4 flex items-center justify-between">
            <button
              onClick={() => onOpenPublish('post')}
              className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white text-xs font-bold shadow-lg cursor-pointer"
            >
              <Plus className="w-4 h-4" />
              <span>Publicar</span>
            </button>
            <span className="px-3 py-1 rounded-full bg-black/60 backdrop-blur text-white text-[11px] font-semibold">
              {profile.ranchName}
            </span>
          </div>
        </div>

        <div className="px-5 sm:px-7 pb-6 relative">
          <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 -mt-12 mb-4">
            <div className="flex flex-col sm:flex-row sm:items-end gap-4">
              <div className="w-24 h-24 rounded-full border-4 border-white bg-[#18181B] overflow-hidden shadow-xl shrink-0">
                <img
                  src="/assets/cattle-genetics.jpg"
                  alt={profile.name}
                  className="w-full h-full object-cover"
                />
              </div>
              <div className="sm:pt-12">
                <div className="flex items-center gap-2">
                  <h2 className="font-display text-3xl sm:text-4xl font-extrabold uppercase tracking-tight">
                    {profile.name}
                  </h2>
                  <ShieldCheck className="w-5 h-5 text-[#E31B23]" title="Ganadero Verificado" />
                </div>
                <p className="text-sm font-medium text-neutral-700">
                  {profile.role} • {profile.ranchName}
                </p>
                <p className="text-xs text-neutral-500 flex items-center gap-1 mt-0.5">
                  <MapPin className="w-3.5 h-3.5 text-[#E31B23]" />
                  {profile.location}
                </p>
              </div>
            </div>

            <button
              onClick={() => setAddingBreed((v) => !v)}
              className="inline-flex items-center justify-center gap-1.5 px-4 py-2.5 rounded-xl border border-neutral-300 hover:border-[#18181B] text-xs font-semibold transition w-full sm:w-auto cursor-pointer"
            >
              <Edit3 className="w-3.5 h-3.5" />
              <span>Editar Perfil / Razas</span>
            </button>
          </div>

          <p className="text-sm text-neutral-600 leading-relaxed max-w-2xl">{profile.bio}</p>

          {/* Stats & Public Vault Toggle */}
          <div className="mt-6 pt-5 border-t border-neutral-100 flex flex-col lg:flex-row lg:items-center justify-between gap-4">
            <div className="grid grid-cols-3 gap-2.5 sm:gap-4">
              <div className="bg-neutral-50 rounded-2xl px-3.5 py-2.5 border border-neutral-100">
                <div className="font-display text-2xl sm:text-3xl font-extrabold text-[#18181B] tabular-nums">
                  {profile.stats.cabezas}
                </div>
                <div className="text-[10px] sm:text-[11px] text-neutral-500 uppercase font-semibold">
                  Cabezas en Baúl
                </div>
              </div>
              <div className="bg-neutral-50 rounded-2xl px-3.5 py-2.5 border border-neutral-100">
                <div className="font-display text-2xl sm:text-3xl font-extrabold text-[#E31B23] tabular-nums">
                  {profile.stats.seguidores.toLocaleString('es-MX')}
                </div>
                <div className="text-[10px] sm:text-[11px] text-neutral-500 uppercase font-semibold">
                  Seguidores
                </div>
              </div>
              <div className="bg-neutral-50 rounded-2xl px-3.5 py-2.5 border border-neutral-100">
                <div className="font-display text-2xl sm:text-3xl font-extrabold text-[#18181B] tabular-nums">
                  {profile.stats.operaciones}
                </div>
                <div className="text-[10px] sm:text-[11px] text-neutral-500 uppercase font-semibold">
                  Tratos Cerrados
                </div>
              </div>
            </div>

            <button
              onClick={onToggleVault}
              className="inline-flex items-center justify-between sm:justify-start gap-3 px-4 py-3 rounded-2xl bg-neutral-100 hover:bg-neutral-200/70 transition cursor-pointer w-full lg:w-auto"
            >
              <span className="text-xs font-semibold text-[#18181B] flex items-center gap-1.5">
                {profile.showVaultPublic ? (
                  <>
                    <Globe className="w-4 h-4 text-[#E31B23]" />
                    Mostrar baúl al público
                  </>
                ) : (
                  <>
                    <Lock className="w-4 h-4 text-neutral-500" />
                    Baúl privado
                  </>
                )}
              </span>
              <div
                className={`w-10 h-5 rounded-full p-0.5 transition-colors flex items-center shrink-0 ${
                  profile.showVaultPublic ? 'bg-[#E31B23] justify-end' : 'bg-neutral-400 justify-start'
                }`}
              >
                <div className="w-4 h-4 rounded-full bg-white shadow" />
              </div>
            </button>
          </div>
        </div>
      </div>

      {/* Razas en Pertenencia */}
      <div className="bg-white rounded-3xl p-5 sm:p-6 border border-neutral-200/80 shadow-sm space-y-5">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
          <div>
            <h3 className="font-display text-2xl font-bold uppercase tracking-tight">
              Razas en Pertenencia
            </h3>
            <p className="text-xs text-neutral-500">
              Toca una raza para filtrar tu baúl genético
            </p>
          </div>
          <div className="flex items-center gap-3">
            {selectedBreed !== 'Todas' && (
              <button
                onClick={() => setSelectedBreed('Todas')}
                className="text-xs font-semibold text-neutral-500 hover:text-[#18181B] cursor-pointer"
              >
                Ver todas
              </button>
            )}
            <button
              onClick={() => setAddingBreed((v) => !v)}
              className="text-xs font-bold text-[#E31B23] hover:underline cursor-pointer"
            >
              + Agregar Raza
            </button>
          </div>
        </div>

        {addingBreed && (
          <form onSubmit={handleAddBreed} className="flex gap-2">
            <input
              type="text"
              value={newBreed}
              onChange={(e) => setNewBreed(e.target.value)}
              placeholder="Ej. Nelore, Simmental, Angus..."
              className="flex-1 bg-neutral-100 rounded-xl px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-[#E31B23]/30"
              required
            />
            <button
              type="submit"
              className="px-5 py-2.5 rounded-xl bg-[#E31B23] text-white text-xs font-bold uppercase cursor-pointer"
            >
              Guardar
            </button>
          </form>
        )}

        <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-5 gap-3 sm:gap-4">
          {profile.breeds.map((breed) => {
            const active = selectedBreed === breed.name;
            return (
              <button
                key={breed.name}
                onClick={() => setSelectedBreed(active ? 'Todas' : breed.name)}
                className={`rounded-2xl p-4 border flex flex-col items-center text-center gap-2.5 transition cursor-pointer ${
                  active
                    ? 'bg-[#18181B] text-white border-[#18181B] shadow-md'
                    : 'bg-neutral-50 border-neutral-100 hover:border-[#E31B23]/40'
                }`}
              >
                <div className="w-16 h-16 rounded-full overflow-hidden border-2 border-[#E31B23]/50 shadow-sm">
                  <img
                    src={breed.image}
                    alt={breed.name}
                    className="w-full h-full object-cover"
                  />
                </div>
                <div>
                  <div className="text-sm font-bold">{breed.name}</div>
                  <div className={`text-[11px] ${active ? 'text-neutral-300' : 'text-neutral-500'}`}>
                    {breed.count} ejemplares
                  </div>
                </div>
              </button>
            );
          })}
        </div>
      </div>

      {/* Baúl Digital del Rancho */}
      <div className="bg-white rounded-3xl p-5 sm:p-6 border border-neutral-200/80 shadow-sm space-y-4">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <Award className="w-5 h-5 text-[#E31B23]" />
            <h3 className="font-display text-2xl font-bold uppercase tracking-tight">
              Baúl Digital del Rancho
            </h3>
          </div>
          <span
            className={`text-[11px] font-bold uppercase px-2.5 py-1 rounded-full ${
              profile.showVaultPublic
                ? 'bg-emerald-50 text-emerald-700'
                : 'bg-neutral-100 text-neutral-600'
            }`}
          >
            {profile.showVaultPublic ? 'Visible al público' : 'Solo visible para ti'}
          </span>
        </div>

        <div className="grid sm:grid-cols-3 gap-4">
          {filteredVault.map((item) => (
            <div
              key={item.id}
              className="rounded-2xl border border-neutral-200/80 overflow-hidden bg-neutral-50 flex flex-col justify-between"
            >
              <div className="relative h-32">
                <img src={item.img} alt={item.name} className="w-full h-full object-cover" />
                <span className="absolute top-2.5 left-2.5 text-[10px] font-bold uppercase px-2.5 py-1 rounded-full bg-black/75 text-white">
                  {item.breed}
                </span>
                <span className="absolute top-2.5 right-2.5 text-[10px] font-bold uppercase px-2.5 py-1 rounded-full bg-[#E31B23] text-white">
                  {item.status}
                </span>
              </div>
              <div className="p-4 space-y-2">
                <div className="font-bold text-sm text-[#18181B]">{item.name}</div>
                <div className="text-xs text-neutral-500">
                  {item.age} • {item.weight}
                </div>
                <button
                  onClick={() => onOpenPublish('offer')}
                  className="w-full mt-2 py-2 rounded-xl bg-[#18181B] hover:bg-[#E31B23] text-white text-xs font-bold uppercase tracking-wider flex items-center justify-center gap-1.5 transition cursor-pointer"
                >
                  <Gavel className="w-3.5 h-3.5" />
                  <span>Ofertar / Subastar</span>
                </button>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
