import React from 'react';
import {
  Home,
  Gavel,
  Layers,
  Dna,
  ShoppingBag,
  User,
  ArrowLeft,
  Plus,
  Bell,
} from 'lucide-react';
import { BrandLogo } from './BrandLogo';

export function AppShell({
  activeTab,
  onSelectTab,
  onBackToLanding,
  onOpenPublish,
  userName,
  children,
}) {
  const navItems = [
    { id: 'feed', label: 'Muro Social', icon: Home },
    { id: 'auctions', label: 'Subastas', icon: Gavel },
    { id: 'match', label: 'Catálogo', icon: Layers },
    { id: 'agribusiness', label: 'Agronegocios', icon: Dna },
    { id: 'marketplace', label: 'Compra/Venta', icon: ShoppingBag },
    { id: 'profile', label: 'Mi Rancho', icon: User },
  ];

  const mobileNavItems = [
    { id: 'feed', label: 'Muro', icon: Home },
    { id: 'auctions', label: 'Subastas', icon: Gavel },
    { id: 'match', label: 'Catálogo', icon: Layers },
    { id: 'marketplace', label: 'Mercado', icon: ShoppingBag },
    { id: 'profile', label: 'Rancho', icon: User },
  ];

  return (
    <div className="min-h-screen bg-[#F5F5F4] text-[#1F1F1F] flex flex-col">
      {/* Top Bar */}
      <header className="sticky top-0 z-30 bg-[#1F1F1F] text-white border-b border-white/10">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 flex items-center justify-between gap-4">
          <div className="flex items-center gap-4">
            <button
              onClick={onBackToLanding}
              className="p-2 rounded-xl bg-white/10 hover:bg-white/20 text-white/90 transition cursor-pointer"
              title="Volver a Landing Page"
            >
              <ArrowLeft className="w-4 h-4" />
            </button>
            <BrandLogo variant="light" size="sm" />
          </div>

          {/* Desktop Navigation */}
          <nav className="hidden lg:flex items-center gap-1">
            {navItems.map((item) => {
              const Icon = item.icon;
              const active = activeTab === item.id;
              return (
                <button
                  key={item.id}
                  onClick={() => onSelectTab(item.id)}
                  className={`inline-flex items-center gap-2 px-4 py-2 rounded-xl text-xs font-semibold uppercase tracking-wider transition cursor-pointer ${
                    active
                      ? 'bg-[#E31B23] text-white shadow-md shadow-[#E31B23]/25'
                      : 'text-neutral-300 hover:text-white hover:bg-white/10'
                  }`}
                >
                  <Icon className="w-4 h-4" />
                  <span>{item.label}</span>
                </button>
              );
            })}
          </nav>

          <div className="flex items-center gap-2">
            <button
              onClick={() => onOpenPublish('offer')}
              className="inline-flex items-center gap-1.5 px-3 sm:px-3.5 py-2 rounded-xl bg-[#E31B23] hover:bg-[#B9131A] text-white text-xs font-bold uppercase tracking-wider transition cursor-pointer"
            >
              <Plus className="w-3.5 h-3.5" />
              <span className="hidden xs:inline sm:inline">Ofertar</span>
            </button>
            <button
              onClick={() => onSelectTab('auctions')}
              className="p-2 rounded-xl bg-white/10 hover:bg-white/15 text-neutral-300 hover:text-white relative cursor-pointer"
              title="Subastas activas"
            >
              <Bell className="w-4 h-4" />
              <span className="w-2 h-2 rounded-full bg-[#E31B23] absolute top-1.5 right-1.5" />
            </button>
            <button
              onClick={() => onSelectTab('profile')}
              className="flex items-center gap-2 pl-2 pr-3 py-1 rounded-full bg-white/10 hover:bg-white/15 transition cursor-pointer"
            >
              <div className="w-7 h-7 rounded-full bg-[#E31B23] text-white text-xs font-bold flex items-center justify-center">
                {userName?.slice(0, 2).toUpperCase() || 'JL'}
              </div>
              <span className="hidden sm:inline text-xs font-medium">{userName}</span>
            </button>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-6 pb-24 lg:pb-10">
        {children}
      </main>

      {/* Mobile Bottom Nav matching the dark bar + red center button */}
      <nav className="lg:hidden fixed bottom-0 inset-x-0 z-30 bg-[#1F1F1F] border-t border-white/10 px-2 py-2 flex items-center justify-around">
        {mobileNavItems.map((item, idx) => {
          const Icon = item.icon;
          const active = activeTab === item.id;
          const isCenter = idx === 2;

          if (isCenter) {
            return (
              <button
                key={item.id}
                onClick={() => onSelectTab(item.id)}
                className=" -mt-6 w-14 h-14 rounded-full bg-[#E31B23] text-white shadow-lg shadow-[#E31B23]/40 flex flex-col items-center justify-center border-4 border-[#F5F5F4] cursor-pointer"
                title={item.label}
              >
                <Icon className="w-5 h-5" />
              </button>
            );
          }

          return (
            <button
              key={item.id}
              onClick={() => onSelectTab(item.id)}
              className={`flex flex-col items-center gap-1 px-2 py-1 rounded-xl transition cursor-pointer ${
                active ? 'text-[#E31B23]' : 'text-neutral-400 hover:text-white'
              }`}
            >
              <Icon className="w-5 h-5" />
              <span className="text-[10px] font-medium">{item.label}</span>
            </button>
          );
        })}
      </nav>
    </div>
  );
}
