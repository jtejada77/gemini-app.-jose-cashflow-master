
import React, { useState } from 'react';
import { AppTab } from './types';
import FinancialCalculator from './components/FinancialCalculator';
import ImageEditor from './components/ImageEditor';

const App: React.FC = () => {
  const [activeTab, setActiveTab] = useState<AppTab>(AppTab.FINANCE);

  return (
    <div className="min-h-screen pb-20">
      {/* Header */}
      <header className="bg-white border-b border-slate-100 sticky top-0 z-50">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex justify-between items-center h-20">
            <div className="flex items-center gap-4">
              {/* Custom SVG Logo inspired by the Double-Lined Heart image */}
              <div className="bg-white w-12 h-12 rounded-xl flex items-center justify-center border border-slate-200 shadow-sm group overflow-hidden relative">
                <svg 
                  viewBox="0 0 100 100" 
                  className="w-10 h-10 z-10 transition-transform group-hover:scale-110"
                  fill="none" 
                  xmlns="http://www.w3.org/2000/svg"
                >
                  {/* Outer Heart */}
                  <path 
                    d="M50 82C50 82 18 64 18 36C18 22 32 18 41 27C43 29 47 33 50 36C53 33 57 29 59 27C68 18 82 22 82 36C82 64 50 82 50 82Z" 
                    stroke="#4682B4" 
                    strokeWidth="3.5" 
                    strokeLinejoin="round"
                  />
                  {/* Inner Heart */}
                  <path 
                    d="M50 74C50 74 24 60 24 38C24 28 34 25 41 31C43 33 47 37 50 40C53 37 57 33 59 31C66 25 76 28 76 38C76 60 50 74 50 74Z" 
                    stroke="#4682B4" 
                    strokeWidth="2.5" 
                    strokeLinejoin="round"
                  />
                  {/* Hashtag */}
                  <text 
                    x="50" 
                    y="58" 
                    textAnchor="middle" 
                    fill="#4682B4" 
                    fontSize="28" 
                    fontWeight="900" 
                    fontFamily="Arial, sans-serif"
                  >#</text>
                </svg>
              </div>
              <div>
                <h1 className="text-xl font-black text-slate-900 tracking-[0.05em] leading-none uppercase italic">
                  <span className="text-blue-600 mr-2">JOSE</span>
                  Cashflow
                </h1>
                <span className="text-[10px] font-black text-slate-400 uppercase tracking-[0.4em] block mt-1">Master</span>
              </div>
            </div>

            <nav className="hidden md:flex bg-slate-100 p-1 rounded-xl">
              <button 
                onClick={() => setActiveTab(AppTab.FINANCE)}
                className={`px-6 py-2 rounded-lg text-sm font-bold transition-all ${activeTab === AppTab.FINANCE ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-500 hover:text-slate-700'}`}
              >
                Análisis Financiero
              </button>
              <button 
                onClick={() => setActiveTab(AppTab.AI_EDITOR)}
                className={`px-6 py-2 rounded-lg text-sm font-bold transition-all ${activeTab === AppTab.AI_EDITOR ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-500 hover:text-slate-700'}`}
              >
                Editor de Fotos AI
              </button>
            </nav>

            <div className="flex items-center gap-4">
              <button className="text-slate-400 hover:text-slate-600 transition-colors">
                <i className="fa-solid fa-circle-question text-xl"></i>
              </button>
              <div className="w-9 h-9 rounded-full bg-blue-50 border-2 border-blue-100 overflow-hidden shadow-sm">
                <img src="https://api.dicebear.com/7.x/avataaars/svg?seed=JoseMaster" alt="User Profile" />
              </div>
            </div>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">
        {activeTab === AppTab.FINANCE ? (
          <FinancialCalculator />
        ) : (
          <ImageEditor />
        )}
      </main>

      {/* Mobile Tab Bar */}
      <div className="md:hidden fixed bottom-0 left-0 right-0 bg-white border-t border-slate-100 px-6 py-3 flex justify-around items-center z-50 shadow-[0_-4px_10px_rgba(0,0,0,0.03)]">
        <button 
          onClick={() => setActiveTab(AppTab.FINANCE)}
          className={`flex flex-col items-center gap-1 transition-colors ${activeTab === AppTab.FINANCE ? 'text-blue-600' : 'text-slate-400'}`}
        >
          <i className="fa-solid fa-chart-line text-lg"></i>
          <span className="text-[10px] font-bold">Finanzas</span>
        </button>
        <button 
          onClick={() => setActiveTab(AppTab.AI_EDITOR)}
          className={`flex flex-col items-center gap-1 transition-colors ${activeTab === AppTab.AI_EDITOR ? 'text-blue-600' : 'text-slate-400'}`}
        >
          <i className="fa-solid fa-wand-magic-sparkles text-lg"></i>
          <span className="text-[10px] font-bold">AI Editor</span>
        </button>
      </div>
    </div>
  );
};

export default App;
