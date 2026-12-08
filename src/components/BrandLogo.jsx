import React from 'react';

export function BrandLogo({ variant = 'light', size = 'md', showText = true }) {
  const sizes = {
    sm: { badge: 'w-8 h-8', icon: 'w-5 h-5', text: 'text-lg leading-none' },
    md: { badge: 'w-10 h-10', icon: 'w-6 h-6', text: 'text-2xl leading-none' },
    lg: { badge: 'w-14 h-14', icon: 'w-8 h-8', text: 'text-4xl leading-none' },
  };

  const s = sizes[size] || sizes.md;
  const textColor = variant === 'dark' ? 'text-[#1F1F1F]' : 'text-white';

  return (
    <div className="inline-flex items-center gap-2.5 select-none">
      <div
        className={`${s.badge} rounded-full bg-[#E31B23] flex items-center justify-center shadow-md shadow-[#E31B23]/25 shrink-0`}
      >
        <svg
          viewBox="0 0 100 100"
          className={`${s.icon} text-white fill-current`}
          aria-label="Animal Trader Logo"
        >
          {/* Stylized A with bull horns matching the official brand mark */}
          <path d="M50 10 L36 10 L14 88 L29 88 L35 66 L44 66 L44 88 L56 88 L56 66 L65 66 L71 88 L86 88 L64 10 Z M40 52 L50 24 L60 52 Z" />
          <path d="M10 34 C16 48, 28 54, 42 54 L42 64 C24 64, 12 52, 10 34 Z" />
          <path d="M90 34 C84 48, 72 54, 58 54 L58 64 C76 64, 88 52, 90 34 Z" />
        </svg>
      </div>
      {showText && (
        <div className={`font-display font-extrabold tracking-tight uppercase ${s.text} ${textColor}`}>
          <span className="block">ANIMAL</span>
          <span className="block -mt-1">TRADER</span>
        </div>
      )}
    </div>
  );
}
