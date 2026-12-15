Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62691606A324
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gQ2UDV+g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXsW-0008H9-Kx; Tue, 15 Dec 2026 14:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lI-PV
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrJ-0003oC-NP
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:49 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so739705f8f.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361602; x=1797966402; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m/X7yrG1FPr/33ih/DBov9r4jT61SbiPA1eKYwhaAsA=;
 b=gQ2UDV+gPgceoErr3bSALp0BEYLAyhvZ/1RdxWcfHV08XyhgiSnza8kfY0JPMFKBYJ
 QAMSr1ZpiLP0yQbIA2ADWeg8P3oqBkiGWJhImFh1cOrCSOu4fTDk4zYIOsl/4BPApGif
 FGuQy0D46g0Z7rHpNASYmlebnxf7iknG+JQhmbAU5w0IN1yjx4vHbyc+/0ywBmMFiPek
 WyEqUX5uGppkcQyf9kzYIIfolahOIclcfB3cYF0sbm/8ivc1f72V20i6xjQVMrN1DiAt
 tk+2U4ovEWL/4Q/3CJvGWbNMpJIvmrBkpqmLEFzPUosRZ2A6Nc6I0F091DPHkNOTIJJD
 Oktg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361602; x=1797966402;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=m/X7yrG1FPr/33ih/DBov9r4jT61SbiPA1eKYwhaAsA=;
 b=0uGGi6ufI71z8HMTDKFhL/Bf6gQ3etZ8JJ68JwzXnQnQlbBrQLVCmt1xTMyPCyGHDo
 aHJjP1603+8lEy3PbFB1KOPW9gD9GSkCZRoWlaTRK4OsKj7vkSNC+jzqUoyrqjKH9FQU
 1vxSfRHk01olpOgCqNWZUz2u6Wh1eU0CmMWe9hhBhF6n3sWsbKlr22oXiVWu7UlRsCqn
 Nx4MtFwbN1gA/HJ1M4KEmuTF1wt1zkik1YGm6OdK7JZnTHaronGcmbCANVBfnWCxWBJi
 9docqfSWlbB1pRB0QQ8bsxas5eIHsfnv6WZnBTEn7nAQTBaE2UA86L8wPuBvbTZNdxyl
 UsFw==
X-Gm-Message-State: AB4q+uFtLX076jUccMJfqqFF9YrSFNBbh7YS2gjIkkfF9y31Qu3WMGsh
 xci/BnjuWpkJk4YbgT1Suq7xdEvBMivTeQdvRnfURtJ1aPl7hRSz3XLn3wYKmzzc8S5MOs0BH1p
 obw3d1ok=
X-Gm-Gg: AZFdTZdlXZLCEE8jrBFbA1N76JqCs4NtO6Zh6qtZZnzDd6v8gK0n7W6erbwcXK/sHf7
 n+kCLaY/aQ0udzgYpBwZTyWzBLQo78Xr66/KejDDHoW5nGAv6vddvuq88NEPtP7m9ABY8cyEiSa
 gk6MvO5OTE2d/Jovdr2VM3iXWW80eJ8Yj0aP+lZWQh7b7o/g80lUa0wLkjppOh20g7DWxBujHtm
 +NxvALsNwwnwCluJO9S6WQAja5j0Y9wZdNPPJq384MH09qxGyTwAZ3uiY/ViwulPd+zWCmBYPnP
 mSsImYYWqKl37ODZzMISen9oASJworq8H6WkLEvmZ33HNs9ZrwKHwLACTMpHFjTi1azdeu+Oyp9
 7/9Dfeu7/csakq/7yueHfmhlWrRbl7DOAMUDozwJfIgDNI95c8XGtNE8Avm0Ifgfao44BMS8NvJ
 rKQCpaq7rfhpO/j1fQuH6+ondwdAyY5QcQk8IDeS5pojJ1/+f6al65yB3U6KRAyKKCmHBLaWKyC
 QlvJJpL9ZIsDr0LYXIjlIPiQevx/fBrj6nLnWzuaOUmF4XKLFdMKTtWKjbISOKMJXUNU35G26t8
 WnAcOPaiwfqa81vSkAdh8ncDFlFqSfTE0RSNXDCFngYQ8WVbnlN/79sh/dI4hi+n0LM1d1fS1aW
 zOURZILnGZ1ziuQmfb0xJCEivT/VY0F2n4SokOppnmmgEOYwE3paBQhcc/HHe4Hp8TANavKQX7H
 yn
X-Received: by 2002:a05:6000:288d:b0:4a6:e1ed:771 with SMTP id
 ffacd0b85a97d-4ea5d27fee5mr319747f8f.34.1797361602328; 
 Tue, 15 Dec 2026 11:06:42 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:41 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 10/15] mem-reentrancy: Allow guards to be linked
Date: Tue, 15 Dec 2026 19:06:22 +0000
Message-ID: <20261215190627.3850482-11-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow a MemReentrancyGuard to be linked to another one, so that it
defers to that other guard for the protection.  This is useful for
cases where we have a device nested inside another, such as for the
hcd-xhci-pci USB controller (where the XHCIState object is owned by
the XHCIPciState object) or the virtio-pci devices (where the
transport is separate from its backend device).  In this kind of
situation there are two MemReentrancyGuards available, and we
currently have to be careful that all the code dealing with a guard
is using the right one, e.g.  by having virtio_bh_io_new_guarded()
find the transport and use its guard, because it's the transport that
owns the PCI BAR MemoryRegions, and so that guard is the one that
will be used for MMIO reads and writes.

