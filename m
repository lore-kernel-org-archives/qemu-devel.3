Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557C8606A33A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=UzxJPXvz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTmv-00052c-76; Tue, 01 Dec 2026 14:45:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <a3c85bddffe1fd4f6d2030f3a475b8d8e25f9f2a@kylie.crudebyte.com>)
 id 1xYTmr-00052J-Mf; Tue, 01 Dec 2026 14:45:13 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <a3c85bddffe1fd4f6d2030f3a475b8d8e25f9f2a@kylie.crudebyte.com>)
 id 1xYTmp-0001dG-Gb; Tue, 01 Dec 2026 14:45:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=i1kpTZgDzUbR/A6tQIqkYATHo4TORVNkeH3QWOT2ur4=; b=UzxJP
 Xvzz3sAs5DE8MqiKAAxXZzQuLgQAA6EFQzAlOWXxqBPRhpl7nffB2/u6yuOBpI+gGiwoGBRj4ccfK
 v+AUEWYyZFhPN2ncc/XZHgub5BIN+rarzfGrxWwDCaMNXZc8GcENiZUoNCID2KNEZY8nlPPAIijcQ
 sUkhXTGYXk28EZVpffmXipK48qYb6ktIB16ohtbFBZP47Yr6VvNjNkTiT5TWvRA1beKEbE/lFEYs1
 ZdBZB8pQqztA5JD9CUtSP5op8jV+/UUtsfl+t0Uvl3TRsRJnTXcaCF90euUC1VQrlzibV2TleNOf1
 f25dIh7jHrScC1iGQImC8bExJWJ11ifA//111MP2d0psgZe5BQ6gkgn8R/vo9Dn5b4oIJlwUx4oNw
 L35EAPW4NPLGHRVoy8KNFojsTuI6HTytLStheWCmzRVhgn0lxdwITLwai4T8DPf66pUX91QQFSxOT
 YTvw5LPdvuqkJyCLdt759Utuvug+n3pwqRvMS0atMQbconHErZqNiJQ/nGhnQyCc0N4FAcuOG0yPQ
 fooUgref8aeqHaA2hTw+/fBkWNdDO5k0IKa3njjy/Hcw9tAt6ZSEkS6jkm1CLG/DZfb4Hpbv0sGYI
 sTAC6HsbPQUSeLDj9Du97aOH5hSaIMELi3/NNS7yXsPR8MF9hiScT/PTZ4YQ6k=;
Message-ID: <a3c85bddffe1fd4f6d2030f3a475b8d8e25f9f2a.1796153898.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1796153898.git.qemu_oss@crudebyte.com>
References: <cover.1796153898.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Tue, 1 Dec 2026 20:36:15 +0100
Subject: [PATCH v2 1/7] hw/9pfs: make FID type assignment atomic across yields
To: qemu-devel@nongnu.org,
    qemu-stable@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=a3c85bddffe1fd4f6d2030f3a475b8d8e25f9f2a@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Request types that assign a semantic type to an untyped FID, currently:

  (Request Type) -> (Handler Function)
  ==================================
  - Topen/Tlopen -> v9fs_open()
  - Tlcreate     -> v9fs_lcreate()
  - Tcreate      -> v9fs_create()
  - Txattrwalk   -> v9fs_xattrwalk()

already verify that the FID is untyped (fid_type == P9_FID_NONE) at the
beginning of their handler, and eventually assign fidp->fid_type once the
asynchronous fs driver operation(s) succeeded.

However, as this overall operation spans several thread hops between check
and type assignment (without re-checking the type), a concurrent request
that intends to change the type (of the same FID) may cause a race
condition (TOCTOU), eventually allowing a guest-controlled (union
V9fsFidOpenState) type confusion.

Fix this by introducing an intermediate FID type state P9_FID_PENDING,
which is assigned early on main thread to temporarily mark the FID as
"in transition" to its final, real FID type. This prevents other requests
from concurrently changing the FID type while OTOH distinguishing it
from a real FID type, which in turn prevents access to undefined union
payload.

