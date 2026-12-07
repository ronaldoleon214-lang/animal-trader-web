import React, { useState } from 'react';
import { Heart, MessageCircle, MapPin, Plus, Send, Award } from 'lucide-react';

const FEATURED_BREEDS = [
  { name: 'Wagyu', img: '/assets/cattle-genetics.jpg', tag: 'Subasta' },
  { name: 'Brahman Rojo', img: '/assets/cattle-brahman-red.png', tag: 'Trópico' },
  { name: 'Brahman Gris', img: '/assets/cattle-brahman-grey.png', tag: 'Registro' },
  { name: 'Beefmaster', img: '/assets/hero-pasture.png', tag: 'Carne' },
  { name: 'Simmental', img: '/assets/cattle-genetics.jpg', tag: 'Doble Prop.' },
];

export function FeedView({ posts, onToggleLike, onAddComment, onOpenPublish }) {
  const [commentText, setCommentText] = useState({});
  const [openComments, setOpenComments] = useState({ 'post-1': true });
  const [breedFilter, setBreedFilter] = useState('Todas');

  const handleCommentSubmit = (postId, e) => {
    e.preventDefault();
    const text = (commentText[postId] || '').trim();
    if (!text) return;
    onAddComment(postId, text);
    setCommentText((prev) => ({ ...prev, [postId]: '' }));
    setOpenComments((prev) => ({ ...prev, [postId]: true }));
  };

  const visiblePosts =
    breedFilter === 'Todas'
      ? posts
      : posts.filter((p) => p.breedTag.toLowerCase().includes(breedFilter.toLowerCase()));

  return (
    <div className="max-w-3xl mx-auto space-y-6">
      {/* Featured Breeds Strip */}
      <div className="bg-white rounded-3xl p-4 border border-neutral-200/80 shadow-sm">
        <div className="flex items-center justify-between mb-3 px-1">
          <span className="text-xs font-bold uppercase tracking-wider text-neutral-500">
            Razas en Tendencia
          </span>
          {breedFilter !== 'Todas' && (
            <button
              onClick={() => setBreedFilter('Todas')}
              className="text-xs font-semibold text-[#E31B23] hover:underline cursor-pointer"
            >
              Ver todas
            </button>
          )}
        </div>
        <div className="flex items-center gap-4 overflow-x-auto pb-1">
          {FEATURED_BREEDS.map((b) => {
            const active = breedFilter === b.name;
            return (
              <button
                key={b.name}
                onClick={() => setBreedFilter(active ? 'Todas' : b.name)}
                className="flex flex-col items-center gap-1.5 shrink-0 group cursor-pointer"
              >
                <div
                  className={`w-16 h-16 rounded-full p-0.5 transition ${
                    active
                      ? 'bg-[#E31B23] ring-2 ring-[#E31B23]/30'
                      : 'bg-gradient-to-tr from-[#E31B23] to-neutral-800 group-hover:scale-105'
                  }`}
                >
                  <img
                    src={b.img}
                    alt={b.name}
                    className="w-full h-full rounded-full object-cover border-2 border-white"
                  />
                </div>
                <span className={`text-[11px] font-semibold ${active ? 'text-[#E31B23]' : 'text-neutral-700'}`}>
                  {b.name}
                </span>
              </button>
            );
          })}
        </div>
      </div>

      {/* Top Action Bar */}
      <div className="bg-white rounded-2xl p-4 border border-neutral-200/80 shadow-sm flex items-center justify-between gap-4">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-full bg-[#18181B] text-white font-bold flex items-center justify-center text-sm">
            JL
          </div>
          <div>
            <p className="text-sm font-semibold text-[#18181B]">¿Qué hay de nuevo en tu rancho?</p>
            <p className="text-xs text-neutral-500">Comparte ejemplares, genética o busca insumos</p>
          </div>
        </div>
        <button
          onClick={() => onOpenPublish('post')}
          className="inline-flex items-center gap-1.5 px-4 py-2.5 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white text-sm font-semibold transition shrink-0 cursor-pointer shadow-sm"
        >
          <Plus className="w-4 h-4" />
          <span>Publicar</span>
        </button>
      </div>

      {/* Empty state if breed filter has no posts */}
      {visiblePosts.length === 0 && (
        <div className="bg-white rounded-3xl p-8 border border-neutral-200/80 shadow-sm text-center space-y-3">
          <p className="font-display text-2xl font-bold uppercase text-[#18181B]">
            Sin publicaciones recientes de {breedFilter}
          </p>
          <p className="text-sm text-neutral-500">
            Sé el primero en compartir un ejemplar o lote de esta raza en el muro.
          </p>
          <div className="flex flex-wrap justify-center gap-3 pt-2">
            <button
              onClick={() => setBreedFilter('Todas')}
              className="px-4 py-2 rounded-xl border border-neutral-300 text-xs font-bold uppercase cursor-pointer"
            >
              Ver todas
            </button>
            <button
              onClick={() => onOpenPublish('post')}
              className="px-4 py-2 rounded-xl bg-[#E31B23] text-white text-xs font-bold uppercase cursor-pointer"
            >
              Publicar ahora
            </button>
          </div>
        </div>
      )}

      {/* Feed Cards */}
      {visiblePosts.map((post) => (
        <article
          key={post.id}
          className="bg-white rounded-3xl border border-neutral-200/80 shadow-sm overflow-hidden"
        >
          {/* Post Header */}
          <div className="p-5 flex items-center justify-between">
            <div className="flex items-center gap-3">
              <div className="w-11 h-11 rounded-full bg-[#E31B23]/10 text-[#E31B23] font-bold flex items-center justify-center">
                {post.avatar}
              </div>
              <div>
                <div className="flex items-center gap-2">
                  <h3 className="font-semibold text-[#18181B] text-sm sm:text-base">{post.author}</h3>
                  <span className="text-[11px] px-2 py-0.5 rounded-full bg-neutral-100 text-neutral-600 font-medium">
                    {post.ranch}
                  </span>
                </div>
                <div className="flex items-center gap-2 text-xs text-neutral-500 mt-0.5">
                  <span className="inline-flex items-center gap-1">
                    <MapPin className="w-3 h-3 text-[#E31B23]" />
                    {post.location}
                  </span>
                  <span>•</span>
                  <span>{post.timeAgo}</span>
                </div>
              </div>
            </div>

            <span className="inline-flex items-center gap-1 text-xs font-semibold px-3 py-1 rounded-full bg-[#18181B] text-white">
              <Award className="w-3 h-3 text-[#E31B23]" />
              {post.breedTag}
            </span>
          </div>

          {/* Post Image */}
          {post.image && (
            <div className="relative bg-neutral-100 max-h-[420px] overflow-hidden">
              <img
                src={post.image}
                alt={post.breedTag}
                className="w-full h-full object-cover max-h-[420px]"
              />
            </div>
          )}

          {/* Post Body & Actions */}
          <div className="p-5 space-y-4">
            <div className="flex items-center gap-5">
              <button
                onClick={() => onToggleLike(post.id)}
                className={`inline-flex items-center gap-2 text-sm font-semibold transition cursor-pointer ${
                  post.liked ? 'text-[#E31B23]' : 'text-neutral-600 hover:text-[#18181B]'
                }`}
              >
                <Heart className={`w-5 h-5 ${post.liked ? 'fill-[#E31B23]' : ''}`} />
                <span>{post.likes} personas les gustó</span>
              </button>

              <button
                onClick={() =>
                  setOpenComments((prev) => ({ ...prev, [post.id]: !prev[post.id] }))
                }
                className="inline-flex items-center gap-2 text-sm font-medium text-neutral-600 hover:text-[#18181B] transition cursor-pointer"
              >
                <MessageCircle className="w-5 h-5" />
                <span>{post.comments.length} comentarios</span>
              </button>
            </div>

            <p className="text-sm text-neutral-700 leading-relaxed">{post.caption}</p>

            {/* Comments Section */}
            {openComments[post.id] && (
              <div className="pt-3 border-t border-neutral-100 space-y-3">
                {post.comments.map((c) => (
                  <div key={c.id} className="bg-neutral-50 rounded-2xl px-3.5 py-2.5 text-xs">
                    <span className="font-semibold text-[#18181B] mr-2">{c.user}</span>
                    <span className="text-neutral-600">{c.text}</span>
                  </div>
                ))}

                <form
                  onSubmit={(e) => handleCommentSubmit(post.id, e)}
                  className="flex items-center gap-2 pt-1"
                >
                  <input
                    type="text"
                    value={commentText[post.id] || ''}
                    onChange={(e) =>
                      setCommentText((prev) => ({ ...prev, [post.id]: e.target.value }))
                    }
                    placeholder="Escribe un comentario ganadero..."
                    className="flex-1 bg-neutral-100 rounded-xl px-3.5 py-2 text-xs focus:outline-none focus:ring-2 focus:ring-[#E31B23]/30"
                  />
                  <button
                    type="submit"
                    className="p-2 rounded-xl bg-[#18181B] hover:bg-[#E31B23] text-white transition cursor-pointer"
                    aria-label="Enviar comentario"
                  >
                    <Send className="w-3.5 h-3.5" />
                  </button>
                </form>
              </div>
            )}
          </div>
        </article>
      ))}
    </div>
  );
}
