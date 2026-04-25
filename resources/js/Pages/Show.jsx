import { Link, useForm } from "@inertiajs/react";
import { useRoute } from "ziggy-js";

export default function Show({post}) {
    const { delete: destroy } = useForm();
    const route = useRoute();
    function submit(e) {
        e.preventDefault();
        destroy(route('posts.destroy', post.id));
        // destroy(`/posts/${post.id}`);
    }
    return (
        <>
            <div className="p-4 border-b">
                <div className="text-sm text-slate-600 flex gap-2">
                    <span>Posted on:</span>
                    <span>
                        {new Date(post.created_at).toLocaleTimeString()}
                    </span>
                </div>
                <p className="font-medium">{post.body}</p>
                <div className="flex items-center justify-end gap-2">
                    <form onSubmit={submit}>
                        <button className="bg-red-500 text-white px-4 py-1 rounded-md text-sm hover:bg-red-600">
                            Delete
                        </button>
                    </form>
                    {/* <Link href={`/posts/${post.id}/edit`} className="bg-green-500 text-white px-4 py-1 rounded-md text-sm hover:bg-green-600">
                        Edit
                    </Link> */}
                    <Link href={route('posts.edit', post.id)} className="bg-green-500 text-white px-4 py-1 rounded-md text-sm hover:bg-green-600">
                        Edit
                    </Link>
                </div>
            </div>
        </>
    );
}
