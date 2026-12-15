Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE059606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vgxQ1JuY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXs5-0007v4-Gs; Tue, 15 Dec 2026 14:07:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lH-PL
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrL-0003nI-Hh
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:52 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso848628f8f.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361599; x=1797966399; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YuXffAmtzdvDvPE9VJoXbWZ5clVTwe5wjBg35OwSj2g=;
 b=vgxQ1JuYilrg0A8kNzP2KfGP0fAwrKTrejxHuCbvrs1Kn/D+LuODmKyCLUfh3YseBn
 GW+rW7fEOOohBnyvUtAjaPWi8rkcL9lsS9we84JAJYVClOGfJN9mnAkLeYEDe8h/oyOR
 R0+5ITe8gz0jiNY/RgNWLjK2IbZt7tG6ThXGY6flKEk2sqyIgoV5SxSptpQqsI7cbOrI
 AlSUpK3B7EiB432CcOhEy9Ab3rdlzHvIhZ3Q00+kXI5TAQcwUC4BRc5SgwXrV3qtv7hl
 zta0e/e+w964AnVmhYO9UH5m3YEu6ZmpIj0QkbcaYb1XfJdlB4oNNXZKjseRgiJt2BhM
 4ugA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361599; x=1797966399;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YuXffAmtzdvDvPE9VJoXbWZ5clVTwe5wjBg35OwSj2g=;
 b=UGDAlbc92sJzpEK4FrO5Fp2CgJQytHOSEALxTtgbgZZzkIxR13SApDffpp5vSCuMdf
 6jq5yYvsKaH9taHxYQXMEEBxElt3xW9fiziAS0c+YnuA0HG37FAdPhOMqkIGkLhlJHDS
 ZApv43wvij0jpjH6gw49g649OV3b4LF3QS5VpwqdTLc6nE4QKA1LL/Al3aJRRi2GY/do
 iXi1Fmyg2E33TYTSp7H11CG8jZ3r4htmqKAnwxV+YfsMiIJUNfTflk7SJxoEWW2t6Htj
 M0MUPrSRe92ULz17sKBuOLM+y4dsHMLQHurMw5EtBrXXiknsu8y+ZHC368x7er5KdOM1
 7ROg==
X-Gm-Message-State: AB4q+uE0h7YpD7PlCa/t6PiAJ23McKzZ/M5Wrt46G8QdXob1wX0dcBI/
 2A2pIPS4s0YT0HVwCzhTarfyO05M5GNez6LF8z0uj/S/WSrmct2QzHZ5bsUPD5t9gjNM7hpHnm0
 ZfMkm0XY=
X-Gm-Gg: AZFdTZejVYP1JGPChuH+P1wVrGtZx/SC/RkLwG4rv46vEXkp1fCn1cYNpRVCNJGBBxL
 QtGx/beajh/O0bYsRMwohRZ71qJioSLzqAUB5tktNJdXDTxNFLpclgl4yZ0Ph+CnL5s6XuGMkdD
 tYI6WaBTUIBx6D74G7O+WI3tVppo6e0pp0utefU8TzIb10Z1LuXDnaiSl4l2SCsxMTbwp40b7AO
 HpBNFw7lvPoIJOkdbePxCe2+wtNWkOE8UpC3q0ASSBMUPUhfww3hjB9WIc7dSVdtXJepOPJ8W1J
 Au/DXFfd6Jhjp4yQeY4vZRdSVjhKhdlbe84AqncKy3FtMDC9okGC0S6XWcFf8UiRHOxiiN4Z6QQ
 DfD1GrSX8ugWJEuONSY0iz2Jjq7+aaOuV6PLQzVNaJsq4dGwzPcC1bK3LTmD+Hn/5DNjz97FwYf
 A09VJAqNP0HkW7aPsY47KlNfaH5G1+uRfikYsWeHASRYOdL+VrkgbysO++B0L3SJ1lFIb8+Dkgv
 kgVpki3LHtwwT2ddUriNCZ1LKqYxXHm37W6wEYCjeaNS/rtAGR9RI3a8kaYHL3FALzTQs9AiQl1
 wU2zsKcSLwXuiZ2J/Qc9RCdwwUr1HnFkUUCprYQRy2SjmNZfJN2hCX4I4VCqFFS6eJLzjfcHc5q
 uCqT3ihtyeo2Fzn1/9A6k28iyzq4Fr3jrEW6EV0K5tui8XrL4uP/BztY=
X-Received: by 2002:a5d:5c03:0:b0:4e6:638b:731b with SMTP id
 ffacd0b85a97d-4ea5de090camr333192f8f.44.1797361599391; 
 Tue, 15 Dec 2026 11:06:39 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:38 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 08/15] net/net: Convert to use engage_reentrancy_guard()
Date: Tue, 15 Dec 2026 19:06:20 +0000
Message-ID: <20261215190627.3850482-9-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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

Convert the qemu_deliver_packet_iov() code to use the new engage and
restore functions for the device's reentrancy guard.  This conversion
isn't a behaviour change, but it's tricky enough to be worth giving
its own commit because the "guard was already set" behaviour is not
totally obviously the same.

Previously if engaged_in_io was set we would not set the local
owned_reentrancy_guard pointer, and then not clear the value on exit.
Now we will always set the pointer, but we restore it to its old
value on exit, so if it was already set when we came in we'll restore
it to set on exit.

Cc'd to stable because a bugfix will depend on all users of
guards using these functions.

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 net/net.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/net/net.c b/net/net.c
index 7c7fb4bd30e..528a63b4a59 100644
--- a/net/net.c
+++ b/net/net.c
@@ -852,12 +852,12 @@ static ssize_t qemu_deliver_packet_iov(NetClientState *sender,
                                        int iovcnt,
                                        void *opaque)
 {
-    MemReentrancyGuard *owned_reentrancy_guard;
+    MemReentrancyGuard *owned_reentrancy_guard = NULL;
     NetClientState *nc = opaque;
     int ret;
     struct virtio_net_hdr_v1_hash vnet_hdr = { };
     g_autofree struct iovec *iov_copy = NULL;
-
+    bool last_engaged_in_io;
 
     if (nc->link_down) {
         return iov_size(iov, iovcnt);
@@ -867,12 +867,9 @@ static ssize_t qemu_deliver_packet_iov(NetClientState *sender,
         return 0;
     }
 
-    if (nc->info->type != NET_CLIENT_DRIVER_NIC ||
-        qemu_get_nic(nc)->reentrancy_guard->engaged_in_io) {
-        owned_reentrancy_guard = NULL;
-    } else {
+    if (nc->info->type == NET_CLIENT_DRIVER_NIC) {
         owned_reentrancy_guard = qemu_get_nic(nc)->reentrancy_guard;
-        owned_reentrancy_guard->engaged_in_io = true;
+        last_engaged_in_io = engage_reentrancy_guard(owned_reentrancy_guard);
     }
 
     if ((flags & QEMU_NET_PACKET_FLAG_RAW) && nc->vnet_hdr_len) {
@@ -891,7 +888,7 @@ static ssize_t qemu_deliver_packet_iov(NetClientState *sender,
     }
 
     if (owned_reentrancy_guard) {
-        owned_reentrancy_guard->engaged_in_io = false;
+        restore_reentrancy_guard(owned_reentrancy_guard, last_engaged_in_io);
     }
 
     if (ret == 0) {
-- 
2.43.0


