Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782CF606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SV7giT6X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKt-0001LY-Te; Sat, 19 Dec 2026 08:18:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKr-0001Kd-C8
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKp-0003Ul-NT
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686330;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=TFLYwuMFgfSi3YS243GuxxvixQqFvaVrBt8TRo6pzy4=;
 b=SV7giT6X86zcuVAWd2TKDDRPeYJweUXlthOAF/eLaMY9i8+Aq58vMO4q2HvBWkFdSv/L1N
 ObxQeGIEN0RNUACXdnzcK1b5FdPgcDvOxCry1oDytRlEvtRBHavv169Gix9dEuezh4o/d3
 319F4icgS0CEI4aEXx274dbAY6O6g/k=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-21-n_gF5v5bNYmyEUKV1dsPvg-1; Sat,
 19 Dec 2026 13:18:46 +0000
X-MC-Unique: n_gF5v5bNYmyEUKV1dsPvg-1
X-Mimecast-MFC-AGG-ID: n_gF5v5bNYmyEUKV1dsPvg_1797686325
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A98691800473
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:45 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A76461800286; Sat, 19 Dec 2026 13:18:44 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:54 +0400
Subject: [PATCH 19/23] ui/vdagent: release receive buffers before load
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-19-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1752;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=uSYNPkUFwb77Q4T+lPbvJgfrC7k1m84jHumzgnjf+jw=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3DKamlKTjsfdjLqFSBBCdqp35BTT8u1BWM
 7DAKb6ilfKJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5QuxD/oDVlud3Uz4001T3PH1mmfmpvbcXEWiVNALSJ6uRBFOeNzkr+ETrWHNvQMzxkv7SubUWlz
 mEuDbGFQH2m3t9JLkwfIoBES8fDmsYny1NanNWIBczdeK9EBO0PPR0X0UGBC2Dgq0haYu+xp8A/
 jNAnioWKjGQHn3UAOZlQf9Aa/LMmXcpWkJf+psU+QXuhNA6o6hi0gNHTr942vG7wJrabAe9hv+S
 xLCUYnYIiR/+BYQc7m6MjJC8AtSDy9RFE7Y7UJoA6zXO2daUwwB2qKJEUw3OEb0h/ve8TgvdCyO
 CigmIixNJB6y8i5OZg4J6ye0nSHQBCq4mpas4zjokUqO+gMysx0VsG811SIU8uQ35ZPdWsiLZE7
 kJr8jq/EmtWll3uxmHgKrZp0LvDcsGRrQBTv89psjil2N0wU30fQ/KPTC1F10eqoqZMvYprXFh4
 GvXgSMdaWbbsnrHYtaIFvaEX7Ju77k/n4CMZZL7cJbLwV0Y15+RNwQkVNWx9XWodiH38PYKTQcf
 +UDqh8WsfAugZUcc39nC2LRdHYJF5sOOBXHai13eYfy+hh1vBxsANiC+oYyKZpE/RearJi9loOZ
 31VRSsRc/ikxFgzOz9P4ItQMz+IQiT6WfL0I0px0XUrSBy5WOLInUqioH+NZzaTVn/LyHGdy0Io
 t8DfT68vwj5z4Xg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VMSTATE_VBUFFER_ALLOC_UINT32() replaces msgbuf and xbuf without freeing
the old buffers, and does not touch them at all when the loaded size is
zero. A loadvm therefore leaks them, and can leave a stale msgbuf
behind, which later trips the assert in vdagent_chr_write().

Release both buffers in a pre_load hook. Drop a pending protocol error
as well: the loaded state carries its own in the protocol_error
subsection, otherwise the port would be closed on resume for an error
of the replaced state.

AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 4df9f94ccc9b..d93c1984fd99 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -1054,6 +1054,19 @@ static void vdagent_chr_class_init(ObjectClass *oc, const void *data)
                                    set_migration_blocked);
 }
 
+static int pre_load(void *opaque)
+{
+    VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(opaque);
+
+    vdagent_reset_bufs(vd);
+    vdagent_reset_xbuf(vd);
+    /* set again by the protocol_error subsection, if present */
+    qemu_bh_cancel(vd->protocol_error_bh);
+    vd->protocol_error = false;
+
+    return 0;
+}
+
 static int post_load(void *opaque, int version_id)
 {
     VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(opaque);
@@ -1198,6 +1211,7 @@ static const VMStateDescription vmstate_vdagent = {
     .name = "vdagent",
     .version_id = 0,
     .minimum_version_id = 0,
+    .pre_load = pre_load,
     .post_load = post_load,
     .subsections = (const VMStateDescription * const []) {
         &vmstate_vdagent_protocol_error,

-- 
2.56.1.663.g77904e546de3


