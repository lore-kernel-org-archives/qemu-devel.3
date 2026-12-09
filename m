Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631FB606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=vZ9ngDZZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGwb-0000op-Ky; Wed, 09 Dec 2026 07:38:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbGwI-0000nU-V1
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:38:31 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbGwG-0002h3-OF
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:38:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=uEIQeD+6bnrhdJBQlmcDUePHYG38U9VpvEkYQ+HLVYs=; b=vZ9ngDZZG8XWqd7OUsVY8xw1o1
 /DDXbc3hzp6SfnO7ZGFg7CmIkVnbKhE8kg1+tMg8f7Vd1NBbDbEiU4XdRFNo/bTk/o6vEfDJ7mVNy
 tFz690XTkkgseSMjoGIlvKhkpGMX1pxlzF+AgHLrT850X256XnHE5/zQDsgWeRsuP4gI6+MZq6xA9
 Jj5TkJW1Bkvt0GWpp9pIfNHJKZhNd1Yhp/4XGhrOp+pcBB+LSMTBmn3JQ0binokh63morQgl9ioIm
 EneDRDVcM/U1VN1wHH+6g1FypCjNgQheptEVpbSQiEz8+WJ9kqYHqqaPGVhGz1nVZFGTRia0H4DPa
 x946mXArNl9+DIiirAroSpF+2thsF9j2yu1c12Ofv3gx1hnoVEnsiSJsICr6fXG7FFOBI1npugz6U
 LOgBJd9nq33Fq//E1Qz2VR7JubPmINr5g2+tqPZO0p/Lb1u6p5D9foemqSvZ+LwdUdf6xSB+Sl3Rv
 liKoKMdtJUhOnr6TdZMHfovIbanCYMQ0kQzBu8X35rkFVydqpX7Lm4RCoVgZddCHpOmgLlQi+U2Z+
 55yGj2CgpxfDrTPppFBpXtkVo875Z83qlEEwxGUwKZP+UNCJRxRoTfMg7Yt3WkACnsCclQrQkLd20
 ZqtkRch4XCTaM+Ypg0V2DzBD/5lu7bJ3QHSehXlE4=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org, Niklas Gollenstede <gollenstede@ibr.cs.tu-bs.de>
Cc: Greg Kurz <groug@kaod.org>
Subject: Re: [PATCH 2/2] tests/qtest/virtio-9p: test non-readable but
 traversable directories
Date: Wed, 09 Dec 2026 13:38:25 +0100
Message-ID: <2024313.taCxCBeP46@weasel>
In-Reply-To: <20261109155503.2530430-3-gollenstede@ibr.cs.tu-bs.de>
References: <20261109155503.2530430-1-gollenstede@ibr.cs.tu-bs.de>
 <20261109155503.2530430-3-gollenstede@ibr.cs.tu-bs.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, 9 November 2026 16:55:03 CET Niklas Gollenstede wrote:
> From: Claude <noreply@anthropic.com>

Please drop this. AIs are not allowed as patch author identity.
 
> Add two 'local' driver tests for directories that the user running QEMU
> may traverse (x) but not read (r), e.g. a host's /nix/store with mode
> 1771 that is shared with a VM:
> 
> - local/walk/unreadable_dir: such a directory inside the export
> - local/attach/unreadable_root: the export root itself is such a directory
> 
> In both cases, walking to, stat'ing and reading a known file inside the
> directory must work, while listing the directory must fail with EACCES.
> The tests are skipped if directory permissions are not enforced (e.g.
> when running as root).
> 
> Without the previous commit, both tests fail: the walk through the
> non-readable directory stops at it, and with a non-readable export root
> QEMU does not even start.
> 
> Also make the test dir cleanup restore permissions before 'rm -fr', so
> that it can remove such directories.

If this commit message was AI generated: please rewrite it manually.

> AI-used-for: code (Claude Opus 5.5)
> Signed-off-by: Niklas Gollenstede <gollenstede@ibr.cs.tu-bs.de>

Same as with previous patch: please use proper tags for this.

