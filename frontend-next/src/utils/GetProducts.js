const apiUrl = process.env.NEXT_PUBLIC_BACKEND_API || "http://localhost:8000";

const emptyResult = {
    products: [],
    pagination: {
        totalcount: 0,
        page: 1,
        limit: 12,
        totalPages: 0
    }
};

export default async function GetProducts(querystring) {
    try {
        const res = await fetch(`${apiUrl}/api/products/?${querystring}`);
        if (!res.ok) return emptyResult;

        const data = await res.json();
        return {
            products: Array.isArray(data.products) ? data.products : [],
            pagination: data.pagination || emptyResult.pagination
        };
    } catch (error) {
        console.error("Get products error:", error);
        return emptyResult;
    }
}
