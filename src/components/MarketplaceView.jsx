import React, { useState } from 'react';
import { Search, Plus, MapPin, MessageSquare, Heart } from 'lucide-react';

export function MarketplaceView({ items, onOpenPublish, onNotify }) {
  const [category, setCategory] = useState('Todos');
  const [query, setQuery] = useState('');

  const categories = ['Todos', 'Ganado en Pie', 'Alimentos y Forrajes', 'Equipo Veterinario'];

  const filtered = items.filter((item) => {
    const matchCat = category === 'Todos' || item.category === category;
    const matchQuery =
      !query.trim() ||
      item.title.toLowerCase().includes(query.toLowerCase()) ||
      item.description.toLowerCase().includes(query.toLowerCase()) ||
      item.location.toLowerCase().includes(query.toLowerCase());
    return matchCat && matchQuery;
  });

  return (
    <div className="space-y-6">
      {/* Header & Search */}
      <div className="bg-white rounded-3xl p-5 border border-neutral-200/80 shadow-sm space-y-4">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
          <div>
            <h2 className="font-display text-3xl font-extrabold uppercase tracking-tight">
              Compra y Venta Agropecuaria
            </h2>
            <p className="text-xs text-neutral-500">
              Ganado en pie, alimentos balanceados, forrajes e insumos directos del productor
            </p>
          </div>
          <button
            onClick={() => onOpenPublish('offer')}
            className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white text-sm font-semibold transition shrink-0 cursor-pointer"
          >
            <Plus className="w-4 h-4" />
            <span>Oferta Producto</span>
          </button>
        </div>

        <div className="flex flex-col md:flex-row gap-3">
          <div className="relative flex-1">
            <Search className="w-4 h-4 text-neutral-400 absolute left-3.5 top-3" />
            <input
              type="text"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Buscar ganado, alimento, termo, estado..."
              className="w-full bg-neutral-100 rounded-xl pl-10 pr-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-[#E31B23]/30"
            />
          </div>

          <div className="flex flex-wrap gap-1.5">
            {categories.map((cat) => (
              <button
                key={cat}
                onClick={() => setCategory(cat)}
                className={`px-3.5 py-2 rounded-xl text-xs font-semibold transition cursor-pointer ${
                  category === cat
                    ? 'bg-[#1F1F1F] text-white'
                    : 'bg-neutral-100 text-neutral-700 hover:bg-neutral-200'
                }`}
              >
                {cat}
              </button>
            ))}
          </div>
        </div>
      </div>

      {/* Product Grid */}
      <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
        {filtered.map((item) => (
          <div
            key={item.id}
            className="bg-white rounded-3xl border border-neutral-200/80 shadow-sm overflow-hidden flex flex-col justify-between"
          >
            <div>
              <div className="relative h-52 bg-neutral-100 overflow-hidden">
                <img
                  src={item.image}
                  alt={item.title}
                  className="w-full h-full object-cover"
                />
                <span className="absolute top-3 left-3 px-3 py-1 rounded-full bg-black/75 backdrop-blur text-white text-[11px] font-semibold">
                  {item.category}
                </span>
                {/* Price Ribbon matching Slide 6 red bar */}
                <div className="absolute bottom-0 inset-x-0 bg-[#E31B23] text-white px-4 py-2 flex items-center justify-between">
                  <span className="font-display text-xl font-extrabold tracking-wide">
                    ${item.priceMXN.toLocaleString('es-MX', { minimumFractionDigits: 2 })} MXN
                  </span>
                  <span className="text-[11px] font-medium opacity-90">{item.unit}</span>
                </div>
              </div>

              <div className="p-5 space-y-2.5">
                <h3 className="font-display text-2xl font-bold uppercase tracking-tight leading-tight">
                  {item.title}
                </h3>
                <div className="flex items-center gap-1.5 text-xs text-neutral-500">
                  <MapPin className="w-3.5 h-3.5 text-[#E31B23]" />
                  <span>{item.seller} • {item.location}</span>
                </div>
                <p className="text-xs text-neutral-600 leading-relaxed">{item.description}</p>
              </div>
            </div>

            <div className="p-5 pt-0 flex items-center justify-between gap-3">
              <span className="inline-flex items-center gap-1.5 text-xs text-neutral-500 font-medium">
                <Heart className="w-4 h-4 text-neutral-400" />
                {item.likes} interesados
              </span>
              <button
                onClick={() =>
                  onNotify(`Mensaje enviado a ${item.seller} por "${item.title}".`)
                }
                className="inline-flex items-center gap-1.5 px-4 py-2.5 rounded-xl bg-[#1F1F1F] hover:bg-[#E31B23] text-white text-xs font-bold uppercase tracking-wider transition cursor-pointer"
              >
                <MessageSquare className="w-3.5 h-3.5" />
                <span>¡Contactar!</span>
              </button>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
