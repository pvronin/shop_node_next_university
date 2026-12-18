"use client";

import { useState } from "react";

export default function ProductImage({ src, alt, className }) {
  const [imageSrc, setImageSrc] = useState(src);
  const [failed, setFailed] = useState(false);

  return (
    <img
      src={failed ? "/images/placeholder.png" : imageSrc}
      alt={alt || ""}
      className={className}
      loading="lazy"
      onError={() => setFailed(true)}
    />
  );
}
