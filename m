Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51244606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uU4294tq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ3HI-00038X-6E; Thu, 03 Dec 2026 04:39:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3HG-00036u-5H
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:38:58 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3HE-0005js-9M
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:38:57 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so9011821f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796290735; x=1796895535; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fw7HX9i48T2bmCMOF/x5ZpDqKPJgQ3HDXupgBflaQww=;
 b=uU4294tqx8bgkDr5hNFbr78xatK/1TkzH5m0MzOnF50NpBqXaaWtKpwdGgm5UgeHbh
 Iw8j2kM13Z6Ia9ZdBpclLn5yNv6Spv1v0cogNUsVeRYAyn5mNevuzd2wkR+nndx+7j5e
 CKv+73udksqfr11q0kFs2YSclKOqehS29WX1xhVmK/GtOzxW+omB65u/c1dcpy2vmM21
 WnFeDthDq0GQUGohBkvc55J1muYYJ6O6jTThXAMVOp5oeqwBX6BwDuLKIKe8QChJXvip
 kRdiGXiiKaG0tk/ZXV1HDqPL3OFGT1J7Qn8RjJfdAGpYlbLS8kaTdhCSpFMQDQkJ/WHq
 oNhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290735; x=1796895535;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fw7HX9i48T2bmCMOF/x5ZpDqKPJgQ3HDXupgBflaQww=;
 b=gpheJfYUpq08AQr+9LR0CkUdag3CgbSbtM19gItemW50evMlGThKI/FLGI98n9ohDn
 t1m7iiz/94fFL/yTKTLzl00Pyt/Jy70Kp4EJKgp4mrOhXv2rjKZ2XPShzohVSvQeJZ+2
 eAznS7YRSAn4BD+Jusu+c8o9ad8OECf8SB9UGZGUBkIClI4fTcxcZMu9QsH5LNTQV8/m
 a/1e/iBrL6wmSId/VbL+OKXwgVhJ0Z1CjVFnJK0jMkLcmJBi3bKVHSGitOPUtKiI/Hli
 q9Xpv6QpOEZl/qgQ2PBMRp1Bmurv27KwTLe2GjdG2RX+iMRkCWfPDERbIAV8KHkvMMIO
 buDg==
X-Gm-Message-State: APuU4Z99w5O2ybBTB16kRUp88evRxCvz83/nBad5iAQ5WyFvPMeN1uR7
 34enexlJTdYRfD5D+U3npWZUxpbImXC+pfXkryELnKlhnFA5VZIByS0q
X-Gm-Gg: AZFdTZfJE49Fu+l65Tdds61SMKqW+T3+xCfVbNNYKrekWWGhxBACiYdo4MFv43aBbw9
 4F1vQtpKflM/gZI3U1+y/LAXwH9HBlEjmlK+f7ChF8ihxEOGK35C258IEpR5J1aglJ1KsZGhDTC
 FQH+2wfvUCmbAk9ogfZcRkwU+cgK8Dnr1q42q2+eQQFWx7Dm7vXFOjgYudwYTVc91VvJD+MIKps
 ndH0iem5YkclvS0i9I8pS0ese5b+pQHMQX9mP8ZmFeJnce0NkSztiAILZ3wJNkaEixgQVZKYv4a
 z88pUUjqLek2FU4VIEj3dRgQ5k31WahdTEIbiMbtIvzdaF5h5rXqyXo+rjLvnd2j2iTvjoRKwmq
 vZgmPi2WlqSwMSf8/rCEl7S2Qm3wh0URtRHcCewnSzb90FO75Lxn3aNiQrDpKjubu9x3x707GLr
 XVZI5LdyMy3rigaT30tkQqn9KwTJNO8UJfGaTm5r/SoN7ZDcNUrMRYH7HCNctR3P9aftv6c8dUw
 PdKd4e/u9LySC60fY6V3C1TMhun+7sXDL0n/U1a0Ip6/XDletGi7BvVGKWO2eFdhe7FRSMTgjYm
 2MgBe101ejYm4CbmesLslQTlA6/vtz/QDDM+3fRARvLeuMUAI+SijtbTb8pY4QCBY3b9KfZ+pa6
 5uAEY6bUNroeHuSdP0X1Nvc3GXwu0w8RVAlSYuUACJKbwydUV
X-Received: by 2002:a5d:64c9:0:b0:4a7:69c3:94d5 with SMTP id
 ffacd0b85a97d-4abb0e469cfmr80720732f8f.28.1796290734563; 
 Thu, 03 Dec 2026 01:38:54 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([154.250.10.65])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe75sm95559556f8f.24.2026.12.03.01.38.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 01:38:54 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 "Michael S . Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org,
 Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Subject: [PATCH v2] hw/i386/kvm/xen_evtchn: use lock guards
Date: Thu,  3 Dec 2026 10:38:51 +0100
Message-ID: <20261203093851.11510-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=drifabdelmalekmohamedsaid@gmail.com;
 helo=mail-wr1-x434.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace qemu_mutex_lock()/qemu_mutex_unlock() pairs with
QEMU_LOCK_GUARD()/WITH_QEMU_LOCK_GUARD() in functions with error paths
and early returns: xen_evtchn_bind_pirq_op(), xen_physdev_unmap_pirq(),
xen_be_evtchn_bind_interdomain() and xen_be_evtchn_unbind().

No functional change intended.

Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
---
v2:
  - Rebased on top of current master (some changes from time of sending 1st patch)
