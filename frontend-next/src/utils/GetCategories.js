const GetCategories = async () => {
    const apiUrl = process.env.NEXT_PUBLIC_BACKEND_API || "http://localhost:8000";

    try {
        const res = await fetch(`${apiUrl}/api/products/categories`, {
            next: { revalidate: 33 }
        });

        if (!res.ok) return [];

        const categories = await res.json();
        return Array.isArray(categories) ? categories : [];
    } catch (error) {
        console.error("Get categories error:", error);
        return [];
    }
};

export default GetCategories;
