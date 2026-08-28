// State Variables
let walletBalance = 65000;
let cartCount = 2;
let itemQuantity = 1;
let currentTab = 0; // 0 = Home, 1 = E-Chop, 2 = E-Wash, 3 = Profile

document.addEventListener('DOMContentLoaded', () => {
  // 1. Initialize Icons
  if (window.lucide) {
    window.lucide.createIcons();
  }

  // 2. Initialize Clock
  const timeEl = document.getElementById('current-time');
  if (timeEl) {
    const now = new Date();
    timeEl.textContent = `${now.getHours()}:${now.getMinutes() < 10 ? '0' + now.getMinutes() : now.getMinutes()}`;
  }

  // 3. Set Default Tab to Home (Tab 0)
  switchTab(0);

  // 4. Attach Bottom Nav Tab Listeners
  const navTabs = [
    document.getElementById('navTab0'),
    document.getElementById('navTab1'),
    document.getElementById('navTab2'),
    document.getElementById('navTab3')
  ];

  navTabs.forEach((tab, index) => {
    if (tab) {
      tab.addEventListener('click', (e) => {
        e.preventDefault();
        switchTab(index);
      });
    }
  });

  // ==========================================
  // HOME SCREEN (SCREEN 3) INTERACTION EVENTS
  // ==========================================

  // Header actions
  const homeRefer = document.getElementById('homeReferBtn');
  if (homeRefer) homeRefer.addEventListener('click', showReferralAlert);

  const homeNotif = document.getElementById('homeNotifBtn');
  if (homeNotif) homeNotif.addEventListener('click', () => alert('🔔 1 new notification: Your E-Wash laundry pickup is scheduled for 10:30 AM.'));

  // Big Hero Banner button: Order E-Chop
  const heroOrderBtn = document.getElementById('heroOrderEChopBtn');
  if (heroOrderBtn) {
    heroOrderBtn.addEventListener('click', () => switchTab(1));
  }

  const heroBanner = document.getElementById('homeHeroBanner');
  if (heroBanner) {
    heroBanner.addEventListener('click', (e) => {
      if (e.target.tagName !== 'BUTTON') {
        switchTab(1);
      }
    });
  }

  // Promo Slider Cards (Clickable)
  const promoEChop = document.getElementById('promoEChopCard');
  if (promoEChop) promoEChop.addEventListener('click', () => switchTab(1));

  const promoEWash = document.getElementById('promoEWashCard');
  if (promoEWash) promoEWash.addEventListener('click', () => switchTab(2));

  const promoRefer = document.getElementById('promoReferCard');
  if (promoRefer) promoRefer.addEventListener('click', showReferralAlert);

  // Init Slider drag & dots
  initPromoSlider();

  // 8 Quick Service Tiles (All Clickable)
  const tileEChop = document.getElementById('tileEChop');
  if (tileEChop) tileEChop.addEventListener('click', () => switchTab(1));

  const tileEWash = document.getElementById('tileEWash');
  if (tileEWash) tileEWash.addEventListener('click', () => switchTab(2));

  const tileTrack = document.getElementById('tileTrackOrder');
  if (tileTrack) tileTrack.addEventListener('click', () => alert('📍 Live Tracker: Driver is 8 mins away for your order.'));

  const tileReferEarn = document.getElementById('tileRefer');
  if (tileReferEarn) tileReferEarn.addEventListener('click', showReferralAlert);

  const tileSupport = document.getElementById('tileSupport');
  if (tileSupport) tileSupport.addEventListener('click', () => alert('💬 Customer Support: Live chat is available 24/7.'));

  const tileQuality = document.getElementById('tileQuality');
  if (tileQuality) tileQuality.addEventListener('click', () => alert('🛡 Quality Promise: 100% satisfaction guarantee or free re-wash!'));

  const tileSchedule = document.getElementById('tileSchedule');
  if (tileSchedule) tileSchedule.addEventListener('click', () => switchTab(2));

  const tileOffers = document.getElementById('tileOffers');
  if (tileOffers) tileOffers.addEventListener('click', () => switchTab(1));

  const seeAll = document.getElementById('seeAllServices');
  if (seeAll) seeAll.addEventListener('click', (e) => {
    e.preventDefault();
    alert('📋 Showing all 8 Hemera express services.');
  });

  // Recent Activity Card (Clickable)
  const recentAct = document.getElementById('recentActivityCard');
  if (recentAct) recentAct.addEventListener('click', () => switchTab(2));

  // ===========================================
  // E-CHOP SCREEN (SCREEN 2) INTERACTION EVENTS
  // ===========================================

  const openCart = document.getElementById('openCartBtn');
  if (openCart) openCart.addEventListener('click', openCartModal);

  const floatCart = document.getElementById('floatingOrderBar');
  if (floatCart) floatCart.addEventListener('click', openCartModal);

  const locBtn = document.getElementById('locationSelectorBtn');
  if (locBtn) locBtn.addEventListener('click', openLocationModal);

  const plusBtn = document.getElementById('qtyPlusBtn');
  if (plusBtn) plusBtn.addEventListener('click', () => stepQty(1));

  const minusBtn = document.getElementById('qtyMinusBtn');
  if (minusBtn) minusBtn.addEventListener('click', () => stepQty(-1));

  const addOrder = document.getElementById('addOrderBtn');
  if (addOrder) addOrder.addEventListener('click', addJollofToCart);

  const addCircle = document.getElementById('addCircleBtn');
  if (addCircle) addCircle.addEventListener('click', addJollofToCart);

  // Category chip toggles
  document.querySelectorAll('.category-chip').forEach(c => {
    c.addEventListener('click', () => {
      document.querySelectorAll('.category-chip').forEach(x => x.classList.remove('active'));
      c.classList.add('active');
    });
  });

  // ===========================================
  // E-WASH SCREEN (SCREEN 1) INTERACTION EVENTS
  // ===========================================

  const ewashRefer = document.getElementById('ewashReferBtn');
  if (ewashRefer) ewashRefer.addEventListener('click', showReferralAlert);

  const planTx = document.getElementById('planTransactionsBtn');
  if (planTx) planTx.addEventListener('click', () => alert('📄 Standard Plan Transactions:\n• June 06, 2026: ₦17,000 (Subscribed)\n• 4 pickups completed'));

  const renewBtn = document.getElementById('renewPlanBtn');
  if (renewBtn) renewBtn.addEventListener('click', renewStandardPlan);

  const ewashPickup = document.getElementById('ewashRequestPickupBtn');
  if (ewashPickup) ewashPickup.addEventListener('click', () => alert('🧺 Request Pickup: Scheduled driver for doorstep laundry pickup.'));

  const ewashPayPer = document.getElementById('ewashPayPerOrderBtn');
  if (ewashPayPer) ewashPayPer.addEventListener('click', () => alert('🚲 Pay Per Order: Pick shirts, suits, native wear to calculate order total.'));

  const circleOrder = document.getElementById('circleOrderBtn');
  if (circleOrder) circleOrder.addEventListener('click', () => alert('📋 Order Details: 10 items currently processing at wash hub.'));

  const circleSchedule = document.getElementById('circleScheduleBtn');
  if (circleSchedule) circleSchedule.addEventListener('click', () => alert('📅 Schedule: Next pickup window selected: Tomorrow 9:00 AM - 12:00 PM.'));

  const orderHist = document.getElementById('orderHistoryItem');
  if (orderHist) orderHist.addEventListener('click', () => alert('📦 Order #239604 Details:\n• 6 Shirts, 2 Trousers, 2 Native Kaftans\n• Delivered July 05, 2026'));

  // ===========================================
  // PROFILE SCREEN & MODAL LISTENERS
  // ===========================================

  const accWallet = document.getElementById('accountWalletTile');
  if (accWallet) accWallet.addEventListener('click', fundWalletDemo);

  const accLoc = document.getElementById('accountLocationTile');
  if (accLoc) accLoc.addEventListener('click', openLocationModal);

  const accEPlan = document.getElementById('accountEPlanTile');
  if (accEPlan) accEPlan.addEventListener('click', () => alert('🥗 Dietary Preferences: Pork & Peanuts excluded.'));

  const closeCart = document.getElementById('closeCartModalBtn');
  if (closeCart) closeCart.addEventListener('click', closeAllModals);

  const closeLoc = document.getElementById('closeLocationModalBtn');
  if (closeLoc) closeLoc.addEventListener('click', closeAllModals);

  const saveLoc = document.getElementById('saveLocationBtn');
  if (saveLoc) saveLoc.addEventListener('click', saveLocation);

  const placeOrd = document.getElementById('placeOrderBtn');
  if (placeOrd) placeOrd.addEventListener('click', placeOrderDemo);
});

