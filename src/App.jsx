import React, { useState } from 'react';
import {
  INITIAL_AUCTIONS,
  UPCOMING_AUCTIONS,
  INITIAL_FEED_POSTS,
  INITIAL_MARKETPLACE,
  USER_PROFILE_INITIAL,
} from './data/mockData';
import { LandingPage } from './components/LandingPage';
import { AuthModal } from './components/AuthModal';
import { AppShell } from './components/AppShell';
import { FeedView } from './components/FeedView';
import { AuctionsView } from './components/AuctionsView';
import { AgribusinessView } from './components/AgribusinessView';
import { MarketplaceView } from './components/MarketplaceView';
import { MatchSwipeView } from './components/MatchSwipeView';
import { ProfileView } from './components/ProfileView';
import { PublishModal } from './components/PublishModal';

export default function App() {
  const [viewMode, setViewMode] = useState('app'); // 'landing' | 'app'
  const [activeTab, setActiveTab] = useState('match'); // 'feed' | 'auctions' | 'match' | 'agribusiness' | 'marketplace' | 'profile'
  const [authModal, setAuthModal] = useState({ open: false, mode: 'login' });
  const [publishModal, setPublishModal] = useState({ open: false, type: 'offer' });
  const [toast, setToast] = useState(null);

  const [posts, setPosts] = useState(INITIAL_FEED_POSTS);
  const [auctions, setAuctions] = useState(INITIAL_AUCTIONS);
  const [upcomingAuctions, setUpcomingAuctions] = useState(UPCOMING_AUCTIONS);
  const [marketplace, setMarketplace] = useState(INITIAL_MARKETPLACE);
  const [profile, setProfile] = useState(USER_PROFILE_INITIAL);

  const showToast = (message) => {
    setToast(message);
    setTimeout(() => setToast(null), 3500);
  };

  const handleEnterApp = (tab = 'feed') => {
    setActiveTab(tab);
    setViewMode('app');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleAuthSuccess = (user) => {
    setProfile((prev) => ({ ...prev, name: user.name }));
    setAuthModal({ open: false, mode: 'login' });
    setViewMode('app');
    showToast(`Bienvenido a Animal Trader, ${user.name}`);
  };

  const handleToggleLike = (postId) => {
    setPosts((prev) =>
      prev.map((p) =>
        p.id === postId
          ? { ...p, liked: !p.liked, likes: p.liked ? p.likes - 1 : p.likes + 1 }
          : p
      )
    );
  };

  const handleAddComment = (postId, text) => {
    setPosts((prev) =>
      prev.map((p) =>
        p.id === postId
          ? {
              ...p,
              comments: [
                ...p.comments,
                { id: `c-${Date.now()}`, user: profile.name, text },
              ],
            }
          : p
      )
    );
  };

  const handlePlaceBid = (lotId, amountMXN) => {
    setAuctions((prev) =>
      prev.map((lot) =>
        lot.id === lotId
          ? {
              ...lot,
              currentBidMXN: amountMXN,
              bidsCount: lot.bidsCount + 1,
              bidHistory: [
                { user: `${profile.name} (Tú)`, amount: amountMXN, time: 'Justo ahora' },
                ...lot.bidHistory,
              ],
            }
          : lot
      )
    );
    showToast(`¡Puja registrada por $${amountMXN.toLocaleString('es-MX')} MXN!`);
  };

  const handleToggleSubscribe = (upId) => {
    setUpcomingAuctions((prev) =>
      prev.map((u) => (u.id === upId ? { ...u, subscribed: !u.subscribed } : u))
    );
    showToast('Preferencia de notificación actualizada.');
  };

  const handlePublishOffer = ({ title, description, priceMXN, category, image }) => {
    const newItem = {
      id: `mkt-${Date.now()}`,
      title,
      category,
      priceMXN,
      unit: 'Publicado hoy',
      seller: profile.ranchName,
      location: profile.location,
      image,
      description,
      likes: 1,
    };
    setMarketplace((prev) => [newItem, ...prev]);
    setActiveTab('marketplace');
    showToast('Tu oferta de producto se publicó en el Marketplace.');
  };

  const handlePublishPost = ({ caption, breedTag, image }) => {
    const newPost = {
      id: `post-${Date.now()}`,
      author: profile.name,
      ranch: profile.ranchName,
      avatar: profile.name.slice(0, 2).toUpperCase(),
      location: profile.location,
      timeAgo: 'Justo ahora',
      breedTag,
      image,
      caption,
      likes: 1,
      liked: true,
      comments: [],
    };
    setPosts((prev) => [newPost, ...prev]);
    setActiveTab('feed');
    showToast('Publicación compartida en el Muro Social.');
  };

  const handleToggleVault = () => {
    setProfile((prev) => ({ ...prev, showVaultPublic: !prev.showVaultPublic }));
  };

  const handleAddBreed = (breedName) => {
    setProfile((prev) => ({
      ...prev,
      breeds: [
        ...prev.breeds,
        { name: breedName, count: 1, image: '/assets/cattle-brahman-red.png' },
      ],
    }));
    showToast(`Raza "${breedName}" agregada a tu pertenencia.`);
  };

  return (
    <>
      {viewMode === 'landing' ? (
        <LandingPage
          onEnterApp={handleEnterApp}
          onOpenAuth={(mode) => setAuthModal({ open: true, mode })}
        />
      ) : (
        <AppShell
          activeTab={activeTab}
          onSelectTab={setActiveTab}
          onBackToLanding={() => setViewMode('landing')}
          onOpenPublish={(type) => setPublishModal({ open: true, type })}
          userName={profile.name}
        >
          {activeTab === 'feed' && (
            <FeedView
              posts={posts}
              onToggleLike={handleToggleLike}
              onAddComment={handleAddComment}
              onOpenPublish={(type) => setPublishModal({ open: true, type })}
            />
          )}
          {activeTab === 'auctions' && (
            <AuctionsView
              auctions={auctions}
              upcomingAuctions={upcomingAuctions}
              onPlaceBid={handlePlaceBid}
              onToggleSubscribe={handleToggleSubscribe}
            />
          )}
          {activeTab === 'match' && <MatchSwipeView onNotify={showToast} />}
          {activeTab === 'agribusiness' && <AgribusinessView onNotify={showToast} />}
          {activeTab === 'marketplace' && (
            <MarketplaceView
              items={marketplace}
              onOpenPublish={(type) => setPublishModal({ open: true, type })}
              onNotify={showToast}
            />
          )}
          {activeTab === 'profile' && (
            <ProfileView
              profile={profile}
              onToggleVault={handleToggleVault}
              onAddBreed={handleAddBreed}
              onOpenPublish={(type) => setPublishModal({ open: true, type })}
            />
          )}
        </AppShell>
      )}

      <AuthModal
        isOpen={authModal.open}
        initialMode={authModal.mode}
        onClose={() => setAuthModal({ open: false, mode: 'login' })}
        onSuccess={handleAuthSuccess}
      />

      <PublishModal
        isOpen={publishModal.open}
        initialType={publishModal.type}
        onClose={() => setPublishModal({ open: false, type: 'offer' })}
        onPublishOffer={handlePublishOffer}
        onPublishPost={handlePublishPost}
      />

      {/* Global Toast Notification */}
      {toast && (
        <div className="fixed bottom-20 lg:bottom-6 right-6 z-50 bg-[#1F1F1F] text-white px-5 py-3 rounded-2xl shadow-2xl border border-[#E31B23]/50 text-sm font-medium flex items-center gap-2.5 animate-bounce">
          <span className="w-2.5 h-2.5 rounded-full bg-[#E31B23]" />
          <span>{toast}</span>
        </div>
      )}
    </>
  );
}
