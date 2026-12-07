import React, { useState, useEffect } from 'react';
import { Gavel, Clock, Bell, BellRing, TrendingUp, X, CheckCircle2, MapPin } from 'lucide-react';
import { EXCHANGE_RATES } from '../data/mockData';

function formatTime(totalSeconds) {
  const h = Math.floor(totalSeconds / 3600);
  const m = Math.floor((totalSeconds % 3600) / 60);
  const s = totalSeconds % 60;
  return `${String(h).padStart(2, '0')}h ${String(m).padStart(2, '0')}m ${String(s).padStart(2, '0')}s`;
}

function formatPrice(mxn, currency) {
  if (currency === 'USD') {
    return `$${(mxn / EXCHANGE_RATES.USD_MXN).toLocaleString('en-US', { maximumFractionDigits: 2 })} USD`;
  }
  if (currency === 'GTQ') {
    return `Q${(mxn * EXCHANGE_RATES.MXN_GTQ).toLocaleString('en-US', { maximumFractionDigits: 2 })} GTQ`;
  }
  return `$${mxn.toLocaleString('es-MX', { minimumFractionDigits: 2 })} MXN`;
}

export function AuctionsView({
  auctions,
  upcomingAuctions,
  onPlaceBid,
  onToggleSubscribe,
}) {
  const [subTab, setSubTab] = useState('live');
  const [currency, setCurrency] = useState('MXN');
  const [selectedLot, setSelectedLot] = useState(null);
  const [customBid, setCustomBid] = useState('');
  const [tick, setTick] = useState(0);

  useEffect(() => {
    const timer = setInterval(() => setTick((t) => t + 1), 1000);
    return () => clearInterval(timer);
  }, []);

  const handleCustomBidSubmit = (e) => {
    e.preventDefault();
    if (!selectedLot) return;
    const val = Number(customBid);
    const minValid = selectedLot.currentBidMXN + selectedLot.minIncrementMXN;
    if (isNaN(val) || val < minValid) return;
    onPlaceBid(selectedLot.id, val);
    setSelectedLot(null);
    setCustomBid('');
  };

  return (
    <div className="space-y-6">
      {/* Sub-navigation & Currency Switcher */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
        <div className="grid grid-cols-2 sm:inline-flex p-1 rounded-2xl bg-neutral-200/80 w-full sm:w-auto">
          <button
            onClick={() => setSubTab('live')}
            className={`px-3 sm:px-4 py-2.5 sm:py-2 rounded-xl text-xs sm:text-sm font-semibold transition cursor-pointer flex items-center justify-center gap-2 ${
              subTab === 'live'
                ? 'bg-[#E31B23] text-white shadow-sm'
                : 'text-neutral-700 hover:text-[#1F1F1F]'
            }`}
          >
            <span className="w-2 h-2 rounded-full bg-white animate-pulse shrink-0" />
            <span className="truncate">En Vivo ({auctions.length})</span>
          </button>
          <button
            onClick={() => setSubTab('upcoming')}
            className={`px-3 sm:px-4 py-2.5 sm:py-2 rounded-xl text-xs sm:text-sm font-semibold transition cursor-pointer truncate ${
              subTab === 'upcoming'
                ? 'bg-[#1F1F1F] text-white shadow-sm'
                : 'text-neutral-700 hover:text-[#1F1F1F]'
            }`}
          >
            Próximas ({upcomingAuctions.length})
          </button>
        </div>

        <div className="flex items-center justify-between sm:justify-start gap-2 bg-white px-3 py-1.5 rounded-xl border border-neutral-200 text-xs">
          <span className="text-neutral-500 font-medium">Moneda:</span>
          {['MXN', 'USD', 'GTQ'].map((c) => (
            <button
              key={c}
              onClick={() => setCurrency(c)}
              className={`px-2.5 py-1 rounded-lg font-bold transition cursor-pointer ${
                currency === c
                  ? 'bg-[#1F1F1F] text-white'
                  : 'text-neutral-600 hover:bg-neutral-100'
              }`}
            >
              {c}
            </button>
          ))}
        </div>
      </div>

      {/* Exchange Rate Banner matching Slide 7 */}
      <div className="bg-[#1F1F1F] text-white rounded-3xl p-5 sm:p-6 flex flex-col md:flex-row md:items-center justify-between gap-4">
        <div>
          <div className="flex items-center gap-2 text-xs font-bold uppercase tracking-widest text-[#E31B23]">
            <Gavel className="w-4 h-4" />
            Evento Activo • Subasta Genética Tropical
          </div>
          <h2 className="font-display text-3xl font-extrabold uppercase tracking-tight mt-1">
            Lotes Certificados de Alta Genética
          </h2>
          <p className="text-xs text-neutral-400 mt-1">
            Tipo de cambio de referencia Banxico: $1 USD = ${EXCHANGE_RATES.USD_MXN} MXN • Q{EXCHANGE_RATES.USD_GTQ} GTQ
          </p>
        </div>
        <div className="flex items-center gap-3 bg-white/10 px-4 py-3 rounded-2xl border border-white/10 shrink-0">
          <Clock className="w-5 h-5 text-[#E31B23]" />
          <div>
            <div className="text-[11px] text-neutral-400 uppercase font-semibold">Cierre de jornada</div>
            <div className="font-display text-xl font-bold tracking-wider">7:00 PM Hora México</div>
          </div>
        </div>
      </div>

      {subTab === 'live' ? (
        <div className="grid md:grid-cols-2 gap-6">
          {auctions.map((lot) => {
            const nextBid = lot.currentBidMXN + lot.minIncrementMXN;
            const remaining = Math.max(0, lot.endsInSeconds - tick);

            return (
              <div
                key={lot.id}
                className="bg-white rounded-3xl border border-neutral-200/80 shadow-sm overflow-hidden flex flex-col justify-between"
              >
                <div>
                  <div className="relative h-56 bg-neutral-100 overflow-hidden">
                    <img
                      src={lot.image}
                      alt={lot.title}
                      className="w-full h-full object-cover"
                    />
                    <div className="absolute top-3 left-3 flex items-center gap-2">
                      <span className="px-3 py-1 rounded-full bg-[#E31B23] text-white text-xs font-bold uppercase tracking-wider shadow">
                        {lot.code}
                      </span>
                      <span className="px-3 py-1 rounded-full bg-black/70 backdrop-blur text-white text-xs font-medium">
                        {lot.breed}
                      </span>
                    </div>
                    <div className="absolute bottom-3 right-3 px-3 py-1 rounded-full bg-black/80 backdrop-blur text-white text-xs font-semibold flex items-center gap-1.5 tabular-nums">
                      <Clock className="w-3.5 h-3.5 text-[#E31B23]" />
                      <span>{formatTime(remaining)}</span>
                    </div>
                  </div>

                  <div className="p-5 space-y-3">
                    <div className="flex items-start justify-between gap-2">
                      <div>
                        <h3 className="font-display text-2xl font-bold uppercase tracking-tight text-[#1F1F1F]">
                          {lot.title}
                        </h3>
                        <p className="text-xs text-neutral-500 flex items-center gap-1 mt-0.5">
                          <MapPin className="w-3 h-3 text-[#E31B23]" />
                          {lot.ranch} • {lot.location}
                        </p>
                      </div>
                      <span className="text-xs font-semibold px-2.5 py-1 rounded-lg bg-neutral-100 text-neutral-700 shrink-0">
                        {lot.bidsCount} pujas
                      </span>
                    </div>

                    <p className="text-xs text-neutral-600 leading-relaxed">{lot.packageInfo}</p>

                    <div className="bg-neutral-50 rounded-2xl p-3.5 flex items-center justify-between border border-neutral-100">
                      <div>
                        <div className="text-[11px] font-semibold uppercase text-neutral-400">
                          Oferta Actual
                        </div>
                        <div className="font-display text-2xl font-extrabold text-[#E31B23] tabular-nums">
                          {formatPrice(lot.currentBidMXN, currency)}
                        </div>
                        <div className="text-[11px] text-neutral-500 tabular-nums">
                          ≈ ${(lot.currentBidMXN / EXCHANGE_RATES.USD_MXN).toFixed(0)} USD • Q{(lot.currentBidMXN * EXCHANGE_RATES.MXN_GTQ).toFixed(0)} GTQ
                        </div>
                      </div>
                      <div className="text-right">
                        <div className="text-[11px] font-semibold uppercase text-neutral-400">
                          Incremento mín.
                        </div>
                        <div className="text-sm font-bold text-[#1F1F1F]">
                          +{formatPrice(lot.minIncrementMXN, currency)}
                        </div>
                      </div>
                    </div>
                  </div>
                </div>

                <div className="p-5 pt-0 grid grid-cols-1 sm:grid-cols-2 gap-2.5 sm:gap-3">
                  <button
                    onClick={() => onPlaceBid(lot.id, nextBid)}
                    className="py-3 px-4 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white text-sm font-bold transition shadow-md shadow-[#E31B23]/20 cursor-pointer"
                  >
                    Ofrecer {formatPrice(nextBid, 'MXN')}
                  </button>
                  <button
                    onClick={() => {
                      setSelectedLot(lot);
                      setCustomBid(String(nextBid + lot.minIncrementMXN));
                    }}
                    className="py-3 px-4 rounded-xl border border-neutral-300 hover:border-[#1F1F1F] text-[#1F1F1F] text-sm font-semibold transition cursor-pointer"
                  >
                    Haz una oferta / Detalle
                  </button>
                </div>
              </div>
            );
          })}
        </div>
      ) : (
        <div className="grid sm:grid-cols-2 gap-4">
          {upcomingAuctions.map((up) => (
            <div
              key={up.id}
              className="bg-white rounded-3xl p-6 border border-neutral-200/80 shadow-sm flex flex-col justify-between gap-4"
            >
              <div className="space-y-2">
                <div className="flex items-center justify-between">
                  <span className="text-xs font-bold uppercase tracking-wider text-[#E31B23]">
                    {up.date}
                  </span>
                  <span className="text-xs px-2.5 py-1 rounded-full bg-neutral-100 text-neutral-700 font-medium">
                    {up.lots} Lotes
                  </span>
                </div>
                <h3 className="font-display text-2xl font-bold uppercase tracking-tight">
                  {up.title}
                </h3>
                <p className="text-xs text-neutral-500">Organiza: {up.organizer}</p>
                <div className="flex flex-wrap gap-1.5 pt-2">
                  {up.breeds.map((b) => (
                    <span
                      key={b}
                      className="text-[11px] px-2.5 py-0.5 rounded-full bg-neutral-100 text-neutral-700 font-medium"
                    >
                      {b}
                    </span>
                  ))}
                </div>
              </div>

              <button
                onClick={() => onToggleSubscribe(up.id)}
                className={`w-full py-3 rounded-xl text-xs font-bold uppercase tracking-wider flex items-center justify-center gap-2 transition cursor-pointer ${
                  up.subscribed
                    ? 'bg-emerald-50 text-emerald-700 border border-emerald-200'
                    : 'bg-[#1F1F1F] hover:bg-[#E31B23] text-white'
                }`}
              >
                {up.subscribed ? (
                  <>
                    <BellRing className="w-4 h-4" />
                    <span>Notificación Activada</span>
                  </>
                ) : (
                  <>
                    <Bell className="w-4 h-4" />
                    <span>Recibir notificaciones de esta subasta</span>
                  </>
                )}
              </button>
            </div>
          ))}
        </div>
      )}

      {/* Lot Detail & Custom Bid Modal */}
      {selectedLot && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 backdrop-blur-sm p-4">
          <div className="bg-white rounded-3xl max-w-lg w-full overflow-hidden shadow-2xl">
            <div className="relative h-48">
              <img
                src={selectedLot.image}
                alt={selectedLot.title}
                className="w-full h-full object-cover"
              />
              <button
                onClick={() => setSelectedLot(null)}
                className="absolute top-3 right-3 p-2 rounded-full bg-black/60 text-white hover:bg-black cursor-pointer"
              >
                <X className="w-4 h-4" />
              </button>
              <span className="absolute bottom-3 left-4 px-3 py-1 rounded-full bg-[#E31B23] text-white text-xs font-bold">
                {selectedLot.code} • {selectedLot.breed}
              </span>
            </div>

            <div className="p-6 space-y-4">
              <div>
                <h3 className="font-display text-3xl font-bold uppercase">{selectedLot.title}</h3>
                <p className="text-xs text-neutral-500">{selectedLot.packageInfo}</p>
              </div>

              <div className="grid grid-cols-2 gap-2.5 bg-neutral-50 p-3.5 rounded-2xl border border-neutral-100">
                {Object.entries(selectedLot.specs).map(([k, v]) => (
                  <div key={k}>
                    <div className="text-[10px] uppercase font-bold text-neutral-400">{k}</div>
                    <div className="text-xs font-semibold text-[#1F1F1F]">{v}</div>
                  </div>
                ))}
              </div>

              <div>
                <div className="text-xs font-bold uppercase text-neutral-500 mb-2 flex items-center gap-1.5">
                  <TrendingUp className="w-3.5 h-3.5 text-[#E31B23]" />
                  Historial de Pujas Recientes
                </div>
                <div className="space-y-1.5 max-h-28 overflow-y-auto">
                  {selectedLot.bidHistory.map((b, idx) => (
                    <div
                      key={idx}
                      className="flex items-center justify-between text-xs bg-neutral-50 px-3 py-2 rounded-xl"
                    >
                      <span className="font-medium text-[#1F1F1F] flex items-center gap-1.5">
                        <CheckCircle2 className="w-3.5 h-3.5 text-emerald-600" />
                        {b.user}
                      </span>
                      <span className="font-bold text-[#E31B23]">
                        {formatPrice(b.amount, 'MXN')}
                      </span>
                    </div>
                  ))}
                </div>
              </div>

              <form onSubmit={handleCustomBidSubmit} className="space-y-3 pt-2 border-t border-neutral-100">
                <label className="block text-xs font-semibold text-neutral-700">
                  Tu oferta personalizada (Mínimo{' '}
                  {formatPrice(selectedLot.currentBidMXN + selectedLot.minIncrementMXN, 'MXN')}):
                </label>
                <div className="flex gap-2">
                  <input
                    type="number"
                    min={selectedLot.currentBidMXN + selectedLot.minIncrementMXN}
                    step={selectedLot.minIncrementMXN}
                    value={customBid}
                    onChange={(e) => setCustomBid(e.target.value)}
                    className="flex-1 border border-neutral-300 rounded-xl px-4 py-2.5 text-sm font-bold focus:outline-none focus:border-[#E31B23]"
                    required
                  />
                  <button
                    type="submit"
                    className="px-6 py-2.5 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white text-sm font-bold transition cursor-pointer"
                  >
                    Confirmar Puja
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