// Function to Switch Tabs
function switchTab(index) {
  currentTab = index;
  const views = ['view-home', 'view-echop', 'view-laundry', 'view-account'];
  
  views.forEach((id, i) => {
    const el = document.getElementById(id);
    if (el) {
      el.style.display = i === index ? 'block' : 'none';
    }
  });

  const navTabs = [
    document.getElementById('navTab0'),
    document.getElementById('navTab1'),
    document.getElementById('navTab2'),
    document.getElementById('navTab3')
  ];

  navTabs.forEach((btn, i) => {
    if (btn) {
      if (i === index) {
        btn.classList.add('active');
      } else {
        btn.classList.remove('active');
      }
    }
  });

  // Show floating cart bar only when on E-Chop (tab 1) and cartCount > 0
  const floatBar = document.getElementById('floatingOrderBar');
  if (floatBar) {
    floatBar.style.display = (index === 1 && cartCount > 0) ? 'flex' : 'none';
  }

  // Scroll app body to top on tab switch
  const body = document.getElementById('appBody');
  if (body) body.scrollTop = 0;

  if (window.lucide) window.lucide.createIcons();
}

// Stepper
function stepQty(delta) {
  itemQuantity = Math.max(1, itemQuantity + delta);
  const qtyVal = document.getElementById('qtyVal');
  if (qtyVal) qtyVal.textContent = itemQuantity;
  updateOrderTotal();
}

