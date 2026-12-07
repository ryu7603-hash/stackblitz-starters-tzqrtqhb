import { site } from "../lib/site";

// 診断結果をシェアしてもらい、友だちを診断ページへ呼び込む（拡散の入口）
export default function ShareButtons({ typeName }: { typeName: string }) {
  const url = `${site.url}/shindan`;
  const text = `醤油タイプ診断の結果、わたしは「${typeName}」タイプでした。3問・10秒で分かります`;
  const xHref = `https://x.com/intent/post?text=${encodeURIComponent(
    text
  )}&url=${encodeURIComponent(url)}&hashtags=${encodeURIComponent("醤油タイプ診断")}`;
  const lineHref = `https://social-plugins.line.me/lineit/share?url=${encodeURIComponent(
    url
  )}&text=${encodeURIComponent(text)}`;

  return (
    <section className="mt-6 text-center">
      <p className="font-bold text-amber-900">
        家族や友だちは何タイプ？ 結果をシェアして比べてみよう
      </p>
      <div className="mt-3 flex gap-3 justify-center">
        <a
          href={xHref}
          target="_blank"
          rel="noopener"
          className="bg-black text-white font-bold px-5 py-3 rounded-lg hover:opacity-80"
        >
          Xでシェア
        </a>
        <a
          href={lineHref}
          target="_blank"
          rel="noopener"
          className="bg-[#06C755] text-white font-bold px-5 py-3 rounded-lg hover:opacity-80"
        >
          LINEで送る
        </a>
      </div>
    </section>
  );
}