Once the overall FID type operation completed successfully on the request
handler, which may involve several fs driver operations on background
worker threads, the FID is then assigned its final, real FID type, which
eventually unlocks access to the FID type dependent union payload by other
requests.

This changes the FID state machine from:

  P9_FID_NONE (start) ---> ( P9_FID_FILE |
                             P9_FID_DIR  |
                             P9_FID_XATTR )

to now:

  P9_FID_NONE (start) ---> P9_FID_PENDING ---> ( P9_FID_FILE |
       ^                        |                P9_FID_DIR  |
       |                        |                P9_FID_XATTR )
       |                        |
       +------------------------+

The fallback from "pending" to "none" happens if an error occurs during
the overall FID type assignment operation.

Like before though, there is still no return to "none" once a real FID
type had been assigned, because the 9p protocol only allows to Tclunk a
FID which destroys the FID (end of life).

Fixes: d62dbb51f76d ("virtio-9p: Add fidtype so that we can do type specific operation")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4664
Reported-by: Ken Hsu <https://gitlab.com/96baws69>
Reported-by: Rick de Jager <https://gitlab.com/rick219>
Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 hw/9pfs/9p.c | 55 +++++++++++++++++++++++++++++++++++++++++++++++++---
 hw/9pfs/9p.h | 21 ++++++++++++++++++++
 2 files changed, 73 insertions(+), 3 deletions(-)

diff --git a/hw/9pfs/9p.c b/hw/9pfs/9p.c
index 730d1279bb..7117a73747 100644
--- a/hw/9pfs/9p.c
+++ b/hw/9pfs/9p.c
@@ -672,6 +672,44 @@ static void coroutine_fn virtfs_reset(V9fsPDU *pdu)
     s->ctx.xattr_fid_count = 0;
 }
 
+/*
+ * Claim a FID type change for a yet untyped FID.
+ *
+ * This function must be called on main thread only. It sets the FID type as
+ * "pending", to prevent further concurrent mutations of the FID type dependent
+ * union payload, until that union payload was fully defined by the request
+ * handler, which may span several thread hops.
+ *
+ * Returns true if the FID type change was claimed successfully, false if a
+ * FID type change has already been claimed or a real FID type assigned.
+ *
+ * Since "pending" is just a transitional state: If the claim succeeded, the
+ * request must then eventually either change to the real FID type once the
+ * overall operation completed successfully, or call v9fs_fid_type_unclaim()
+ * if the overall FID type assignment operation failed for some reason.
+ */
+static bool v9fs_fid_type_claim(V9fsFidState *fidp)
+{
+    if (fidp->fid_type != P9_FID_NONE) {
+        return false;
+    }
+    fidp->fid_type = P9_FID_PENDING;
+    return true;
+}
+
+/*
+ * Drop the previously claimed FID type change. This must be called by the
+ * request handler on error case, i.e. if it failed to assign the final real
+ * FID type.
+ */
+static void v9fs_fid_type_unclaim(V9fsFidState *fidp)
+{
+    /* intentionally inert on real FID types: simplifies error-case handling */
+    if (fidp->fid_type == P9_FID_PENDING) {
+        fidp->fid_type = P9_FID_NONE;
+    }
+}
+
 #define P9_QID_TYPE_DIR         0x80
 #define P9_QID_TYPE_SYMLINK     0x02
 
@@ -2153,7 +2191,7 @@ static void coroutine_fn v9fs_open(void *opaque)
         err = -ENOENT;
         goto out_nofid;
     }
-    if (fidp->fid_type != P9_FID_NONE) {
+    if (!v9fs_fid_type_claim(fidp)) {
         err = -EINVAL;
         goto out;
     }
@@ -2213,6 +2251,7 @@ static void coroutine_fn v9fs_open(void *opaque)
     trace_v9fs_open_return(pdu->tag, pdu->id,
                            qid.type, qid.version, qid.path, iounit);
 out:
+    v9fs_fid_type_unclaim(fidp);
     put_fid(pdu, fidp);
 out_nofid:
     pdu_complete(pdu, err);
@@ -2249,7 +2288,7 @@ static void coroutine_fn v9fs_lcreate(void *opaque)
         err = -ENOENT;
         goto out_nofid;
     }
