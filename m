Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF45C606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DZz1oIxL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKk-0001H4-94; Sat, 19 Dec 2026 08:18:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKf-0001C0-O0
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKe-0002cT-9u
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686319;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Y89ou4P+C8drDyLBZSRH53l+I3ZVhpd1IiwgFEYDKTg=;
 b=DZz1oIxL5y90oruWt0gmpBoE6UrhmRb7AGDpiD1SC3wOA4/ENJbS5oItNIqO2dScX4JeJF
 ikleVwJhM4jnwU3WHpBx2eVri6/LSNLYLw+Z7gIV3gU0U5T7WHoO+OwPsk3lEbWCtdW1nF
 k6EIxCH1f7gsRsIxs3ktoZz0aXtaNcI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-182-dlRMy5vUM0OLyu0VjrNddw-1; Sat,
 19 Dec 2026 13:18:37 +0000
X-MC-Unique: dlRMy5vUM0OLyu0VjrNddw-1
X-Mimecast-MFC-AGG-ID: dlRMy5vUM0OLyu0VjrNddw_1797686316
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A0CEC19560AD
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:36 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CEDBA1956086; Sat, 19 Dec 2026 13:18:35 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:51 +0400
Subject: [PATCH 16/23] ui/vdagent: use unsigned format specifiers for
 message size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-16-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=878;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=5k/wsHTjdCDBpMPj5L2613pDgTxSBQrkRmnDJnWPMQE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3ciLtlQkQBhFx2xzKt4pFLJUXiJ+e0JF35
 /nXJXEwxgqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5cMyD/9WnwQkW+dThYUlqyIWECjeISFhgqpl0EeDck7/WIIxjqcEhg169DRMhWWqoxsvE86kqPq
 w8LgPkOCHKC0TKSvuGEl86QQltjOQuKEyTCfMwAxHlW1phKDMEjbolNuXJK4uLQe6S4xsbMpr8a
 oKvXG6LAd53TgsOKxlCcLI2BgJbCaWFTwssCJ4lgoTOovk6cvz7ASomzgMH1zOh9p4UBbbVm/Mi
 2hkzy4YOQKvpvgITSL7BAy4u4KxRIjFC/5D4vaYqptIJYszXxLKOUzpbt0bJVSL9SsFIqeCTWrz
 CeOcVV/xuyGDi3oolBpNVy6O7vRwEj1DL5hhPmgNagkcdkeN53yTcef3EhtxRHCAIEqmieagJow
 egxSCR7dqByq0B2JHuwUZk7HO7pbv1LqlShhuDMY78s2umhD5v/2slaZCTxH+IkLVWLOJN8gbLB
 NdmEtw6yE7DpEQQeDcp6jm0QXXzLVBdQQim1C4SSBmnop9rc3K1vBNvqMpDAJURIYUOeZcEZEi3
 SRggdBpLOykWYDs9rq27mgu28Se+L+V7xpeJG/S3qd1oR6P2S8Njv85Flw1hQIn/QONb2Dt894r
 NctVM8O68XMRbHxBFE1aOssBEgmTkbkvCMFmIy2foCL9jvMJ790F07jzKrppWghVJ8K/LhVnKx6
 t/vIvsy5YlsIqbA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vd->msgsize is a uint32_t and sizeof() yields a size_t, but the error
message uses %d and %zd. Use %u and %zu.

Fixes: de74a22cc82d ("ui/vdagent: core infrastructure")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index aaea69d77ddd..31f1f66d7941 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -810,7 +810,7 @@ static bool vdagent_chr_recv_chunk(VDAgentChardev *vd)
         uint64_t msgsize;
 
         if (vd->msgsize < sizeof(*msg)) {
-            error_report("%s: message too small: %d < %zd", __func__,
+            error_report("%s: message too small: %u < %zu", __func__,
                          vd->msgsize, sizeof(*msg));
             return true;
         }

-- 
2.56.1.663.g77904e546de3