The new link_reentrancy_guard() function allows us to instead link
the two guards together, so that there's only one engaged_in_io flag,
and either guard can be used equivalently.  This means that before
accessing the flag we must always first resolve the guard via
resolve_reentrancy_guard(), which follows the link to get the
real guard if necessary.

The engage/restore API means we will do this following of links
twice, but this isn't a significant overhead, as it's only a single
pointer.

In theory we could permit multiple guards to be linked (and then
resolve could follow a potentially longer chain of guards), but
we forbid this via assertions:
 * we don't know currently of a case where we would require this
 * it makes unlinking of guards potentially trickier
We can always add it later if it turns out we need it.

In this commit we rename the engaged_in_io flag that now must be
purely an internal one to the engage/restore functions (as otherwise
handling of the links might be skipped); this helps to ensure that if
a backport to a stable branch accidentally omitted a necessary
prequisite then we get a compile failure rather than silent wrong
behaviour.

Cc'd to stable because some bugfixes require this new API.

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/qemu/mem-reentrancy.h | 83 ++++++++++++++++++++++++++++++++---
 1 file changed, 77 insertions(+), 6 deletions(-)

diff --git a/include/qemu/mem-reentrancy.h b/include/qemu/mem-reentrancy.h
index b57cfe3dfe2..8feb0e7509a 100644
--- a/include/qemu/mem-reentrancy.h
+++ b/include/qemu/mem-reentrancy.h
@@ -3,9 +3,76 @@
 #ifndef QEMU_MEM_REENTRANCY_H
 #define QEMU_MEM_REENTRANCY_H 1
 
-typedef struct MemReentrancyGuard {
-    bool engaged_in_io;
-} MemReentrancyGuard;
+typedef struct MemReentrancyGuard MemReentrancyGuard;
+
+struct MemReentrancyGuard {
+    MemReentrancyGuard *other;
+    bool internal_engaged_in_io;
+};
+
+/*
+ * Utility routine to find the real guard (i.e. to resolve a possible
+ * aliased guard); this is the one whose internal_engaged_in_io flag
+ * is actually in use. Not intended for use by functions outside this
+ * header file.
+ */
+static inline MemReentrancyGuard *resolve_reentrancy_guard(MemReentrancyGuard *g)
+{
+    if (g->other) {
+        g = g->other;
+    }
+    return g;
+}
+
+/**
+ * link_reentrancy_guard: Make a reentrancy guard link to another
+ * @this: guard to make into a link
+ * @other: guard to link it to
+ *
+ * If a device is composed of an outer wrapper which owns another
+ * device that does most operations, there are two MemReentrancyGuard
+ * structs, one for the outer wrapper and one for the inner device
+ * it owns. (Examples of this include the xhci USB controller where
+ * an outer TYPE_XHCI_PCI device wrapper owns a TYPE_XHCI device
+ * which does all the work, and virtio where the PCI device itself
+ * is the "transport" device separate from the backend device.)
+ * If different parts of the system disagree about which guard to use,
+ * this can result in reentrant operations being permitted when they
+ * should not be. Linking the two guards together means that there is
+ * only one flag of whether the guard is engaged, which is used
+ * regardless of which MemReentrancyGuard is passed to the
+ * engage_reentrancy_guard() and restore_reentrancy_guard() functions.
+ *
+ * For simplicity, this API permits only single links to be created
+ * (enforced by assertions): neither @this nor @other can be already
+ * linked to a third guard.
+ *
+ * The @other guard must have a lifetime at least as long as @this
+ * (that is, any code using @this must be able to rely on @other
+ * still being around). Generally this means that you want @this
+ * to be the inner part and @other the outer. If the two parts
+ * are destroyed separately, use unlink_reentrancy_guard(@this)
+ * before destroying @other.
+ */
+static inline void link_reentrancy_guard(MemReentrancyGuard *this,
+                                         MemReentrancyGuard *other)
+{
+    assert(!this->other);
+    assert(!other->other);
+    this->other = other;
+}
+
+/**
+ * unlink_reentrancy_guard: Unlink a reentrancy guard
+ * @this: guard to unlink
+ *
+ * Undo the effect of link_reentrancy_gurd(@this, other), so that
+ * after @other is destroyed, attempts to use @this won't use it.
+ */
+static inline void unlink_reentrancy_guard(MemReentrancyGuard *this)
+{
+    this->other = NULL;
+}
 
 /**
  * engage_reentrancy_guard: Engage the guard and return its previous state
@@ -19,8 +86,11 @@ typedef struct MemReentrancyGuard {
  */
 static inline bool engage_reentrancy_guard(MemReentrancyGuard *g)
 {
-    bool prev = g->engaged_in_io;
-    g->engaged_in_io = true;
+    bool prev;
+
+    g = resolve_reentrancy_guard(g);
+    prev = g->internal_engaged_in_io;
+    g->internal_engaged_in_io = true;
     return prev;
 }
 
@@ -34,7 +104,8 @@ static inline bool engage_reentrancy_guard(MemReentrancyGuard *g)
  */
 static inline void restore_reentrancy_guard(MemReentrancyGuard *g, bool prev)
 {
-    g->engaged_in_io = prev;
+    g = resolve_reentrancy_guard(g);
+    g->internal_engaged_in_io = prev;
 }
 
 #endif
-- 
2.43.0


