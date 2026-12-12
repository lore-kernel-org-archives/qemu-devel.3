Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4A2606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tb5gM9tu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcNZM-0004WI-Vb; Sat, 12 Dec 2026 08:55:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xcKvl-00028w-IE
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 06:06:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xcKvj-0001xz-Cb
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 06:06:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797073579;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nLyGe7vt3fana+M1RQNSUfh4WGIeVkr55Do02y5rSXw=;
 b=Tb5gM9tuRskU42FzyFd5pDFEwNH6sFxB0wVkwO9xOm60al+TqnXsyeVcSeOUkAtQD0oXBi
 zAcRnleccPJc8Ql4CNDFyXKIiEzlzPK+QIXAZ6OzhACr4kLaz0g2cxBdZY+4WeLP0liK/X
 9t83gXsqD/Pnh3v3pZhzS0afFegz+TA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-606-N4iIFmTjMriSuGnvDQoCWQ-1; Sat,
 12 Dec 2026 11:05:01 +0000
X-MC-Unique: N4iIFmTjMriSuGnvDQoCWQ-1
X-Mimecast-MFC-AGG-ID: N4iIFmTjMriSuGnvDQoCWQ_1797073500
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E03121800476; Sat, 12 Dec 2026 11:04:59 +0000 (UTC)
Received: from stirabos-thinkpadx1carbongen12.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7215130002C9; Sat, 12 Dec 2026 11:04:57 +0000 (UTC)
From: Simone Tiraboschi <stirabos@redhat.com>
To: qemu-devel@nongnu.org
Cc: peterx@redhat.com, farosas@suse.de, infra.ai.cloud@bitdeer.com,
 pbonzini@redhat.com, berrange@redhat.com,
 Simone Tiraboschi <stirabos@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 1/2] util/osdep: add qemu_page_resident()
Date: Sat, 12 Dec 2026 12:04:48 +0100
Message-ID: <20261212110449.490000-2-stirabos@redhat.com>
In-Reply-To: <20261212110449.490000-1-stirabos@redhat.com>
References: <20261212110449.490000-1-stirabos@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=stirabos@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 12 Dec 2026 08:55:21 -0500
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a helper to query whether a range of host pages is resident in
memory, without faulting any of them in.
It wraps mincore(2), gated on
a new CONFIG_MINCORE probe: the call exists on Linux, the BSDs and
macOS, but the type of its third argument differs between them, so the
vector is passed through void *.

Hosts that cannot answer the question, and mappings the query fails on,
report the range as resident so that callers fall back to their previuos
behaviour.

A page can be reported as not resident because it was never populated,
because it was discarded, or because it was swapped out; mincore(2) does
not distinguish the three.
For shared and file-backed mappings it reports page cache residency
rather than the state of the caller's page tables.

AI-used-for: code
Signed-off-by: Simone Tiraboschi <stirabos@redhat.com>
---
 include/qemu/osdep.h | 21 +++++++++++++++++++++
 meson.build          |  4 ++++
 util/osdep.c         | 29 +++++++++++++++++++++++++++++
 3 files changed, 54 insertions(+)

diff --git a/include/qemu/osdep.h b/include/qemu/osdep.h
index b27d159d5b..694300ef49 100644
--- a/include/qemu/osdep.h
+++ b/include/qemu/osdep.h
@@ -804,6 +804,27 @@ static inline intptr_t qemu_real_host_page_mask(void)
     return -(intptr_t)qemu_real_host_page_size();
 }
 
+/**
+ * qemu_page_resident:
+ * @addr: start of the range to query
+ * @len: length of the range to query, in bytes
+ *
+ * Query whether every host page backing [@addr, @addr + @len) is resident
+ * in memory, without faulting any of them in.
+ *
+ * Returns false only when residency could be determined and at least one
+ * page is not resident.  On hosts that cannot answer the question, or for
+ * mappings the query fails on, the range is reported as resident so that
+ * callers fall back to their normal behaviour.
+ *
+ * Note that a page may be reported as not resident because it has never
+ * been populated, because it was discarded (ballooning, MADV_DONTNEED),
+ * or because it was swapped out; the three cases are indistinguishable.
+ * For shared and file-backed mappings this reports page cache residency
+ * rather than the state of this process' page tables.
+ */
+bool qemu_page_resident(const void *addr, size_t len);
+
 /*
  * After using getopt or getopt_long, if you need to parse another set
  * of options, then you must reset optind.  Unfortunately the way to
diff --git a/meson.build b/meson.build
index 35e10d8cf1..9ca60e9837 100644
--- a/meson.build
+++ b/meson.build
@@ -2806,6 +2806,10 @@ endif
 config_host_data.set('CONFIG_MADVISE', has_madvise)
 config_host_data.set('HAVE_MADVISE_WITHOUT_PROTOTYPE', missing_madvise_proto)
 
+config_host_data.set('CONFIG_MINCORE', cc.links(osdep_prefix + '''
+  #include <sys/mman.h>
+  int main(void) { unsigned char v; return mincore(0, 4096, (void *)&v); }'''))
+
 config_host_data.set('CONFIG_MEMFD', cc.links(osdep_prefix + '''
   #include <sys/mman.h>
   int main(void) { return memfd_create("foo", MFD_ALLOW_SEALING); }'''))
diff --git a/util/osdep.c b/util/osdep.c
index 4a8b8b5a90..1af127a293 100644
--- a/util/osdep.c
+++ b/util/osdep.c
@@ -67,6 +67,35 @@ int qemu_madvise(void *addr, size_t len, int advice)
 #endif
 }
 
+bool qemu_page_resident(const void *addr, size_t len)
+{
+#if defined(CONFIG_MINCORE)
+    size_t psize = qemu_real_host_page_size();
+    uintptr_t start = QEMU_ALIGN_DOWN((uintptr_t)addr, psize);
+    uintptr_t end = QEMU_ALIGN_UP((uintptr_t)addr + len, psize);
+    size_t npages = (end - start) / psize;
+    g_autofree unsigned char *vec = g_malloc(npages);
+    size_t i;
+
+    /*
+     * The third argument is unsigned char * on Linux and char * on the
+     * BSDs and macOS; go through void * so that both prototypes are happy.
+     */
+    if (mincore((void *)start, end - start, (void *)vec) < 0) {
+        return true;
+    }
+
+    for (i = 0; i < npages; i++) {
+        if (!(vec[i] & 0x1)) {
+            return false;
+        }
+    }
+    return true;
+#else
+    return true;
+#endif
+}
+
 static int qemu_mprotect__osdep(void *addr, size_t size, int prot)
 {
     g_assert(!((uintptr_t)addr & ~qemu_real_host_page_mask()));
-- 
2.56.1