v1: https://lore.kernel.org/all/20261128103100.357-1-drifabdelmalekmohamedsaid@gmail.com/#t
 hw/i386/kvm/xen_evtchn.c | 62 +++++++++++++++-------------------------
 1 file changed, 23 insertions(+), 39 deletions(-)

diff --git a/hw/i386/kvm/xen_evtchn.c b/hw/i386/kvm/xen_evtchn.c
index 5a986c1e2a..5d09d52ba3 100644
--- a/hw/i386/kvm/xen_evtchn.c
+++ b/hw/i386/kvm/xen_evtchn.c
@@ -1916,29 +1916,26 @@ int xen_physdev_unmap_pirq(struct physdev_unmap_pirq *unmap)
     }
 
     BQL_LOCK_GUARD();
-    qemu_mutex_lock(&s->port_lock);
+    WITH_QEMU_LOCK_GUARD(&s->port_lock) {
+        if (!pirq_inuse(s, pirq)) {
+            return -ENOENT;
+        }
 
-    if (!pirq_inuse(s, pirq)) {
-        qemu_mutex_unlock(&s->port_lock);
-        return -ENOENT;
-    }
+        gsi = s->pirq[pirq].gsi;
 
-    gsi = s->pirq[pirq].gsi;
+        /* We can only unmap GSI PIRQs and emulated MSIs */
+        if (gsi < 0 && gsi != IRQ_MSI_EMU) {
+            return -EINVAL;
+        }
 
-    /* We can only unmap GSI PIRQs and emulated MSIs */
-    if (gsi < 0 && gsi != IRQ_MSI_EMU) {
-        qemu_mutex_unlock(&s->port_lock);
-        return -EINVAL;
-    }
+        if (gsi >= 0) {
+            s->gsi_pirq[gsi] = 0;
+        }
+        s->pirq[pirq].gsi = IRQ_UNBOUND; /* Doesn't actually matter because: */
+        pirq_inuse_word(s, pirq) &= ~pirq_inuse_bit(pirq);
 
-    if (gsi >= 0) {
-        s->gsi_pirq[gsi] = 0;
+        trace_kvm_xen_unmap_pirq(pirq, gsi);
     }
-    s->pirq[pirq].gsi = IRQ_UNBOUND; /* Doesn't actually matter because: */
-    pirq_inuse_word(s, pirq) &= ~pirq_inuse_bit(pirq);
-
-    trace_kvm_xen_unmap_pirq(pirq, gsi);
-    qemu_mutex_unlock(&s->port_lock);
 
     if (gsi == IRQ_MSI_EMU) {
         kvm_update_msi_routes_all(NULL, true, 0, 0);
@@ -2095,7 +2092,7 @@ int xen_be_evtchn_bind_interdomain(struct xenevtchn_handle *xc, uint32_t domid,
         return -EINVAL;
     }
 
-    qemu_mutex_lock(&s->port_lock);
+    QEMU_LOCK_GUARD(&s->port_lock);
 
     /* The guest has to have an unbound port waiting for us to bind */
     gp = &s->port_table[guest_port];
@@ -2112,15 +2109,14 @@ int xen_be_evtchn_bind_interdomain(struct xenevtchn_handle *xc, uint32_t domid,
             if (kvm_xen_has_cap(EVTCHN_SEND)) {
                 assign_kernel_eventfd(gp->type, guest_port, xc->fd);
             }
-            break;
+            return ret;
         }
         /* fall through */
 
     case EVTCHNSTAT_unbound:
         be_port = find_be_port(s, xc);
         if (!be_port) {
-            ret = -ENOSPC;
-            goto out;
+            return -ENOSPC;
         }
 
         gp->type = EVTCHNSTAT_interdomain;
@@ -2130,24 +2126,16 @@ int xen_be_evtchn_bind_interdomain(struct xenevtchn_handle *xc, uint32_t domid,
         if (kvm_xen_has_cap(EVTCHN_SEND)) {
             assign_kernel_eventfd(gp->type, guest_port, xc->fd);
         }
-        ret = be_port;
-        break;
+        return be_port;
 
     default:
-        ret = -EINVAL;
-        break;
+        return -EINVAL;
     }
-
- out:
-    qemu_mutex_unlock(&s->port_lock);
-
-    return ret;
 }
 
 int xen_be_evtchn_unbind(struct xenevtchn_handle *xc, evtchn_port_t port)
 {
     XenEvtchnState *s = xen_evtchn_singleton;
-    int ret;
 
     if (!s) {
         return -ENOTSUP;
@@ -2157,11 +2145,10 @@ int xen_be_evtchn_unbind(struct xenevtchn_handle *xc, evtchn_port_t port)
         return -EFAULT;
     }
 
-    qemu_mutex_lock(&s->port_lock);
+    QEMU_LOCK_GUARD(&s->port_lock);
 
     if (port && port != xc->be_port) {
-        ret = -EINVAL;
-        goto out;
+        return -EINVAL;
     }
 
     if (xc->guest_port) {
@@ -2181,10 +2168,7 @@ int xen_be_evtchn_unbind(struct xenevtchn_handle *xc, evtchn_port_t port)
 
     s->be_handles[xc->be_port] = NULL;
     xc->be_port = 0;
-    ret = 0;
- out:
-    qemu_mutex_unlock(&s->port_lock);
-    return ret;
+    return 0;
 }
 
 int xen_be_evtchn_close(struct xenevtchn_handle *xc)
-- 
2.47.3


