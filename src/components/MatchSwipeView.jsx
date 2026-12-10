import React, { useState, useRef, useEffect, useMemo } from 'react';
import {
  X,
  Heart,
  RotateCcw,
  Sparkles,
  MessageCircle,
  Dna,
  CheckCircle2,
  Layers,
  FileText,
  Trash2,
} from 'lucide-react';
import { SEMEN_CATALOG_BUBBLES, SEMEN_PRODUCTS } from '../data/semenCatalogs';

const SWIPE_THRESHOLD = 60;
const VELOCITY_THRESHOLD = 0.35; // px/ms for quick flicks on mobile
const STORAGE_KEY = 'at_semen_swipes_v1';

export function MatchSwipeView({ onNotify }) {
  const [activeBubbleId, setActiveBubbleId] = useState('dos-senores-col');
  const [swipedIds, setSwipedIds] = useState(() => {
    try {
      const saved = localStorage.getItem(STORAGE_KEY);
      return saved ? JSON.parse(saved) : {};
    } catch {
      return {};
    }
  }); // { [productId]: 'like' | 'nope' }
  const [history, setHistory] = useState([]); // [{ id, direction }]
  const [dragOffset, setDragOffset] = useState({ x: 0, y: 0 });
  const [isDragging, setIsDragging] = useState(false);
  const [flyDirection, setFlyDirection] = useState(null); // 'left' | 'right' | null
  const [lastMatch, setLastMatch] = useState(null);

  useEffect(() => {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(swipedIds));
    } catch {
      // ignore storage errors
    }
  }, [swipedIds]);

  const openVictoriaWhatsApp = (items) => {
    if (!items || items.length === 0) return;
    const msg =
      items.length === 1
        ? `Hola Victoria, me interesa el semental ${items[0].name} (${items[0].breed}) del catálogo ${items[0].catalogName} - ${items[0].priceCov || items[0].priceSx || 'Consultar'}. ¿Me puedes dar información para negociar?`
        : `Hola Victoria, me interesan estos sementales en Animal Trader:\n${items
            .map((p) => `• ${p.name} (${p.breed} - ${p.priceCov || p.priceSx || 'Consultar'})`)
            .join('\n')}\n¿Me ayudas a abrir negociación?`;
    window.open(`https://wa.me/?text=${encodeURIComponent(msg)}`, '_blank', 'noopener,noreferrer');
    onNotify?.(`Victoria abrió WhatsApp para negociar ${items.length === 1 ? items[0].name : `${items.length} lotes`}.`);
  };

  const dragStartRef = useRef({ x: 0, y: 0, time: 0 });
  const latestOffsetRef = useRef({ x: 0, y: 0 });
  const isPointerDownRef = useRef(false);

  const activeBubble = useMemo(
    () => SEMEN_CATALOG_BUBBLES.find((b) => b.id === activeBubbleId) || SEMEN_CATALOG_BUBBLES[0],
    [activeBubbleId]
  );

  const filteredProducts = useMemo(() => {
    return SEMEN_PRODUCTS.filter((item) => {
      if (activeBubbleId === 'all') return true;
      if (activeBubbleId === 'dos-senores-col') return item.catalogId === 'dos-senores-col';
      if (activeBubbleId === 'dos-senores-2') return item.catalogId === 'dos-senores-2';
      if (activeBubbleId === 'brahman-rojo') return item.breed === 'Brahman Rojo';
      if (activeBubbleId === 'brahman-negro') return item.breed === 'Brahman Negro';
      if (activeBubbleId === 'gyr-guzerat') return item.breed === 'Gyr' || item.breed === 'Guzerat';
      return true;
    });
  }, [activeBubbleId]);

  const remainingCards = useMemo(
    () => filteredProducts.filter((item) => !swipedIds[item.id]),
    [filteredProducts, swipedIds]
  );

  const likedItems = useMemo(
    () => SEMEN_PRODUCTS.filter((item) => swipedIds[item.id] === 'like'),
    [swipedIds]
  );

  const passedCount = useMemo(
    () => Object.values(swipedIds).filter((v) => v === 'nope').length,
    [swipedIds]
  );

  const topCard = remainingCards[0] || null;
  const visibleStack = remainingCards.slice(0, 3);

  const commitSwipe = (direction) => {
    if (!topCard || flyDirection) return;
    setFlyDirection(direction);

    setTimeout(() => {
      const cardId = topCard.id;
      const decision = direction === 'right' ? 'like' : 'nope';

      setSwipedIds((prev) => ({ ...prev, [cardId]: decision }));
      setHistory((prev) => [...prev, { id: cardId, direction: decision }]);
      latestOffsetRef.current = { x: 0, y: 0 };
      setDragOffset({ x: 0, y: 0 });
      setFlyDirection(null);

      if (decision === 'like') {
        setLastMatch(topCard);
        onNotify?.(`¡Me interesa! ${topCard.name} guardado para negociar con Victoria.`);
      }
    }, 260);
  };

  const handleUndo = () => {
    if (history.length === 0 || flyDirection) return;
    const last = history[history.length - 1];
    setHistory((prev) => prev.slice(0, -1));
    setSwipedIds((prev) => {
      const next = { ...prev };
      delete next[last.id];
      return next;
    });
    setLastMatch(null);
  };

  const handleResetCurrentCatalog = () => {
    setSwipedIds((prev) => {
      const next = { ...prev };
      filteredProducts.forEach((p) => {
        delete next[p.id];
      });
      return next;
    });
    setHistory((prev) => prev.filter((h) => !filteredProducts.some((p) => p.id === h.id)));
  };

  const handleRemoveLike = (id) => {
    setSwipedIds((prev) => {
      const next = { ...prev };
      delete next[id];
      return next;
    });
    setHistory((prev) => prev.filter((h) => h.id !== id));
  };

  // Pointer drag handlers (mouse + touch)
  const handlePointerDown = (e) => {
    if (flyDirection || !topCard) return;
    isPointerDownRef.current = true;
    setIsDragging(true);
    dragStartRef.current = { x: e.clientX, y: e.clientY, time: performance.now() };
    latestOffsetRef.current = { x: 0, y: 0 };
    try {
      e.currentTarget.setPointerCapture?.(e.pointerId);
    } catch {
      // ignore on browsers that disallow capture
    }
  };

  const handlePointerMove = (e) => {
    if (!isPointerDownRef.current) return;
    const dx = e.clientX - dragStartRef.current.x;
    const dy = (e.clientY - dragStartRef.current.y) * 0.22;
    latestOffsetRef.current = { x: dx, y: dy };
    setDragOffset({ x: dx, y: dy });
  };

  const finishDrag = () => {
    if (!isPointerDownRef.current) return;
    isPointerDownRef.current = false;
    setIsDragging(false);

    const { x } = latestOffsetRef.current;
    const elapsed = Math.max(performance.now() - dragStartRef.current.time, 1);
    const velocity = Math.abs(x) / elapsed;
    const isQuickFlick = velocity >= VELOCITY_THRESHOLD && Math.abs(x) >= 28;

    if (x > SWIPE_THRESHOLD || (isQuickFlick && x > 0)) {
      commitSwipe('right');
    } else if (x < -SWIPE_THRESHOLD || (isQuickFlick && x < 0)) {
      commitSwipe('left');
    } else {
      latestOffsetRef.current = { x: 0, y: 0 };
      setDragOffset({ x: 0, y: 0 });
    }
  };

  const handlePointerUp = () => finishDrag();

  // Keyboard support (ArrowLeft / ArrowRight)
  useEffect(() => {
    const onKeyDown = (e) => {
      if (e.target.tagName === 'INPUT' || e.target.tagName === 'TEXTAREA') return;
      if (e.key === 'ArrowRight') {
        e.preventDefault();
        commitSwipe('right');
      } else if (e.key === 'ArrowLeft') {
        e.preventDefault();
        commitSwipe('left');
      }
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  });

  const likeOpacity = Math.min(Math.max(dragOffset.x / SWIPE_THRESHOLD, 0), 1);
  const nopeOpacity = Math.min(Math.max(-dragOffset.x / SWIPE_THRESHOLD, 0), 1);

  const getTopCardTransform = () => {
    if (flyDirection === 'right') {
      return 'translate3d(680px, -40px, 0) rotate(24deg)';
    }
    if (flyDirection === 'left') {
      return 'translate3d(-680px, -40px, 0) rotate(-24deg)';
    }
    const rotate = dragOffset.x * 0.06;
    return `translate3d(${dragOffset.x}px, ${dragOffset.y}px, 0) rotate(${rotate}deg)`;
  };

  return (
    <div className="space-y-6 overflow-x-clip">
      {/* ==================== CIRCULAR CATALOG BUBBLES ==================== */}
      <div className="bg-white rounded-3xl p-4 sm:p-5 border border-neutral-200/80 shadow-sm space-y-4">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
          <div>
            <div className="inline-flex items-center gap-1.5 text-[11px] font-bold uppercase tracking-wider text-[#E31B23]">
              <Layers className="w-3.5 h-3.5" />
              <span>Catálogo de Genética &amp; Semen</span>
            </div>
            <h2 className="font-display text-2xl sm:text-3xl font-extrabold uppercase tracking-tight text-[#1F1F1F]">
              Desliza y elige tus sementales
            </h2>
          </div>

          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-neutral-100 border border-neutral-200 text-[11px] font-semibold text-neutral-700 self-start sm:self-auto max-w-full">
            <FileText className="w-3.5 h-3.5 text-[#E31B23] shrink-0" />
            <span className="truncate">{activeBubble.catalogFile}</span>
          </div>
        </div>

        {/* Burbujitas circulares (estilo Stories / etiquetas redondas) */}
        <div className="flex items-start gap-4 sm:gap-5 overflow-x-auto pb-2 pt-1 -mx-1 px-1">
          {SEMEN_CATALOG_BUBBLES.map((bubble) => {
            const isActive = activeBubbleId === bubble.id;
            return (
              <button
                key={bubble.id}
                onClick={() => {
                  setActiveBubbleId(bubble.id);
                  setDragOffset({ x: 0, y: 0 });
                }}
                className="group flex flex-col items-center gap-1.5 shrink-0 cursor-pointer focus:outline-none"
                title={bubble.catalogFile}
              >
                <div
                  className={`p-[3px] rounded-full transition-all duration-200 ${
                    isActive
                      ? `bg-gradient-to-tr ${bubble.accent} scale-105 shadow-md`
                      : 'bg-neutral-200 group-hover:bg-neutral-300'
                  }`}
                >
                  <div className="w-16 h-16 sm:w-[74px] sm:h-[74px] rounded-full bg-white p-[2.5px] overflow-hidden">
                    <img
                      src={bubble.thumb}
                      alt={bubble.label}
                      className="w-full h-full object-cover rounded-full"
                    />
                  </div>
                </div>
                <span
                  className={`text-xs font-bold leading-tight text-center max-w-[88px] truncate ${
                    isActive ? 'text-[#E31B23]' : 'text-neutral-700 group-hover:text-black'
                  }`}
                >
                  {bubble.label}
                </span>
                <span className="text-[10px] font-medium text-neutral-400 -mt-1">
                  {bubble.sublabel}
                </span>
              </button>
            );
          })}
        </div>
      </div>

      {/* ==================== MAIN SWIPE STAGE + MATCHES PANEL ==================== */}
      <div className="grid lg:grid-cols-12 gap-6 items-start">
        {/* LEFT / CENTER: TINDER SWIPE DECK */}
        <div className="lg:col-span-7 flex flex-col items-center">
          {/* Progress indicator */}
          <div className="w-full max-w-[420px] flex items-center justify-between text-xs text-neutral-500 font-medium mb-3 px-1">
            <span>
              Mostrando <strong className="text-[#1F1F1F]">{remainingCards.length}</strong> de{' '}
              {filteredProducts.length} lotes
            </span>
            <span className="hidden sm:inline text-[11px] text-neutral-400">
              Arrastra ← No me gusta · → Me interesa
            </span>
          </div>

          {/* Card Stack Container */}
          <div className="relative w-full max-w-[420px] h-[535px] sm:h-[560px] select-none touch-none overscroll-none">
            {visibleStack.length === 0 ? (
              <div className="w-full h-full rounded-3xl bg-white border border-neutral-200 shadow-sm flex flex-col items-center justify-center text-center p-8 space-y-4">
                <div className="w-16 h-16 rounded-full bg-[#E31B23]/10 text-[#E31B23] flex items-center justify-center">
                  <Sparkles className="w-8 h-8" />
                </div>
                <div className="space-y-1.5">
                  <h3 className="font-display text-2xl font-extrabold uppercase text-[#1F1F1F]">
                    ¡Terminaste este catálogo!
                  </h3>
                  <p className="text-sm text-neutral-500 max-w-xs">
                    Revisaste todos los sementales de <strong>{activeBubble.label}</strong>.
                    Puedes volver a recorrerlo o cambiar de burbuja arriba.
                  </p>
                </div>
                <div className="flex flex-wrap justify-center gap-2.5 pt-2">
                  <button
                    onClick={handleResetCurrentCatalog}
                    className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-[#1F1F1F] hover:bg-[#E31B23] text-white text-xs font-bold uppercase tracking-wider transition cursor-pointer"
                  >
                    <RotateCcw className="w-4 h-4" />
                    <span>Ver de nuevo</span>
                  </button>
                  {activeBubbleId !== 'dos-senores-2' && (
                    <button
                      onClick={() => setActiveBubbleId('dos-senores-2')}
                      className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl bg-neutral-100 hover:bg-neutral-200 text-neutral-800 text-xs font-bold uppercase tracking-wider transition cursor-pointer"
                    >
                      Ir a Dos Señores (2)
                    </button>
                  )}
                </div>
              </div>
            ) : (
              visibleStack
                .slice()
                .reverse()
                .map((card, reversedIdx) => {
                  const stackIndex = visibleStack.length - 1 - reversedIdx;
                  const isTop = stackIndex === 0;

                  const scale = isTop ? 1 : 1 - stackIndex * 0.045;
                  const translateY = isTop ? 0 : stackIndex * 14;

                  return (
                    <div
                      key={card.id}
                      onPointerDown={isTop ? handlePointerDown : undefined}
                      onPointerMove={isTop ? handlePointerMove : undefined}
                      onPointerUp={isTop ? handlePointerUp : undefined}
                      onPointerCancel={isTop ? handlePointerUp : undefined}
                      style={{
                        transform: isTop
                          ? getTopCardTransform()
                          : `translate3d(0, ${translateY}px, 0) scale(${scale})`,
                        transition:
                          isTop && isDragging
                            ? 'none'
                            : 'transform 260ms cubic-bezier(0.22, 1, 0.36, 1), opacity 220ms ease',
                        opacity: isTop && flyDirection ? 0.25 : 1 - stackIndex * 0.12,
                        zIndex: 30 - stackIndex,
                        touchAction: 'none',
                      }}
                      className={`absolute inset-0 rounded-3xl bg-white border border-neutral-200/90 shadow-xl overflow-hidden flex flex-col ${
                        isTop ? 'cursor-grab active:cursor-grabbing' : 'pointer-events-none'
                      }`}
                    >
                      {/* IMAGE AREA */}
                      <div className="relative h-[320px] sm:h-[340px] bg-neutral-900 overflow-hidden shrink-0">
                        <img
                          src={card.image}
                          alt={card.name}
                          draggable={false}
                          className="w-full h-full object-cover pointer-events-none"
                        />
                        <div className="absolute inset-0 bg-gradient-to-t from-black/80 via-black/15 to-black/25 pointer-events-none" />

                        {/* TOP BADGES */}
                        <div className="absolute top-3.5 inset-x-3.5 flex items-center justify-between gap-2">
                          <span className="px-3 py-1 rounded-full bg-black/70 backdrop-blur-md text-white text-[11px] font-bold tracking-wide">
                            {card.catalogName}
                          </span>
                          {card.soldOut ? (
                            <span className="px-3 py-1 rounded-full bg-amber-500 text-black text-[10px] font-extrabold uppercase tracking-wider">
                              Agotado
                            </span>
                          ) : (
                            <span className="px-3 py-1 rounded-full bg-emerald-500 text-white text-[10px] font-extrabold uppercase tracking-wider">
                              Disponible
                            </span>
                          )}
                        </div>

                        {/* TINDER STAMP: ME INTERESA (RIGHT) */}
                        {isTop && (likeOpacity > 0.08 || flyDirection === 'right') && (
                          <div
                            style={{ opacity: flyDirection === 'right' ? 1 : likeOpacity }}
                            className="absolute top-14 left-5 border-4 border-emerald-400 text-emerald-400 bg-black/45 backdrop-blur-sm px-4 py-1.5 rounded-xl font-display text-2xl font-black uppercase tracking-wider -rotate-12 pointer-events-none"
                          >
                            ME INTERESA
                          </div>
                        )}

                        {/* TINDER STAMP: NO ME GUSTA (LEFT) */}
                        {isTop && (nopeOpacity > 0.08 || flyDirection === 'left') && (
                          <div
                            style={{ opacity: flyDirection === 'left' ? 1 : nopeOpacity }}
                            className="absolute top-14 right-5 border-4 border-[#E31B23] text-[#E31B23] bg-black/45 backdrop-blur-sm px-4 py-1.5 rounded-xl font-display text-2xl font-black uppercase tracking-wider rotate-12 pointer-events-none"
                          >
                            NO ME GUSTA
                          </div>
                        )}

                        {/* BOTTOM TITLE OVERLAY */}
                        <div className="absolute bottom-3.5 inset-x-4 text-white">
                          <div className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full bg-[#E31B23] text-[10px] font-bold uppercase tracking-wider mb-1.5">
                            <Dna className="w-3 h-3" />
                            <span>{card.breed}</span>
                          </div>
                          <h3 className="font-display text-3xl font-extrabold uppercase tracking-tight leading-none drop-shadow">
                            {card.name}
                          </h3>
                          <p className="text-xs text-white/80 mt-1">{card.ranch}</p>
                        </div>
                      </div>

                      {/* CARD DETAILS AREA */}
                      <div className="p-4 sm:p-5 flex-1 flex flex-col justify-between bg-white">
                        {/* Pedigree */}
                        <div className="space-y-1.5">
                          <div className="text-[10px] font-bold uppercase tracking-wider text-neutral-400">
                            Genealogía destacada
                          </div>
                          <div className="grid grid-cols-2 gap-2">
                            <div className="bg-neutral-50 border border-neutral-200/70 rounded-xl px-2.5 py-2">
                              <span className="block text-[9px] font-bold uppercase text-[#E31B23]">
                                Padre
                              </span>
                              <span className="block text-[11px] font-bold text-[#1F1F1F] leading-snug line-clamp-2">
                                {card.sire}
                              </span>
                            </div>
                            <div className="bg-neutral-50 border border-neutral-200/70 rounded-xl px-2.5 py-2">
                              <span className="block text-[9px] font-bold uppercase text-neutral-500">
                                Madre
                              </span>
                              <span className="block text-[11px] font-bold text-[#1F1F1F] leading-snug line-clamp-2">
                                {card.dam}
                              </span>
                            </div>
                          </div>
                        </div>

                        {/* Price per pajilla */}
                        <div className="pt-3 mt-2 border-t border-neutral-100 flex items-center justify-between gap-2">
                          <div>
                            <span className="block text-[10px] font-bold uppercase tracking-wider text-neutral-400">
                              Precio por pajilla
                            </span>
                            <div className="flex flex-wrap items-baseline gap-2">
                              {card.priceCov && (
                                <span className="font-display text-xl font-extrabold text-[#1F1F1F]">
                                  {card.priceCov}
                                </span>
                              )}
                              {card.priceSx && (
                                <span className="px-2 py-0.5 rounded-md bg-[#E31B23]/10 text-[#E31B23] text-xs font-extrabold">
                                  {card.priceSx}
                                </span>
                              )}
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                  );
                })
            )}
          </div>

          {/* TINDER ACTION BUTTONS */}
          <div className="mt-5 flex items-center justify-center gap-4">
            <button
              onClick={handleUndo}
              disabled={history.length === 0}
              className="w-12 h-12 rounded-full bg-white border border-neutral-200 shadow-md flex items-center justify-center text-amber-500 hover:scale-105 hover:border-amber-300 disabled:opacity-40 disabled:hover:scale-100 transition cursor-pointer"
              title="Deshacer último swipe"
            >
              <RotateCcw className="w-5 h-5" />
            </button>

            <button
              onClick={() => commitSwipe('left')}
              disabled={!topCard}
              className="w-16 h-16 rounded-full bg-white border-2 border-[#E31B23]/30 shadow-lg flex items-center justify-center text-[#E31B23] hover:bg-[#E31B23] hover:text-white hover:scale-110 disabled:opacity-40 disabled:hover:scale-100 transition cursor-pointer"
              title="No me gusta (←)"
            >
              <X className="w-8 h-8 stroke-[2.7]" />
            </button>

            <button
              onClick={() => commitSwipe('right')}
              disabled={!topCard}
              className="w-16 h-16 rounded-full bg-emerald-500 border-2 border-emerald-400 shadow-lg shadow-emerald-500/30 flex items-center justify-center text-white hover:bg-emerald-600 hover:scale-110 disabled:opacity-40 disabled:hover:scale-100 transition cursor-pointer"
              title="Me interesa (→)"
            >
              <Heart className="w-7 h-7 fill-current" />
            </button>
          </div>
        </div>

        {/* RIGHT: MATCHES & VICTORIA IA SIDEBAR */}
        <div className="lg:col-span-5 space-y-4">
          {/* Instant Match Banner */}
          {lastMatch && (
            <div className="rounded-3xl bg-[#1F1F1F] text-white p-5 border border-emerald-500/40 shadow-lg space-y-3">
              <div className="flex items-center gap-2 text-emerald-400 text-xs font-bold uppercase tracking-wider">
                <CheckCircle2 className="w-4 h-4" />
                <span>¡Interés registrado con Victoria IA!</span>
              </div>
              <div className="flex items-center gap-3">
                <img
                  src={lastMatch.image}
                  alt={lastMatch.name}
                  className="w-14 h-14 rounded-2xl object-cover border border-white/15 shrink-0"
                />
                <div className="min-w-0">
                  <div className="font-display text-lg font-extrabold uppercase truncate">
                    {lastMatch.name}
                  </div>
                  <div className="text-xs text-neutral-300">
                    {lastMatch.breed} · {lastMatch.priceCov || lastMatch.priceSx}
                  </div>
                </div>
              </div>
              <button
                onClick={() => openVictoriaWhatsApp([lastMatch])}
                className="w-full inline-flex items-center justify-center gap-2 py-2.5 px-4 rounded-xl bg-emerald-500 hover:bg-emerald-600 text-white text-xs font-bold uppercase tracking-wider transition cursor-pointer"
              >
                <MessageCircle className="w-4 h-4" />
                <span>Negociar por WhatsApp ahora</span>
              </button>
            </div>
          )}

          {/* Liked List */}
          <div className="bg-white rounded-3xl p-5 border border-neutral-200/80 shadow-sm space-y-4">
            <div className="flex items-center justify-between">
              <div>
                <h3 className="font-display text-xl font-extrabold uppercase text-[#1F1F1F]">
                  Me interesan ({likedItems.length})
                </h3>
                <p className="text-xs text-neutral-500">
                  Descartados: {passedCount} · Cada swipe perfila tu búsqueda
                </p>
              </div>
              <span className="w-9 h-9 rounded-2xl bg-emerald-50 text-emerald-600 flex items-center justify-center">
                <Heart className="w-4 h-4 fill-current" />
              </span>
            </div>

            {likedItems.length === 0 ? (
              <div className="rounded-2xl bg-neutral-50 border border-dashed border-neutral-200 p-6 text-center space-y-1.5">
                <p className="text-sm font-semibold text-neutral-700">
                  Aún no marcas ningún semental
                </p>
                <p className="text-xs text-neutral-500">
                  Arrastra una tarjeta a la <strong>derecha</strong> o toca el corazón verde para
                  guardarlo aquí y abrir negociación.
                </p>
              </div>
            ) : (
              <div className="space-y-2.5 max-h-[380px] overflow-y-auto pr-1">
                {likedItems.map((item) => (
                  <div
                    key={item.id}
                    className="flex items-center gap-3 p-2.5 rounded-2xl bg-neutral-50 border border-neutral-200/70"
                  >
                    <img
                      src={item.image}
                      alt={item.name}
                      className="w-12 h-12 rounded-xl object-cover shrink-0"
                    />
                    <div className="flex-1 min-w-0">
                      <div className="font-bold text-xs text-[#1F1F1F] truncate">
                        {item.name}
                      </div>
                      <div className="text-[11px] text-neutral-500 truncate">
                        {item.breed} · {item.priceCov || item.priceSx}
                      </div>
                      <div className="text-[10px] text-[#E31B23] font-semibold truncate">
                        {item.catalogName}
                      </div>
                    </div>
                    <div className="flex items-center gap-1 shrink-0">
                      <button
                        onClick={() => openVictoriaWhatsApp([item])}
                        className="p-2 rounded-xl bg-emerald-500 hover:bg-emerald-600 text-white transition cursor-pointer"
                        title="Negociar por WhatsApp"
                      >
                        <MessageCircle className="w-3.5 h-3.5" />
                      </button>
                      <button
                        onClick={() => handleRemoveLike(item.id)}
                        className="p-2 rounded-xl bg-white hover:bg-neutral-200 text-neutral-400 hover:text-neutral-700 border border-neutral-200 transition cursor-pointer"
                        title="Quitar"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                      </button>
                    </div>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
