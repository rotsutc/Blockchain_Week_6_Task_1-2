# 🚀 NFT Minting DApp - Hướng Dẫn Chạy Nhanh

Ứng dụng mint và quản lý NFT trên blockchain với React + Hardhat + IPFS.

---

## ⚡ CHẠY ỨNG DỤNG (3 BƯỚC)

### **Bước 1: Cài đặt dependencies**

```powershell
# Cài đặt cho smart contract
npm install

# Cài đặt cho frontend
cd frontend
npm install
cd ..
```

### **Bước 2: Chạy Hardhat Node (Terminal #1)**

Mở PowerShell và chạy:

```powershell
npx hardhat node
```

**⚠️ GIỮ terminal này chạy suốt - KHÔNG đóng!**

Bạn sẽ thấy 20 test accounts, mỗi account có 10000 ETH. Copy **Account #0** private key:
```
0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
```

### **Bước 3: Deploy Contract & Chạy Frontend (Terminal #2)**

Mở PowerShell mới:

```powershell
# Deploy contract lên localhost
npx hardhat run scripts/deploy.js --network localhost

# Copy contract ABI
Copy-Item artifacts/contracts/MyNFT.sol/MyNFT.json frontend/src/contracts/MyNFT.json

# Chạy frontend
cd frontend
npm run dev
```

✅ App chạy tại: **http://localhost:3000**

---

## 🦊 CẤU HÌNH METAMASK

### **1. Thêm Network Localhost:**

- Mở MetaMask → Click dropdown network → **Add network** → **Add network manually**
- Điền thông tin:
  - **Network Name:** `Localhost 8545`
  - **RPC URL:** `http://127.0.0.1:8545`
  - **Chain ID:** `1337`
  - **Currency:** `ETH`
- Click **Save**

### **2. Import Account Test (có 10000 ETH):**

- Click icon account → **Add account** → **Import account**
- Chọn type: **Private Key**
- Paste: `0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80`
- Click **Import**

### **3. Chuyển sang Network Localhost 8545:**

- Click dropdown network → Chọn **Localhost 8545**
- Reload trang web (F5)

---

## 🎨 SỬ DỤNG ỨNG DỤNG

1. **Kết nối ví:** Click "Kết nối ví" và chọn account đã import
2. **Mint NFT:**
   - Nhập tên NFT
   - Nhập mô tả
   - Chọn ảnh (PNG, JPG, GIF - max 10MB)
   - Click "Mint NFT"
   - Xác nhận transaction trong MetaMask
3. **Xem Gallery:** NFT đã mint sẽ hiển thị ngay

---

## 📝 LƯU Ý

- ⚠️ Private key trên CHỈ dùng test local - KHÔNG gửi tiền thật vào!
- 🔄 Mỗi lần restart Hardhat node phải deploy lại contract
- 🖼️ Tải ảnh NFT từ [Unsplash](https://unsplash.com) hoặc [Pexels](https://pexels.com)
- 📦 File `.env` trong `frontend/` đã có sẵn Pinata API keys

---

## 🛠️ CÔNG NGHỆ

- **Smart Contract:** Solidity, Hardhat, OpenZeppelin ERC-721
- **Frontend:** React, Vite, Tailwind CSS, Ethers.js
- **Storage:** Pinata IPFS

---

**Chúc bạn thành công! 🎉**
