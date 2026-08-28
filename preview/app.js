// State Variables
let walletBalance = 65000;
let lockedBalance = 0;
let cartCount = 2;
let itemQuantity = 1;
let selectedDuration = 7;
let hasActiveEPlan = false;
let hasActiveLaundry = false;
let currentTab = 0; // 0 = Home, 1 = E-Chop, 2 = Laundry, 3 = Account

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

  // 5. Home Screen Action Listeners
  const homeEPlan = document.getElementById('homeEPlanBtn');
  if (homeEPlan) homeEPlan.addEventListener('click', openEPlanFlow);

  const noActivePlan = document.getElementById('homeNoActivePlan');
  if (noActivePlan) noActivePlan.addEventListener('click', openEPlanFlow);

  const referBtn = document.getElementById('referBtn');
  if (referBtn) referBtn.addEventListener('click', () => alert('🎁 Share your referral code with friends and earn ₦500 credit each!'));

  // Carousel slide buttons
  const carPickup = document.getElementById('carouselRequestPickup');
  if (carPickup) carPickup.addEventListener('click', () => switchTab(2));

  const carEChop = document.getElementById('carouselEChop');
  if (carEChop) carEChop.addEventListener('click', () => switchTab(1));

  const carEPlan = document.getElementById('carouselEPlan');
  if (carEPlan) carEPlan.addEventListener('click', openEPlanFlow);

  const carWallet = document.getElementById('carouselWallet');
  if (carWallet) carWallet.addEventListener('click', fundWalletDemo);

  // Touch swipe for carousel
  initCarouselSwipe();

  // 6. E-Chop Screen Listeners
  const echopEPlan = document.getElementById('echopEPlanBtn');
  if (echopEPlan) echopEPlan.addEventListener('click', openEPlanFlow);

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

  // 7. Laundry Screen Listeners
  const laundrySub = document.getElementById('laundrySubscribeBtn');
  if (laundrySub) laundrySub.addEventListener('click', openLaundryPlanModal);

  const laundryMyPlan = document.getElementById('laundryMyPlanBtn');
  if (laundryMyPlan) laundryMyPlan.addEventListener('click', openLaundryPlanModal);

  const laundryPayPer = document.getElementById('laundryPayPerOrderBtn');
  if (laundryPayPer) laundryPayPer.addEventListener('click', openLaundryItemPicker);

  // 8. Account Screen Listeners
  const accWallet = document.getElementById('accountWalletTile');
  if (accWallet) accWallet.addEventListener('click', fundWalletDemo);

  const accLoc = document.getElementById('accountLocationTile');
  if (accLoc) accLoc.addEventListener('click', openLocationModal);

  const accEPlan = document.getElementById('accountEPlanTile');
  if (accEPlan) accEPlan.addEventListener('click', openEPlanFlow);

  // 9. Wizard Step Listeners
  const toStep2 = document.getElementById('wizardToStep2Btn');
  if (toStep2) toStep2.addEventListener('click', () => goToWizardStep(2));

  const backToStep1 = document.getElementById('wizardBackToStep1Btn');
  if (backToStep1) backToStep1.addEventListener('click', () => goToWizardStep(1));

  const toStep3 = document.getElementById('wizardToStep3Btn');
  if (toStep3) toStep3.addEventListener('click', () => goToWizardStep(3));

  const actEPlan = document.getElementById('activateEPlanBtn');
  if (actEPlan) actEPlan.addEventListener('click', activateEPlan);

  const dur1 = document.getElementById('dur1w');
  if (dur1) dur1.addEventListener('click', () => selectDuration(7));

  const dur2 = document.getElementById('dur2w');
  if (dur2) dur2.addEventListener('click', () => selectDuration(14));

  // Chip toggles in wizard
  document.querySelectorAll('.chip').forEach(chip => {
    chip.addEventListener('click', () => chip.classList.toggle('active'));
  });

  // Modal Closes
  const closeWiz = document.getElementById('closeWizardModalBtn');
  if (closeWiz) closeWiz.addEventListener('click', closeAllModals);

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

  // Show floating cart bar only when on E-Chop and cart > 0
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

// E-Plan Wizard Flow
function openEPlanFlow() {
  goToWizardStep(1);
  const modal = document.getElementById('ePlanWizardModal');
  if (modal) modal.style.display = 'flex';
  if (window.lucide) window.lucide.createIcons();
}

function goToWizardStep(step) {
  document.getElementById('wizardStep1').style.display = step === 1 ? 'block' : 'none';
  document.getElementById('wizardStep2').style.display = step === 2 ? 'block' : 'none';
  document.getElementById('wizardStep3').style.display = step === 3 ? 'block' : 'none';

  const titles = {
    1: 'E-Plan: Step 1 of 3 (Budget & Windows)',
    2: 'E-Plan: Step 2 of 3 (Dietary Rules)',
    3: 'E-Plan: Step 3 of 3 (Review & Lock Wallet)'
  };
  const titleEl = document.getElementById('wizardTitle');
  if (titleEl) titleEl.textContent = titles[step];

  if (step === 3) {
    const val = parseInt(document.getElementById('lockAmountInput').value) || 25000;
    document.getElementById('reviewLockVal').textContent = `₦${val.toLocaleString()}`;
    document.getElementById('summaryAmount').textContent = `₦${val.toLocaleString()}`;
    document.getElementById('summaryDur').textContent = `${selectedDuration === 7 ? '1 Week' : '2 Weeks'} (~${selectedDuration === 7 ? '4-6' : '8-12'} meals)`;
  }
}

