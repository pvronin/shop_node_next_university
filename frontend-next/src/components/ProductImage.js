"use client";

import { useEffect, useState } from "react";

const FALLBACK_IMAGE = "/images/products/placeholder.svg";

export default function ProductImage({ src, alt, className, title, loading = "lazy" }) {
  const [imageSrc, setImageSrc] = useState(src || FALLBACK_IMAGE);

  useEffect(() => {
    setImageSrc(src || FALLBACK_IMAGE);
  }, [src]);

  const handleError = () => {
    setImageSrc((currentSrc) =>
      currentSrc === FALLBACK_IMAGE ? currentSrc : FALLBACK_IMAGE
    );
  };

  return (
    <img
      src={imageSrc}
      alt={alt || ""}
      title={title}
      className={className}
      loading={loading}
      onError={handleError}
    />
  );
}
