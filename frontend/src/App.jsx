import { useEffect, useState } from "react";

const apiBaseUrl = import.meta.env.VITE_API_BASE_URL ?? "http://localhost:3000";

export default function App() {
  const [health, setHealth] = useState({ state: "checking" });

  useEffect(() => {
    const controller = new AbortController();

    fetch(`${apiBaseUrl}/api/health`, { signal: controller.signal })
      .then(async (response) => {
        if (!response.ok) {
          throw new Error(`Backend returned HTTP ${response.status}`);
        }
        return response.json();
      })
      .then((data) => setHealth({ state: "online", timestamp: data.timestamp }))
      .catch((error) => {
        if (error.name !== "AbortError") {
          setHealth({ state: "offline", message: error.message });
        }
      });

    return () => controller.abort();
  }, []);

  const statusText = {
    checking: "Đang kiểm tra",
    online: "Đang hoạt động",
    offline: "Không kết nối được",
  }[health.state];

  return (
    <main className="page">
      <section className="card" aria-labelledby="page-title">
        <p className="eyebrow">HI FRIENDZ · PHASE 1</p>
        <h1 id="page-title">AI Apartment Finder</h1>
        <p className="intro">
          Nền tảng tìm kiếm căn hộ dịch vụ bằng hình ảnh đang được khởi tạo.
        </p>
        <div className={`health health--${health.state}`} role="status">
          <span className="health__dot" aria-hidden="true" />
          <span>Backend API: {statusText}</span>
        </div>
        {health.state === "offline" && (
          <p className="error">Chi tiết: {health.message}</p>
        )}
        {health.timestamp && (
          <p className="timestamp">
            Kiểm tra lúc: {new Date(health.timestamp).toLocaleString()}
          </p>
        )}
        <p className="note">
          Giai đoạn này chỉ có health check; chưa có dữ liệu căn hộ hoặc tìm
          kiếm hình ảnh.
        </p>
      </section>
    </main>
  );
}
