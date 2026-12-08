Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC5A606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UwOuSFsF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Kh+QfcoG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb3ja-0005UO-8s; Tue, 08 Dec 2026 17:32:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xb3j7-0005Sc-5e
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:32:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xb3j2-0003Df-MU
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:32:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796769114;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Jid5W2z2l1WB0z20tTSd8auXNjNRnBrNq3DjR2Ss74M=;
 b=UwOuSFsF6v2KLXTPz17hV4PkBMyAKqvABqeIxzB13f5HJEzl5FZBoh3mBvxlhXFS25ymzT
 u+6Qsn37sK479zEvPcp5W46jbyAOOYBX82UiZoIxw6HVKA1E1vO73UWk+geln9nEhoZVdj
 iiailYJywUcyBVsTxeGq6iRi87Wd/ew=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-608-bNQmhptOPrW_Iv4fj96Htg-1; Tue, 8 Dec 2026 22:31:53 +0000
X-MC-Unique: bNQmhptOPrW_Iv4fj96Htg-1
X-Mimecast-MFC-AGG-ID: bNQmhptOPrW_Iv4fj96Htg_1796769112
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bbe929886dso1283305e9.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796769111; x=1797373911; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jid5W2z2l1WB0z20tTSd8auXNjNRnBrNq3DjR2Ss74M=;
 b=Kh+QfcoGPvyLWmD3VrNwlj3QonEiJp4KxZ9j/PYdazQvVNe4AQDKvMj2cavgHLQp2s
 lNP8J/XrMBO6I40/wr6BFLmZV2KVzvCSmLergWJhGb/V0DWN+5QKAH1BV3bbBHMuXnbt
 yY0Z3P0IZCnr+JVI70bLGYZh5LkK0isOnpaiXmCKFBx3KvjQrJzRAHOmH17U9ZzpYlZH
 R7UNB1IM2An5arA7cVNHTyWG/lU1ahHG3dwXQ+CceI9igCc4rLCXhr1NJt3Dh7jONNrI
 VdCHiP+DwP6V1Ke4IDwU1XTOPwpJio/zWp9H5Ac9QkpKEYa2MKmnoD/10T0c78HUTyM0
 xfoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796769111; x=1797373911;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jid5W2z2l1WB0z20tTSd8auXNjNRnBrNq3DjR2Ss74M=;
 b=Uz2UpyFyapqZ4kynHDXkPfoszDrolM2VqMRBH2K06W4f2W0bIovZzWGwHmPrUT/4Zr
 sJrP+dVPwaddB6iOl+V6WWSlyXck/Iz91HANq+cbrzZl7g2ZARu52uSprPgbjCGJDIDx
 7eWksInwB0YYrBnWmyMYI4xggpyxzll/sDOjLGIrSZVU0137x8aR74HUg4/0tQWGF6bE
 LcgtrMhcFsghgOAnwAncLaAo3SRF2+vSRx7qaeN9iln6oX6fIlJTs7CmbP8pX90Zxvgi
 OkJLOnhlucV5ueD0aNESsR4yNJ245U/Ug4A//KVO45gdJU6BqsAm0dpIhS+juv7IgkxR
 97EQ==
X-Gm-Message-State: APuU4Z8Txz74EApzUHJklQ33Nx+CMZOY/w9c3zj7+J++6/recJYnT2Ry
 NJuda5AVkJwu1CVwQLbYE+KuyN1KdDgKMb8TJaga3tNznkGWeQwkTLvSqbNAQvFAefL5ShSWgo7
 o11rojlhKoxD0UYnwaGDpT1ST5y1suYaGvaZW2Qw+ZJZAVKWCTmTNFLoEhOjqFyujeO3AtOZgDA
 +2FxCO6Iqw6yhuXttCYHAN06XE+s7eA0TjJQ==
