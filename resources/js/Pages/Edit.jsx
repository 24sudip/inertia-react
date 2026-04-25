import { useForm, Head } from "@inertiajs/react";
import { useRoute } from "ziggy-js";

export default function Edit({ post }) {
    const route = useRoute();
    const { data, setData, put, errors, processing } = useForm({
        body: post.body,
    });
    function submit(e) {
        e.preventDefault();
        // put(`/posts/${post.id}`);
        put(route("posts.update", { post: post.id }));
    }
    return (
        <>
            <Head>
                <title>Edit Post</title>
                <meta
                    head-key="description"
                    name="description"
                    content="This is the edit description"
                />
            </Head>
            <h1 className="title">Edit Your Post</h1>

            <div className="w-1/2 mx-auto">
                <form onSubmit={submit}>
                    <textarea
                        rows="10"
                        value={data.body}
                        onChange={(e) => setData("body", e.target.value)}
                        className={errors.body && "!ring-red-500"}
                    ></textarea>
                    {errors.body && <p className="error">{errors.body}</p>}
                    <button className="primary-btn mt-4" disabled={processing}>
                        {processing ? "Updating..." : "Update Post"}
                    </button>
                </form>
            </div>
        </>
    );
}
