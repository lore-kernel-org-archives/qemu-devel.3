Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC181606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c3klJcG6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLUE-0001eU-Fm; Tue, 01 Dec 2026 05:53:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYLTS-0001EW-0X
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:52:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYLTP-0006Wx-JZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:52:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796122355;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=w++lZvJ/ljcQgFBRIRzZmeDDYwXGrAHjY6lqrdMhbQA=;
 b=c3klJcG6i2WN8NbwqXsWaG8muvds9dmPhOX1rnUqQ2sggMn+UoRkIBWSZWeaNMf1h7IWj7
 4YrRYoD5K9Z7zlhSckPulroDwkJYjT1SPpa/OntcE+XbGMRq67qGoce6cYj89XPSqshn1U
 xAKC6Wa2dHCiMob9TF1Vo7gPAGlboLQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-263-lIks852CMpO36UUU6j8_lg-1; Tue,
 1 Dec 2026 10:52:33 +0000
X-MC-Unique: lIks852CMpO36UUU6j8_lg-1
X-Mimecast-MFC-AGG-ID: lIks852CMpO36UUU6j8_lg_1796122352
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2EDCC1800742
 for <qemu-devel@nongnu.org>; Tue,  1 Dec 2026 10:52:32 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D2E5030002D3; Tue,  1 Dec 2026 10:52:30 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>,
 Peter Xu <peterx@redhat.com>
Subject: [PULL 2/7] qemu-keymap: Drop unused ctrl modifier
Date: Tue,  1 Dec 2026 11:52:19 +0100
Message-ID: <20261201105224.175168-3-clg@redhat.com>
In-Reply-To: <20261201105224.175168-1-clg@redhat.com>
References: <20261201105224.175168-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ctrl modifier mask has been set but never read since the tool was
added in commit 6a021536e239 ("tools: add qemu-keymap"). This went
unnoticed until clang 23 extended -Wunused-but-set-variable to file
scope statics as -Wunused-but-set-global:

../qemu-keymap.c:28:23: error: variable 'ctrl' set but not used [-Werror,-Wunused-but-set-global]
   28 | static xkb_mod_mask_t ctrl;
      |                       ^
1 error generated.

Remove the dead variable.

Reviewed-by: Peter Xu <peterx@redhat.com>
Link: https://lore.kernel.org/qemu-devel/20261130125615.728947-3-clg@redhat.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 qemu-keymap.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/qemu-keymap.c b/qemu-keymap.c
index d63b6be8ce32..af3519fa0529 100644
--- a/qemu-keymap.c
+++ b/qemu-keymap.c
@@ -25,7 +25,6 @@ struct xkb_rule_names names = {
 };
 
 static xkb_mod_mask_t shift;
-static xkb_mod_mask_t ctrl;
 static xkb_mod_mask_t altgr;
 static xkb_mod_mask_t numlock;
 
@@ -227,7 +226,6 @@ int main(int argc, char *argv[])
     }
 
     shift = get_mod(map, "Shift");
-    ctrl = get_mod(map, "Control");
     altgr = get_mod(map, "AltGr");
     if (!altgr) {
         altgr = get_mod(map, "Mod5");
-- 
2.56.1


