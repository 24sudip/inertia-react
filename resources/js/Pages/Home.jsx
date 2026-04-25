import { Head, Link, usePage } from "@inertiajs/react";
import { useRoute } from "ziggy-js";
import { useState } from "react";

export default function Home({ posts }) {
    const route = useRoute();
    const { flash } = usePage().props;
    const { component } = usePage();
    const [flashMsg, setFlashMsg] = useState(flash.message);
    setTimeout(() => {
        setFlashMsg(null);
    }, 2000);
    return (
        <>
            {/* <Head>
                <title>{component.title || "Home"}</title>
            </Head> */}
            <Head title={component.title || "Home"} />
            <h1 className="title">Hello {posts.total} posts</h1>
            {flashMsg && (
                <div className="absolute top-24 right-6 bg-rose-500 shadow-lg text-sm text-white p-2 rounded-md">
                    {flashMsg}
                </div>
            )}
            {flash.success && (
                <div className="absolute top-24 right-6 bg-green-500 shadow-lg text-sm text-white p-2 rounded-md">
                    {flash.success}
                </div>
            )}
            <div>
                {posts.data.map((post) => (
                    <div key={post.id} className="p-4 border-b">
                        <div className="text-sm text-slate-600 flex gap-2">
                            <span>Posted on:</span>
                            <span>
                                {new Date(post.created_at).toLocaleTimeString()}
                            </span>
                        </div>
                        <p className="font-medium">{post.body}</p>
                        {/* <Link href={`/posts/${post.id}`} className="text-link">
                            Read More...
                        </Link> */}
                        <Link
                            href={route("posts.show", post.id)}
                            className="text-link"
                        >
                            Read More...
                        </Link>
                    </div>
                ))}
            </div>
            <div className="py-12 px-4">
                {posts.links.map((link) =>
                    link.url ? (
                        <Link
                            key={link.label}
                            href={link.url}
                            className={`p-1 mx-1 ${link.active ? "text-blue-500 font-bold" : ""}`}
                        >
                            {link.label}
                        </Link>
                    ) : (
                        <span
                            key={link.label}
                            className="p-1 mx-1 text-slate-300"
                        >
                            {link.label}
                        </span>
                    ),
                )}
            </div>
            {/* <div className="py-12 px-4">
                {posts.links.map((link) => (
                    <Link
                        key={link.label}
                        href={link.url}
                        dangerouslySetInnerHTML={{ __html: link.label }}
                        className={`p-1 mx-1 ${link.active ? "text-blue-500 font-bold" : ""}`}
                    />
                ))}
            </div> */}
        </>
    );
}