> ---
>  tests/qtest/libqos/virtio-9p.c |   4 +-
>  tests/qtest/virtio-9p-test.c   | 134 +++++++++++++++++++++++++++++++++
>  2 files changed, 137 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/qtest/libqos/virtio-9p.c b/tests/qtest/libqos/virtio-9p.c
> index 823756de8c..ddb5c5030b 100644
> --- a/tests/qtest/libqos/virtio-9p.c
> +++ b/tests/qtest/libqos/virtio-9p.c
> @@ -64,7 +64,9 @@ void virtio_9p_create_local_test_dir(void)
>  void virtio_9p_remove_local_test_dir(void)
>  {
>      g_assert(local_test_path != NULL);
> -    g_autofree char *cmd = g_strdup_printf("rm -fr '%s'\n",
> local_test_path); +    /* tests may have removed permissions that 'rm'
> needs */

That comment sounds awkward: we know exactly which tests require this. They 
are exactly the ones added by this patch. Unlikely that there will be more in 
future.

> +    g_autofree char *cmd = g_strdup_printf("chmod -R u+rwx '%s'; rm -fr
> '%s'\n", +                                           local_test_path,

That's a bit unclean to mix chmod() and rm -rf in one shell command here.

I know, this is "just" test code, but still, I would not add this chmod() for 
all test cases. It is only needed for these tests added by this patch. So 
better make a special cleanup handler just for these, that would after that 
chmod call the general cleanup handler afterwards.

> local_test_path); int res = system(cmd);
>      if (res < 0) {
>          /* ignore error, dummy check to prevent compiler error */
> diff --git a/tests/qtest/virtio-9p-test.c b/tests/qtest/virtio-9p-test.c
> index 22302bd2f8..390b3cc0a3 100644
> --- a/tests/qtest/virtio-9p-test.c
> +++ b/tests/qtest/virtio-9p-test.c
> @@ -1009,6 +1009,123 @@ static void fs_deep_absolute_path(void *obj, void
> *data, g_string_free(path, TRUE);
>  }
> 
> +/*
> + * Tests for directories that are traversable (x) but not readable (r) by
> the + * user running QEMU, like a Nix store directory with mode 0751 or
> 1771 shared + * with a VM by a user that is not in its group: listing such
> a directory + * must fail, but all entries with known names must still be
> accessible. + */

That really sounds like this comment was entirely AI written. :)

> +#define UNREADABLE_DIR_MODE 0111
> +#define UNREADABLE_DIR_FILE_CONTENT "known file content\n"
> +
> +/* creates "<dir>/known/file", then removes read permission from <dir> */
> +static void create_unreadable_dir(const char *dir)
> +{
> +    g_autofree char *known = g_build_filename(dir, "known", NULL);
> +    g_autofree char *file = g_build_filename(known, "file", NULL);
> +
> +    g_assert(g_mkdir_with_parents(known, 0755) == 0);
> +    g_assert(g_file_set_contents(file, UNREADABLE_DIR_FILE_CONTENT, -1,
> NULL)); +    g_assert(chmod(dir, UNREADABLE_DIR_MODE) == 0);
> +}
> +
> +/* true if the permission setup is ineffective, e.g. because we are root */
> +static bool unreadable_dir_is_readable(const char *dir)
> +{
> +    DIR *d = opendir(dir);
> +
> +    if (d) {
> +        closedir(d);
> +        return true;
> +    }
> +    g_assert_cmpint(errno, ==, EACCES);
> +    return false;
> +}
> +
> +/*
> + * Walk to and read "known/file" in the unreadable directory @dir_path
> (NULL + * for the export root), and check that the unreadable directory
> can't be + * listed.
> + */
> +static void do_unreadable_dir_checks(QVirtio9P *v9p, const char *dir_path)
> +{
> +    const uint32_t len = strlen(UNREADABLE_DIR_FILE_CONTENT);
> +    g_autofree char *buf = g_malloc0(len + 1);
> +    g_autofree char *file_path =
> +        g_build_filename(dir_path ? dir_path : "", "known/file", NULL);
> +    struct v9fs_attr attr;
> +    uint32_t fid_dir, fid_file, count;
> +    uint16_t nwqid;
> +
> +    /* the unreadable dir itself can be walked to and stat'ed ... */
> +    fid_dir = twalk({ .client = v9p, .fid = 0, .path = dir_path }).newfid;
> +    tgetattr({
> +        .client = v9p, .fid = fid_dir, .request_mask = P9_GETATTR_BASIC,
> +        .rgetattr.attr = &attr
> +    });
> +    g_assert_cmpint(attr.mode & 07777, ==, UNREADABLE_DIR_MODE);
> +    /* ... but not opened for listing */
> +    tlopen({
> +        .client = v9p, .fid = fid_dir, .flags = O_RDONLY | O_DIRECTORY,
> +        .expectErr = EACCES
> +    });
> +
> +    /* entries with known names in it are fully accessible */
> +    /* (a partial walk is not an error on protocol level, so check nwqid)
> */ +    fid_file = twalk({
> +        .client = v9p, .fid = 0, .path = file_path,
> +        .rwalk = { .nwqid = &nwqid }
> +    }).newfid;
> +    g_assert_cmpint(nwqid, ==, dir_path ? 3 : 2);
> +    tgetattr({
> +        .client = v9p, .fid = fid_file, .request_mask = P9_GETATTR_BASIC,
> +        .rgetattr.attr = &attr
> +    });
> +    g_assert_cmpint(attr.size, ==, len);
> +    tlopen({ .client = v9p, .fid = fid_file, .flags = O_RDONLY });
> +    count = tread({
> +        .client = v9p, .fid = fid_file, .offset = 0, .count = len,
> +        .rread = { .count = &count, .data = buf }
> +    }).count;
> +    g_assert_cmpint(count, ==, len);
> +    g_assert_cmpstr(buf, ==, UNREADABLE_DIR_FILE_CONTENT);
> +}
> +
> +/* non-readable but traversable directory within the export root */
> +static void fs_walk_unreadable_dir(void *obj, void *data,
> +                                   QGuestAllocator *t_alloc)
> +{
> +    QVirtio9P *v9p = obj;
> +    v9fs_set_allocator(t_alloc);
> +    g_autofree char *dir = virtio_9p_test_path("unreadable_dir");
> +
> +    create_unreadable_dir(dir);
> +    if (unreadable_dir_is_readable(dir)) {
> +        g_test_skip("Directory permissions are not enforced (root?)");
> +        return;
> +    }
> +
> +    tattach({ .client = v9p });
> +    do_unreadable_dir_checks(v9p, "unreadable_dir");
> +}
> +
> +/* the export root itself is non-readable but traversable */
> +static void fs_attach_unreadable_root(void *obj, void *data,
> +                                      QGuestAllocator *t_alloc)
> +{
> +    QVirtio9P *v9p = obj;
> +    v9fs_set_allocator(t_alloc);
> +    g_autofree char *root = virtio_9p_test_path("");
> +
> +    if (unreadable_dir_is_readable(root)) {
> +        g_test_skip("Directory permissions are not enforced (root?)");
> +        return;
> +    }

The reason why this skip was placed here, was that this test only works as 
non-root user. Because root can always access and walk any file.

The problem: QEMU CI runs sandboxed as user root, which would make these test 
cases useless.

Therefore I suggest changing this test code by altering its opts.before setup 
for QEMU to be spawned as non privilliged user, e.g. adding something like

  -run-with user=username|uid:gid

Mabye "nobody" could be used instead? It's a bit problematic, since QEMU's 
tests are run by a variety of systems, probably we can't make this working for 
all of them (i.e. skipping those then), but still better then the current test 
code here, which would not work for any CI targeted system.

/Christian

> +
> +    tattach({ .client = v9p });
> +    do_unreadable_dir_checks(v9p, NULL);
> +}
> +
>  static void fs_local_xattr_limit_default(void *obj, void *data,
>                                           QGuestAllocator *t_alloc)
>  {
> @@ -1070,6 +1187,18 @@ static void *assign_9p_local_driver(GString
> *cmd_line, void *arg) return arg;
>  }
> 
> +static void *assign_9p_local_driver_unreadable_root(GString *cmd_line,
> +                                                   void *arg)
> +{
> +    g_autofree char *root = NULL;
> +
> +    assign_9p_local_driver_with_args(cmd_line, NULL);
> +    /* must be set up before QEMU opens the export root */
> +    root = virtio_9p_test_path("");
> +    create_unreadable_dir(root);
> +    return arg;
> +}
> +
>  static void *local_max_xattr_custom_opt(GString *cmd_line, void *arg)
>  {
>      assign_9p_local_driver_with_args(cmd_line, "max_xattr=100");
> @@ -1140,6 +1269,8 @@ static void register_virtio_9p_test(void)
>                   &opts);
>      qos_add_test("local/deep_absolute_path", "virtio-9p",
>                   fs_deep_absolute_path, &opts);
> +    qos_add_test("local/walk/unreadable_dir", "virtio-9p",
> +                 fs_walk_unreadable_dir, &opts);
>      qos_add_test("local/xattr_limit/default", "virtio-9p",
>                   fs_local_xattr_limit_default, &opts);
>      opts.before = local_max_xattr_custom_opt;
> @@ -1148,6 +1279,9 @@ static void register_virtio_9p_test(void)
>      opts.before = local_max_xattr_unlimited_opt;
>      qos_add_test("local/xattr_limit/unlimited", "virtio-9p",
>                   fs_local_xattr_limit_unlimited, &opts);
> +    opts.before = assign_9p_local_driver_unreadable_root;
> +    qos_add_test("local/attach/unreadable_root", "virtio-9p",
> +                 fs_attach_unreadable_root, &opts);
>  }
> 
>  libqos_init(register_virtio_9p_test);
> --
> 2.54.0