function updateOrderTotal() {
  const total = (itemQuantity * 4000) + 3700;
  const totalEl = document.getElementById('orderTotal');
  const grandTotalEl = document.getElementById('cartGrandTotal');
  if (totalEl) totalEl.textContent = `₦${total.toLocaleString()}`;
  if (grandTotalEl) grandTotalEl.textContent = `₦${(total + 700).toLocaleString()}`;
}

function addJollofToCart() {
  cartCount += itemQuantity;
  const badge = document.getElementById('cartBadge');
  const barCount = document.getElementById('barBadgeCount');
  if (badge) badge.textContent = cartCount;
  if (barCount) barCount.textContent = cartCount;

  const floatBar = document.getElementById('floatingOrderBar');
  if (floatBar && currentTab === 1) floatBar.style.display = 'flex';
  
  const addBtn = document.getElementById('addOrderBtn');
  if (addBtn) {
    const orig = addBtn.innerHTML;
    addBtn.innerHTML = '<span>ADDED! ✓</span>';
    addBtn.style.background = '#2D6A4F';
    setTimeout(() => {
      addBtn.innerHTML = orig;
      addBtn.style.background = '#111827';
    }, 1200);
  }
}

// Modals
function openCartModal() {
  const modal = document.getElementById('cartModal');
  if (modal) modal.style.display = 'flex';
}

function openLocationModal() {
  const modal = document.getElementById('locationModal');
  if (modal) modal.style.display = 'flex';
}

function closeAllModals() {
  document.querySelectorAll('.modal-overlay').forEach(m => m.style.display = 'none');
}

function saveLocation() {
  const lga = document.getElementById('lgaSelect').value;
  const disp = document.getElementById('displayLocation');
  const accLoc = document.getElementById('accountLocText');
  if (disp) disp.textContent = lga;
  if (accLoc) accLoc.textContent = lga;
  closeAllModals();
}

function placeOrderDemo() {
  alert('🎉 Order Placed! Mama Titi Kitchen is preparing your Party Jollof. Deducted from Hemera Wallet.');
  closeAllModals();
  cartCount = 0;
  const badge = document.getElementById('cartBadge');
  const barCount = document.getElementById('barBadgeCount');
  if (badge) badge.textContent = '0';
  if (barCount) barCount.textContent = '0';
  const floatBar = document.getElementById('floatingOrderBar');
  if (floatBar) floatBar.style.display = 'none';
}

function fundWalletDemo() {
  walletBalance += 10000;
  const accBal = document.getElementById('accountWalletVal');
  if (accBal) accBal.textContent = `₦${walletBalance.toLocaleString()}`;
  alert('💳 ₦10,000 added to your Hemera Wallet via Flutterwave mock!');
}

function showReferralAlert() {
  alert('🎁 Referral Rewards:\nShare code "SULEIMAN500" with friends. They get ₦500 off their first order and you earn ₦500 credit!');
}

function renewStandardPlan() {
  if (confirm('Renew Standard Laundry Plan for ₦17,000/month? (4 scheduled pickups + free ironing)')) {
    walletBalance -= 17000;
    alert('🎉 Standard Plan Renewed Successfully! Valid until September 28, 2026.');
  }
}

// Slidable Promo Cards Controller with Dots Sync
function initPromoSlider() {
  const slider = document.getElementById('promoSlider');
  const dots = document.querySelectorAll('#promoDots .s-dot');
  if (!slider) return;

  slider.addEventListener('scroll', () => {
    const scrollLeft = slider.scrollLeft;
    const cardWidth = 195; // card width + gap
    const activeIndex = Math.min(dots.length - 1, Math.round(scrollLeft / cardWidth));

    dots.forEach((dot, idx) => {
      dot.classList.toggle('active', idx === activeIndex);
    });
  }, { passive: true });

  dots.forEach((dot, idx) => {
    dot.addEventListener('click', () => {
      slider.scrollTo({
        left: idx * 195,
        behavior: 'smooth'
      });
    });
  });
}
