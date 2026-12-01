Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64723606A32C
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eJpKDQ7c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOhC-0001KI-Fy; Tue, 01 Dec 2026 09:19:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xYOgt-000166-TS
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:18:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xYOgr-0002g5-80
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:18:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796134721;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=21jlhnfn2wDLaUCUMoaj95xrJ4z/IeOq3zgYoUtE7Wc=;
 b=eJpKDQ7cLRflwdq+mK86jt15cLP5SNpsMEfSfX67bd5FLK0zd4AknzNam8tLNph2z9TOxm
 UYOwm1jDkyDw/MJr5neru/WIJwCIzdko4iGD5zAUD5rl2Kc4bjTUfKGaMd97dp0Id1k5fN
 cYaYTa3YHVpKFZ6J6IrM6Hqxqi/SIGQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-426-rxujpQbUNTqLxy85bO5RwQ-1; Tue,
 1 Dec 2026 14:18:38 +0000
X-MC-Unique: rxujpQbUNTqLxy85bO5RwQ-1
X-Mimecast-MFC-AGG-ID: rxujpQbUNTqLxy85bO5RwQ_1796134717
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 51447196C43A; Tue,  1 Dec 2026 14:18:37 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.32.40])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0091818011F1; Tue,  1 Dec 2026 14:18:35 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com,
	richard.henderson@linaro.org,
	qemu-devel@nongnu.org
Subject: [PULL 4/6] block/vhdx-log: Fix loop index type in
 vhdx_log_flush_desc()
Date: Tue,  1 Dec 2026 15:18:24 +0100
Message-ID: <20261201141826.295840-5-kwolf@redhat.com>
In-Reply-To: <20261201141826.295840-1-kwolf@redhat.com>
References: <20261201141826.295840-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Maydell <peter.maydell@linaro.org>

In vhdx_log_flush_desc(), the when the log descriptor is a zero
descriptor it has a 64-bit "zero_length" field telling us how many
bytes of zeroes we should be writing.  However, the 'i' variable we
use as a loop index when we're actually writing out the zeroes is
only of "int" type, so we will mishandle the descriptor if it
specifies a large number of bytes.

Fix the type mismatch; since we're touching it anyway, restrict the
variable to the minimum necessary scope (the loop).

Note that although this bug could cause us to spin in this loop
performing disk writes for 2^31 iterations, the image could equally
well ask us to do that directly, since the file format permits a
valid log descriptor to specify a very large length.  This is at most
"guest self-DoS"; management applications should be imposing CPU and
memory caps when they validate untrusted images.

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4019
Reported-by: Tristan <https://gitlab.com/TristanInSec>
Fixes: 0a43a1b5d7c33 ("block: vhdx - log parsing, replay, and flush support")
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261123184324.4085961-1-peter.maydell@linaro.org>
Reviewed-by: Kevin Wolf <kwolf@redhat.com>
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 block/vhdx-log.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/block/vhdx-log.c b/block/vhdx-log.c
index 5c20468e1e6..6f2996ee3b8 100644
--- a/block/vhdx-log.c
+++ b/block/vhdx-log.c
@@ -427,7 +427,6 @@ vhdx_log_flush_desc(BlockDriverState *bs, VHDXLogDescriptor *desc,
     uint32_t offset = 0;
     void *buffer = NULL;
     uint64_t count = 1;
-    int i;
 
     buffer = qemu_blockalign(bs, VHDX_LOG_SECTOR_SIZE);
 
@@ -473,7 +472,7 @@ vhdx_log_flush_desc(BlockDriverState *bs, VHDXLogDescriptor *desc,
     file_offset = desc->file_offset;
 
     /* count is only > 1 if we are writing zeroes */
-    for (i = 0; i < count; i++) {
+    for (uint64_t i = 0; i < count; i++) {
         ret = bdrv_pwrite_sync(bs->file, file_offset, VHDX_LOG_SECTOR_SIZE,
                                buffer, 0);
         if (ret < 0) {
-- 
2.56.1


