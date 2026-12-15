Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2946606A326
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=W1WbHdcZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DxNbtOBL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTjT-0006Xv-Pb; Tue, 15 Dec 2026 09:42:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xdTjP-0006XV-O7
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:42:19 -0500
Received: from fout-b1-smtp.messagingengine.com ([202.12.124.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xdTjN-0000rt-Iz
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:42:19 -0500
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.stl.internal (Postfix) with ESMTP id 59D981D00069
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 09:42:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 09:42:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:message-id:mime-version
 :reply-to:subject:subject:to:to; s=fm3; t=1797345732; x=
 1797432132; bh=NvuphicdTfy9Xp2fZwMFchpwRbrsnAFLqRanZVVuEgw=; b=W
 1WbHdcZvzVLrywF8bGXWy8k2ama6zhBtJN6J5EIzzRLX+vqwqTtbn3Nk+rGej1kh
 iMCRZCkR0Fl3tjQTYZJKD8ZrUht0UfJGlpUnpHri4TnsQLeOa0lq6xmGxKMSKu3B
 NwFq5of1VUieQZeJMqiv1oKSdr/gRkEsSljZujNebmYdp4T4Q9FPIOKCs0pyOKxp
 49NFCVUJQOB3cF3CBqaLHtHq7sIRc9vj2WS+yw2cRKL2J0RXtsER3w/YnYzN/3mU
 M932AG6qjUkq29lrsNTTm2GBp9E/jvXngAJ4t+pNM55cO3rAZ8HQoKE29vSx8G8/
 Ttygs0NC6JV9byTLvNc3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1797345732; x=1797432132; bh=NvuphicdTfy9Xp2fZwMFchpwRbrs
 nAFLqRanZVVuEgw=; b=DxNbtOBL17+SJ7mt44hn40M+6Yx/Fbbl1nxDFJIG55ws
 XFRitww4CeZ7CzELOwR0hqaTBkxfLnGY8b22W7cHVE/xhQkXE1JNdrU4bBHxtt46
 XlnNhzV/dWsqxoXF2z0//8d9V/zlmVpzh0SdonSatEBuegXN7PLxw6PWSEieqPxa
 J+Mei82Zh2oSsvk/HkvyEtrj4Ph7ZIjP/7yCxsB8RZi509owMp6vJyQFPOnJMlJa
 +lgMH0CnMQycN7dUXjUUjfzEJBYgK6jNVH3ew+aKcPNfYeDc3ofRbLPpkkp8Obfe
 F/7gVymMXCpVCUoehz2tQYa2zGNETneB6qf4SxhCDg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797345732; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:kxb0Cv0W5c9L/se7S341jtDnGawr6tjBgIybgYKonkRBNcH
 Diw3ekyN2G17wFX3hOACdgc9iHCiimwP/NeZ+laNnEPEiCUwZzkN3eXhZI91SQQD
 0WNba6jZlcYYXhS0cUlNtSSiA2nRbY0HdULUlepB4226pElTjEFEHEHm6FpNVFoA
 rzr+JRmbdieM3GvYhQ8nkOvzYnacNX7g6OYMK2XOLScnqmY5Drwz3ezZxfoZYhN0
 Cpq7j0/9oRSqizIAkDsYnTj4QdJU/FBTsagxLBf2kCiiYgSuxpTmK+pU9f8zKE8P
 asF7HzAdaM66FgRnWBH/GPMxFFjCNLgjnqY/jmA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:seyqG55m6AM53Oxbz2BqsSArgi1swUvhJdJzE925Rls=:4vPdzGFHGvkaRR7/wmkDCQupS0Ovkp09X+8Els3FxzQ=;
X-ME-Sender: <xms:wlEha-z41o8zzn9bTb2wOSE2jHB3U_wr5-pczEu1iwtVAdCR1ZaQhQ>
 <xme:wlEha-nvUyHg27RwNiGiUvUn0xXKRfJBa8nW-kEKB-5FM38Krm81aZz88UeV4KI9t
 K_grc5mJYU0jPWY4Sw41_N7DqRgyV1JsI7qsgW8PissUq4bLzXmizZS>
X-ME-Received: <xmr:wlEha_cuqa7o_Fqf4a8YEcrAtUqITOShrRZSDdRGiD1cINTjfTl286muoLrGJ1sr4ilJiVeTDlFEG8DZC7tFvSdJFj6BvpWsdKKMrcJXsV-h99ITZXNlaIKqOw>
X-ME-Proxy-Cause: dmFkZTFQ2AfKYfJzYGm4vdC5x00UXvXVtUNBjcltc9NASiQk53CtpeIK50SeUoQjUtGD0+
 I1PB1IggX7e9FW+vtqUgr7BSLInNZq0ntIF6hYqlRpzDubeU0AzcKSpNG3P9cD2MsSHHkm
 ItG7a44+ioMUpIYAm4JqhxQKaDYAzBPH6PheElKPoVT8lUruFQAqzLOXjZmFCHOxiJGx74
 FPerq5Tjslvf+tQXGVsjIV4ky/dUJHoECQDe6GCiWZRwZgp1H8e+H3LYvKv+eejzsa9G5+
 QkP6zETWuHqY4v8vWl3bqUEhs+E51Ax7wrH1qQpCN88q0Aq21ek186rumsTEWAzc5xCSkI
 3NgOxgD72b2FYXE4u4cRSOiS3V3xMcA/cK7LWGABYuSEHLeNEFhsBsYg/XSi/vP+8s41PJ
 fpQ6HpsQ5/7awJ5ME+4ArIPsVpa2yQVdfpWP/UQfkZs+hUQ4644ueTrh3fvmxWOPhN/5Cv
 F0Cxyq0R/ZkCseNQ+j5eco7gEgrB2ESAZ84S9KVEeNIpfjcTusiAbRxG99sHUgzq/n0Gs7
 Qjn5kkuDuRL5GuOaxWy0H5OFH+4xpJKM24HJu7wZt+BEnYDKZYmlceQxdb3BLPz+dhyRRp
 ey6Q9Fp8Sc1pmb4JzJ44F8fPV8Z78pgLLtg7ZQwMPHgWFr40c+0ITDyMLQeQ
X-ME-Proxy: <xmx:wlEha8rgwI0anT4nBkMC_Mx68Vuszltb1iMtm281arPQZJ4FAQritQ>
 <xmx:wlEha146yz-t-wqkGpjhTsC8JvHKBBz93JvAk4BBHwpLs55UzaRB3w>
 <xmx:wlEha6rRavvkl1q9BZCKDCEbEQZ32aKVli69x7-EH8iIPSsrGhN4qw>
 <xmx:wlEha_h88yOoZsOuuOr7bwP02wCbzryGqd4vErFXcLpazIrwuOTLLw>
 <xmx:xFEhay50r58R48jeadDJZR-FgRlJr968OB__X23E8TdTEr-TVboz5KvR>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 09:42:10 -0500 (EST)
From: Klaus Jensen <its@irrelevant.dk>
Date: Tue, 15 Dec 2026 15:42:03 +0100
Subject: [PATCH] event_notifier: make event_notifier_initialized()
 available on win32
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-add-event_notifier_initialized-win32-v1-1-0d24701dda1f@samsung.com>
X-B4-Tracking: v=1; b=H4sIALpRIWsC/yXNQQ7CIBBG4as0s5ZEQKnxKsY0FKb6GzM1gNW06
 d1FXX6b9xbKnMCZjs1CiSdkjFKhNw2Fq5cLK8RqMlvjtNF75WNUPLGUTsaCAZw6CAr8HTNH9YJ
 Yo2zrDm2wmt0uUE09Eg94/zan89/52d84lG+b1vUDQe2vUIgAAAA=
X-Change-ID: 20261215-add-event_notifier_initialized-win32-37687c31e64c
To: qemu-devel@nongnu.org, Stefan Weil <sw@weilnetz.de>
Cc: Klaus Jensen <k.jensen@samsung.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2000; i=k.jensen@samsung.com; 
 h=from:subject:message-id;
 bh=DEol08/Y6E6Chvc4/KMAJjyv2Mj//4KHMWSQgJf0C6Q=; 
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0o0bkFGdEFaTCtrQTBEQUFvQlRlR3ZNV
 zFQRGVrQnl5WmlBR3NoVWNKU05SYnVIMmMrd0xOdERkejhmcUJLCjg1bCtXaGJsNEwzOFlKSzZM
 R3RyY29rQk13UUFBUW9BSFJZaEJGSW9NNnAxNHR6bW9rZG13RTNocnpGdFR3M3AKQlFKcklWSEN
 BQW9KRUUzaHJ6RnRUdzNwYlc4SC8yZ3RFa0hlZmVFSUYwWWhZNmlXdTF1T3FxMzBhWW43ZTJuQw
 pOaFpyV1RUdkJFWGlLdHVNZ3ppQXpqSXVSMnRjYjl1Wi9QMDdMa29temt1ZDllbjRZVjRKYUR4O
 WpzWE5Rcy8vClF4Um55MXRLMDNIVXh4RGtEd015SytsSTFMSE1EZkwya3RoSmdiVUdrYzYySXhz
 Rmgzczc2b3BzL0JlMWszeGUKODUzY2F2UTRzUElpaTU5b052bDF6SkdpMFVjN0w0c0pDQmdtNTB
 nUUZTUS9BZGMxTkdXS1FaalF5a3ZYNkVmNgpWRWRxT2RkT0NLbGVuSC8wZy84WU9yTFdRMGF5YU
 VDU0RsYmwzNWx6S0FNS0JlNDAyeWNhMktub0RsZ3c2c1BoCisvQzBNeEhsUmRma0h0amFQMW9tb
 nUvVFRnU3RLZzJLZWkrR0FNbWVLQlpDWGFGYnRIUmpRS1pqCj0rNkp6Ci0tLS0tRU5EIFBHUCBN
 RVNTQUdFLS0tLS0K
X-Developer-Key: i=k.jensen@samsung.com; a=openpgp;
 fpr=DDCA4D9C9EF931CC3468427263D56FC5E55DA838
Received-SPF: pass client-ip=202.12.124.144; envelope-from=its@irrelevant.dk;
 helo=fout-b1-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Klaus Jensen <k.jensen@samsung.com>

event_notifier_initialized() is currently only declared for POSIX
builds.

Implement it for win32 as well. The HANDLE member is set by
event_notifier_init() and cleared by event_notifier_cleanup(), so
testing it against NULL provides equivalent semantics.

Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
---
hw/nvme uses event_notifier_initialized(), but it is currently not
available for win32. This adds it.
---
 include/qemu/event_notifier.h | 2 +-
 util/event_notifier-win32.c   | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/qemu/event_notifier.h b/include/qemu/event_notifier.h
index 820efe772291..c89cef199d4c 100644
--- a/include/qemu/event_notifier.h
+++ b/include/qemu/event_notifier.h
@@ -34,12 +34,12 @@ int event_notifier_init(EventNotifier *, int active);
 void event_notifier_cleanup(EventNotifier *);
 int event_notifier_set(EventNotifier *);
 int event_notifier_test_and_clear(EventNotifier *);
+bool event_notifier_initialized(const EventNotifier *e);
 
 #ifdef CONFIG_POSIX
 void event_notifier_init_fd(EventNotifier *, int fd);
 int event_notifier_get_fd(const EventNotifier *);
 int event_notifier_get_wfd(const EventNotifier *);
-bool event_notifier_initialized(const EventNotifier *e);
 #else
 HANDLE event_notifier_get_handle(EventNotifier *);
 #endif
diff --git a/util/event_notifier-win32.c b/util/event_notifier-win32.c
index 9352da4699c7..569617180d4a 100644
--- a/util/event_notifier-win32.c
+++ b/util/event_notifier-win32.c
@@ -27,6 +27,11 @@ void event_notifier_cleanup(EventNotifier *e)
     e->event = NULL;
 }
 
+bool event_notifier_initialized(const EventNotifier *e)
+{
+    return e->event != NULL;
+}
+
 HANDLE event_notifier_get_handle(EventNotifier *e)
 {
     return e->event;

---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261215-add-event_notifier_initialized-win32-37687c31e64c

Best regards,
--  
Klaus Jensen <k.jensen@samsung.com>


