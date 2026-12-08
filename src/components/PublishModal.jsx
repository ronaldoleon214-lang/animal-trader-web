import React, { useState } from 'react';
import { X, Upload, CheckCircle2 } from 'lucide-react';

export function PublishModal({ isOpen, initialType = 'offer', onClose, onPublishPost, onPublishOffer }) {
  const [type, setType] = useState(initialType);
  const [title, setTitle] = useState('');
  const [description, setDescription] = useState('');
  const [price, setPrice] = useState('');
  const [category, setCategory] = useState('Ganado en Pie');
  const [breedTag, setBreedTag] = useState('Brahman Rojo');
  const [selectedImage, setSelectedImage] = useState('/assets/cattle-brahman-red.png');

  if (!isOpen) return null;

  const sampleImages = [
    { label: 'Brahman Rojo', src: '/assets/cattle-brahman-red.png' },
    { label: 'Brahman Gris', src: '/assets/cattle-brahman-grey.png' },
    { label: 'Pastura / Rancho', src: '/assets/hero-pasture.png' },
    { label: 'Genética Wagyu', src: '/assets/cattle-genetics.jpg' },
  ];

  const handleSubmit = (e) => {
    e.preventDefault();
    if (type === 'offer') {
      if (!title.trim() || !description.trim()) return;
      onPublishOffer({
        title: title.trim(),
        description: description.trim(),
        priceMXN: Number(price) || 15000,
        category,
        image: selectedImage,
      });
    } else {
      if (!description.trim()) return;
      onPublishPost({
        caption: description.trim(),
        breedTag,
        image: selectedImage,
      });
    }
    setTitle('');
    setDescription('');
    setPrice('');
    onClose();
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 backdrop-blur-sm p-4">
      <div className="bg-white rounded-3xl max-w-md w-full overflow-hidden shadow-2xl">
        <div className="px-6 py-4 border-b border-neutral-100 flex items-center justify-between">
          <h3 className="font-display text-2xl font-extrabold uppercase text-[#E31B23]">
            {type === 'offer' ? 'Oferta Producto' : 'Nueva Publicación'}
          </h3>
          <button
            onClick={onClose}
            className="p-2 rounded-full hover:bg-neutral-100 text-neutral-500 cursor-pointer"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        <form onSubmit={handleSubmit} className="p-6 space-y-4">
          {/* Switcher */}
          <div className="grid grid-cols-2 gap-2 p-1 bg-neutral-100 rounded-xl">
            <button
              type="button"
              onClick={() => setType('offer')}
              className={`py-2 rounded-lg text-xs font-bold transition cursor-pointer ${
                type === 'offer' ? 'bg-[#E31B23] text-white' : 'text-neutral-600'
              }`}
            >
              Oferta Producto
            </button>
            <button
              type="button"
              onClick={() => setType('post')}
              className={`py-2 rounded-lg text-xs font-bold transition cursor-pointer ${
                type === 'post' ? 'bg-[#1F1F1F] text-white' : 'text-neutral-600'
              }`}
            >
              Post en Muro Social
            </button>
          </div>

          {type === 'offer' ? (
            <>
              <div>
                <label className="block text-xs font-semibold text-neutral-600 mb-1">Título</label>
                <input
                  type="text"
                  value={title}
                  onChange={(e) => setTitle(e.target.value)}
                  placeholder="Ej. Lote de 5 Novillos Brahman"
                  className="w-full border border-neutral-300 rounded-xl px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#E31B23]"
                  required
                />
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-xs font-semibold text-neutral-600 mb-1">Categoría</label>
                  <select
                    value={category}
                    onChange={(e) => setCategory(e.target.value)}
                    className="w-full border border-neutral-300 rounded-xl px-3 py-2.5 text-xs focus:outline-none focus:border-[#E31B23]"
                  >
                    <option>Ganado en Pie</option>
                    <option>Alimentos y Forrajes</option>
                    <option>Equipo Veterinario</option>
                  </select>
                </div>
                <div>
                  <label className="block text-xs font-semibold text-neutral-600 mb-1">Precio (MXN)</label>
                  <input
                    type="number"
                    value={price}
                    onChange={(e) => setPrice(e.target.value)}
                    placeholder="25000"
                    className="w-full border border-neutral-300 rounded-xl px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#E31B23]"
                    required
                  />
                </div>
              </div>
            </>
          ) : (
            <div>
              <label className="block text-xs font-semibold text-neutral-600 mb-1">Raza o Tema</label>
              <input
                type="text"
                value={breedTag}
                onChange={(e) => setBreedTag(e.target.value)}
                placeholder="Ej. Brahman Rojo, Wagyu..."
                className="w-full border border-neutral-300 rounded-xl px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#E31B23]"
              />
            </div>
          )}

          <div>
            <label className="block text-xs font-semibold text-neutral-600 mb-1">Descripción</label>
            <textarea
              rows={3}
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              placeholder="Describe las características, peso, registro o detalles..."
              className="w-full border border-neutral-300 rounded-xl px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#E31B23]"
              required
            />
          </div>

          {/* Image selector matching "adjunta imagen" wireframe */}
          <div>
            <label className="block text-xs font-semibold text-neutral-600 mb-1.5 flex items-center gap-1.5">
              <Upload className="w-3.5 h-3.5 text-[#E31B23]" />
              Adjuntar imagen del ejemplar / producto
            </label>
            <div className="grid grid-cols-4 gap-2">
              {sampleImages.map((img) => (
                <button
                  key={img.src}
                  type="button"
                  onClick={() => setSelectedImage(img.src)}
                  className={`relative rounded-xl overflow-hidden aspect-square border-2 transition cursor-pointer ${
                    selectedImage === img.src ? 'border-[#E31B23]' : 'border-transparent opacity-70 hover:opacity-100'
                  }`}
                >
                  <img src={img.src} alt={img.label} className="w-full h-full object-cover" />
                  {selectedImage === img.src && (
                    <CheckCircle2 className="w-4 h-4 text-white bg-[#E31B23] rounded-full absolute top-1 right-1" />
                  )}
                </button>
              ))}
            </div>
          </div>

          <button
            type="submit"
            className="w-full py-3 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white font-bold text-sm uppercase tracking-wider transition shadow-lg shadow-[#E31B23]/25 cursor-pointer"
          >
            {type === 'offer' ? 'Iniciar Oferta' : 'Publicar en Muro'}
          </button>
        </form>
      </div>
    </div>
  );
}