function selectDuration(days) {
  selectedDuration = days;
  document.getElementById('dur1w').classList.toggle('active', days === 7);
  document.getElementById('dur2w').classList.toggle('active', days === 14);
}

function activateEPlan() {
  const amount = parseInt(document.getElementById('lockAmountInput').value) || 25000;
  if (walletBalance < amount) {
    alert('Insufficient wallet balance! Please fund your wallet first.');
    return;
  }

  walletBalance -= amount;
  lockedBalance += amount;
  hasActiveEPlan = true;

  updateWalletDisplays();
  closeAllModals();

  // Toggle plan cards on home screen
  const noActivePlan = document.getElementById('homeNoActivePlan');
  const activePlan = document.getElementById('homeActivePlan');
  const remainingEl = document.getElementById('homePlanRemaining');
  if (noActivePlan) noActivePlan.style.display = 'none';
  if (activePlan) activePlan.style.display = 'block';
  if (remainingEl) remainingEl.textContent = `₦${amount.toLocaleString()}`;

  alert(`🎉 Success! ₦${amount.toLocaleString()} has been locked. Your E-Plan surprise meal deliveries are now active!`);
  switchTab(0);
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
  updateWalletDisplays();
  alert('💳 ₦10,000 added to your Hemera Wallet via Flutterwave mock!');
}

function openLaundryPlanModal() {
  if (confirm('Subscribe to Basic Wash & Fold Plan (₦17,000/month)?')) {
    walletBalance -= 17000;
    hasActiveLaundry = true;
    updateWalletDisplays();
    const badge = document.getElementById('laundryBadgeStatus');
    const title = document.getElementById('laundryBannerTitle');
    const desc = document.getElementById('laundryBannerDesc');
    const btn = document.getElementById('laundrySubscribeBtn');
    
    if (badge) {
      badge.textContent = 'ACTIVE PLAN';
      badge.style.background = '#2D6A4F';
    }
    if (title) title.textContent = 'Basic Wash & Fold (Active)';
    if (desc) desc.textContent = '4 scheduled pickups remaining this month. Free ironing & delivery.';
    if (btn) btn.style.display = 'none';

    alert('🎉 Subscribed! You can now schedule doorstep pickups with zero checkout fees.');
  }
}

function openLaundryItemPicker() {
  alert('Opening Laundry Item Selector: Pick Shirts, Suits, Agbada & Trousers to schedule pickup.');
}

function updateWalletDisplays() {
  const homeBal = document.getElementById('homeWalletBalance');
  const accBal = document.getElementById('accountWalletVal');
  const lockedNote = document.getElementById('homeLockedNote');
  const lockedText = document.getElementById('homeLockedText');

  if (homeBal) homeBal.textContent = `₦${walletBalance.toLocaleString()}`;
  if (accBal) accBal.textContent = `₦${walletBalance.toLocaleString()}`;

  if (lockedBalance > 0 && lockedNote && lockedText) {
    lockedNote.style.display = 'flex';
    lockedText.textContent = `₦${lockedBalance.toLocaleString()} locked in active E-Plan`;
  }
}

// Swipeable Carousel Controller
let currentSlide = 0;
const totalSlides = 4;

function initCarouselSwipe() {
  const container = document.getElementById('homeCarousel');
  const track = document.getElementById('carouselTrack');
  const dots = document.querySelectorAll('#carouselDots .dot');

  if (!container || !track) return;

  let startX = 0;
  let currentX = 0;
  let isDragging = false;

  // Touch Events
  container.addEventListener('touchstart', (e) => {
    startX = e.touches[0].clientX;
    isDragging = true;
  }, { passive: true });

  container.addEventListener('touchmove', (e) => {
    if (!isDragging) return;
    currentX = e.touches[0].clientX;
  }, { passive: true });

  container.addEventListener('touchend', () => {
    if (!isDragging) return;
    isDragging = false;
    const diff = startX - currentX;
    if (Math.abs(diff) > 40) {
      if (diff > 0 && currentSlide < totalSlides - 1) {
        goToSlide(currentSlide + 1);
      } else if (diff < 0 && currentSlide > 0) {
        goToSlide(currentSlide - 1);
      }
    }
  });

  // Mouse Drag Events for Desktop
  container.addEventListener('mousedown', (e) => {
    startX = e.clientX;
    isDragging = true;
  });

  window.addEventListener('mouseup', (e) => {
    if (!isDragging) return;
    isDragging = false;
    const diff = startX - e.clientX;
    if (Math.abs(diff) > 40) {
      if (diff > 0 && currentSlide < totalSlides - 1) {
        goToSlide(currentSlide + 1);
      } else if (diff < 0 && currentSlide > 0) {
        goToSlide(currentSlide - 1);
      }
    }
  });

  // Clickable dots
  dots.forEach((dot, idx) => {
    dot.addEventListener('click', () => goToSlide(idx));
  });
}

function goToSlide(index) {
  currentSlide = index;
  const track = document.getElementById('carouselTrack');
  const dots = document.querySelectorAll('#carouselDots .dot');

  if (track) {
    track.style.transform = `translateX(-${currentSlide * 25}%)`;
  }

  dots.forEach((dot, idx) => {
    dot.classList.toggle('active', idx === currentSlide);
  });
}