-    if (fidp->fid_type != P9_FID_NONE) {
+    if (!v9fs_fid_type_claim(fidp)) {
         err = -EINVAL;
         goto out;
     }
@@ -2282,6 +2321,7 @@ static void coroutine_fn v9fs_lcreate(void *opaque)
     trace_v9fs_lcreate_return(pdu->tag, pdu->id,
                               qid.type, qid.version, qid.path, iounit);
 out:
+    v9fs_fid_type_unclaim(fidp);
     put_fid(pdu, fidp);
 out_nofid:
     pdu_complete(pdu, err);
@@ -2965,7 +3005,7 @@ static void coroutine_fn v9fs_create(void *opaque)
         err = -EINVAL;
         goto out_nofid;
     }
-    if (fidp->fid_type != P9_FID_NONE) {
+    if (!v9fs_fid_type_claim(fidp)) {
         err = -EINVAL;
         goto out;
     }
@@ -3115,6 +3155,7 @@ static void coroutine_fn v9fs_create(void *opaque)
     trace_v9fs_create_return(pdu->tag, pdu->id,
                              qid.type, qid.version, qid.path, iounit);
 out:
+    v9fs_fid_type_unclaim(fidp);
     put_fid(pdu, fidp);
 out_nofid:
    pdu_complete(pdu, err);
@@ -4075,6 +4116,13 @@ static void coroutine_fn v9fs_xattrwalk(void *opaque)
         err = -EINVAL;
         goto out;
     }
+    /*
+     * This freshly allocated FID is visible to other requests from now on, but
+     * gets its final real type assigned below only after fs background worker
+     * yields. So claim a FID type change right away (nobody else could have
+     * claimed a FID type change at this point yet, so result can be ignored).
+     */
+    v9fs_fid_type_claim(xattr_fidp);
     v9fs_path_copy(&xattr_fidp->path, &file_fidp->path);
     if (!v9fs_string_size(&name)) {
         /*
@@ -4163,6 +4211,7 @@ static void coroutine_fn v9fs_xattrwalk(void *opaque)
 out:
     put_fid(pdu, file_fidp);
     if (xattr_fidp) {
+        v9fs_fid_type_unclaim(xattr_fidp);
         put_fid(pdu, xattr_fidp);
     }
 out_nofid:
diff --git a/hw/9pfs/9p.h b/hw/9pfs/9p.h
index 0e52ffbdf3..34921a097c 100644
--- a/hw/9pfs/9p.h
+++ b/hw/9pfs/9p.h
@@ -171,6 +171,27 @@ enum {
     P9_FID_FILE,
     P9_FID_DIR,
     P9_FID_XATTR,
+    /*
+     * In transition from "none" to one of the actual FID types above:
+     *
+     * The data semantic (union V9fsFidOpenState access) of a FID object
+     * depends on the FID type. A FID type assignment operation spans from main
+     * thread to fs worker thread(s). This intermediate "pending" state
+     * makes this thread-spanning operation atomic, solving the following
+     * concurrency dilemma:
+     *
+     * - Setting the real FID type early on main thread would allow concurrent
+     *   requests to access yet undefined union payload.
+     *
+     * - Setting the real type late OTOH (directly from "none") after fs worker
+     *   thread(s) completed, would allow concurrent requests to override an
+     *   already (partially or fully) defined union payload.
+     *
+     * Instead, a FID type is therefore first set from "none" -> "pending" on
+     * main thread, and then set from "pending" -> real FID type after required
+     * fs worker thread(s) completed.
+     */
+    P9_FID_PENDING,
 };
 
 typedef struct V9fsConf
-- 
2.47.3