X-Gm-Gg: AZFdTZcZ3Q9IgIe3kWWBrpOEcQ+FNsD0M3+EOZQv8lpyhBLa2deHZZG9b0khUZZJ+e8
 dMaEGIH8YYL/JXJI15AjcreS3jR7AI2XoPjAaSLjaYHz0HrDnOJf0Y6OiXFRsI/bPUq+VmB8VZs
 AuxhqYtHo4i+7duLNJy5GIjsLnoFL7QU12IQ9VJmRjVwn2ugOx9HStB5H6jNlDgax6U6qT/sMPt
 kodNG+A9Bg1tc56xKhxkFwHj9qAVuoPAHXpzQIC4K53XraeQaF9w/iAu9HmrK0DDpS4rRxhXnz/
 E6ycHEW138pw6HdFyuf9LCJyc/IC5Zze1pEJUiYHZqe1/n4UOmDGHkaBPJrBuYB3MEwgs/ULs0m
 b/DIF/558BRKmPnHivJqE4hP19t7huDeWKsLs042K
X-Received: by 2002:a05:600c:4504:b0:4bb:6814:738c with SMTP id
 5b1f17b1804b1-4bc0ed529f1mr14925875e9.22.1796769111516; 
 Tue, 08 Dec 2026 14:31:51 -0800 (PST)
X-Received: by 2002:a05:600c:4504:b0:4bb:6814:738c with SMTP id
 5b1f17b1804b1-4bc0ed529f1mr14925525e9.22.1796769111012; 
 Tue, 08 Dec 2026 14:31:51 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f23d5b5sm6368555e9.4.2026.12.08.14.31.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:31:48 -0800 (PST)
Date: Tue, 8 Dec 2026 17:31:47 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Kangjie Xu <kangjie.xu@linux.alibaba.com>,
 Stefano Garzarella <sgarzare@redhat.com>
Subject: [PATCH 2/2] vhost-net: fix vhost net start failure handling
Message-ID: <c79beb35916c16512b39d5044f0bd912e251e628.1796769040.git.mst@redhat.com>
References: <59df57ad6ea3e374b194007c6030f62f12634457.1796769040.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <59df57ad6ea3e374b194007c6030f62f12634457.1796769040.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-24.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When starting vhost on one vq fails, we exit on error stopping
all vqs. This can cause vhost to poke at stale memory
it was not supposed to access, or fail to start vqs that should
be started.

The result can range from vqs not processing as they should to
vhost poking at stale memory it was not supposed to access.

Only stop the failed vq.

Fixes: 10f8a115a8 ("vhost-net: vhost-kernel: introduce vhost_net_virtqueue_restart()")
Fixes: CVE-2026-137688
Fixes: https://gitlab.com/qemu-project/qemu/-/issues/4940
Cc: Kangjie Xu <kangjie.xu@linux.alibaba.com>
AI-used-for: code
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 hw/net/vhost_net.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/hw/net/vhost_net.c b/hw/net/vhost_net.c
index 6e05c995f1a..b194285def7 100644
--- a/hw/net/vhost_net.c
+++ b/hw/net/vhost_net.c
@@ -671,23 +671,20 @@ int vhost_net_virtqueue_restart(VirtIODevice *vdev, NetClientState *nc,
         r = vhost_net_set_backend(&net->dev, &file);
         if (r < 0) {
             r = -errno;
-            goto err_start;
+            goto err_backend;
         }
     }
 
     return 0;
 
+err_backend:
+    vhost_virtqueue_stop(&net->dev,
+                         vdev,
+                         net->dev.vqs + idx,
+                         net->dev.vq_index + idx,
+                         false);
 err_start:
     error_report("Error when restarting the queue.");
 
-    if (net->nc->info->type == NET_CLIENT_DRIVER_TAP) {
-        file.fd = VHOST_FILE_UNBIND;
-        file.index = idx;
-        int ret = vhost_net_set_backend(&net->dev, &file);
-        assert(ret >= 0);
-    }
-
-    vhost_dev_stop(&net->dev, vdev, false, false);
-
     return r;
 }
-- 
MST


