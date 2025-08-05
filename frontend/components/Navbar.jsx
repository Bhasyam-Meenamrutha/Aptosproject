import React, { useEffect } from "react";
import { Droplet, Menu, X } from "lucide-react";
import { useWallet } from "@aptos-labs/wallet-adapter-react";

function Navbar({ view, setView }) {
  const [isMenuOpen, setIsMenuOpen] = React.useState(false);
  const { account, connected, wallets, select, disconnect } = useWallet();

  useEffect(() => {
    if (connected && account?.address) {
      localStorage.setItem("walletAddress", account.address);
    } else {
      localStorage.removeItem("walletAddress");
    }
  }, [connected, account]);

  const toggleMenu = () => setIsMenuOpen(!isMenuOpen);

  const shortAddress = (addr) =>
    addr ? addr.slice(0, 6) + "..." + addr.slice(-4) : "";

  const connectWallet = () => {
    window.aptos.connect();
  };

  return (
    <nav className="navbar">
      <div className="nav-brand">
        <Droplet size={32} className="nav-logo" />
        <h1>LifeStream</h1>
      </div>

      <button className="menu-toggle" onClick={toggleMenu}>
        {isMenuOpen ? <X size={24} /> : <Menu size={24} />}
      </button>

      <div className={`nav-links ${isMenuOpen ? "active" : ""}`}>
        <button
          className={`nav-link ${view === "dashboard" ? "active" : ""}`}
          onClick={() => {
            setView("dashboard");
            setIsMenuOpen(false);
          }}
        >
          Dashboard
        </button>
        <button
          className={`nav-link ${view === "donor" ? "active" : ""}`}
          onClick={() => {
            setView("donor");
            setIsMenuOpen(false);
          }}
        >
          Donate Blood
        </button>
        <button
          className={`nav-link ${view === "recipient" ? "active" : ""}`}
          onClick={() => {
            setView("recipient");
            setIsMenuOpen(false);
          }}
        >
          Request Blood
        </button>
        <button
          className={`nav-link ${view === "matches" ? "active" : ""}`}
          onClick={() => {
            setView("matches");
            setIsMenuOpen(false);
          }}
        >
          View Matches
        </button>

        <div className="wallet-connect" style={{ marginLeft: "auto" }}>
          {connected && account ? (
            <>
              <span className="wallet-address">{shortAddress(account.address)}</span>
              <button
                onClick={() => disconnect()}
                className="wallet-btn"
                style={{ marginLeft: 10 }}
              >
                Disconnect
              </button>
            </>
          ) : (
            <button onClick={connectWallet} className="wallet-btn">
              Connect Wallet
            </button>
          )}
        </div>
      </div>
    </nav>
  );
}

export default Navbar;
