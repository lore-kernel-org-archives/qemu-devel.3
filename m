Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B7E606A334
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0ZRy9bg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ3Eb-0001rQ-DV; Thu, 03 Dec 2026 04:36:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3EW-0001qA-Hu
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:36:09 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3EU-00047C-Jy
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:36:08 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso12330832f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796290565; x=1796895365; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n7KsBHj4SKPu7R1oiBte63ia/XrKa8wBuiZgtlZG+q8=;
 b=s0ZRy9bg4wgtplQZ+Qf64/CWWDdOC8dHEUuPRoPec1w0rKZtWR8XkZP7va3XOXzVqe
 /75KwKVHPSAl5mTbSFpqihT3YBBvTN1NPu373SmLiuuFAOUWa05bU8UoxDgww9JUuiYe
 ot67+BbFh8hpN1kFppiEgcmdKGbhngFgP0MzUBNK34OnVKHTRFVNkXZr+RvSH+xQwE33
 BdeupjlNEmeZToll/9Hw+CILuHTCNjBhK3/eozfnNQ1UaaDIUNU47n3P8OnMZdsdcsS9
 2Ksx7KS0UY8b51GstURgM21Y5hqBpDNYAkZL8lojpbtc36hyLwqodscSNsRWlgz7LWBc
 lR2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290565; x=1796895365;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n7KsBHj4SKPu7R1oiBte63ia/XrKa8wBuiZgtlZG+q8=;
 b=YgeAP4PEX1qlGo1J4fqNUT4X0ksTu4PXeQFdnRl5/oI2c7sYpad8/axEE3s5Cr3Z5B
 EF+7DCG7vCh2MbvwAq/qlRBDXIpT1naNxLmmV5bSZBn5p4s3EbHuUq4igISkkVASu7cn
 iKSbu20rQt8K6eflbb/F6hlsmYw0RaKMut8w1PYWFtaSpG6oP9Hof5jGPuP+Nf/WeHmF
 aJ0l+DYmC919eg7sEo8ffW0ThFNkBc6ZL0JEcyvUV7wG7+6n0O7g/pPjmmchQQn8iDB3
 KllqMjoI9DYdmtVovbsutqWE0LkmcX67utRSyOAb3X+R0gDaQoLYKkv6l5EjC8nuo8v7
 CzJQ==
X-Gm-Message-State: APuU4Z/hzWtRA2Tj1EhwlwkDughq/bzQw5xCPi5uGY93gOP7jO/rU3H3
 18qQww+V2xiXKlmprcoOp9PgXKEmuVKCbDL3H2lssdv0gyf0QpwC+0Ws
X-Gm-Gg: AZFdTZe23NhFjudfGHTl/pG6L2HgCpvWo+7+HPpSFDpxmlhAS4DFZbXIceEM4PyL63d
 dksm1OIj4D3h1hI0ByY/hcJKNWQ1wg5GKoc6Nj1UfdEpI3n4IyQCho/wO73k8su70FoTjs+2zm/
 ZFgzdzCOyYTNPQiu9QbhHM8IzIZaZ2nVn/Qy/u21vddmKPowxyzlTDwwU0E6DY9nlcJ58Rp8apo
 5ktKW3po1v5EiZP9nZmpG9QWGnmy35kTSKU68Sz95XA1AWz0QXgvDUqxjxvyWyRpte8NYB/06Ss
 fQwTOZdWcKK0maCnWM8itLtoIqPkfoUVHwTjMIfyi5618eeRh3pyO8lAm6TystnMLm+Ifo/mxkg
 apujx9emLM8S2b0/HzuVtMiDS0GqJMScGMCkZPiykAsJ6L6IC0QHN44SI40ZkLJqFfwrOKvw5vf
 CfOjcEm598QXyYJHaGocax6idh+P+osSiEPhwDL1eqAdgmOf8dEN9xrR+NbIpAdJ+lGgXxdHFdE
 qthfIEATlcEteU7EWTh428Sx4T1OyJHDKrZ/qATTCFRUPl2F69z40ONoacex06nLnUX6ExpKjiY
 zaBUeGiu9fjtT3ym5oUG15mWOPrJBl6BiMiMb7wKmoOwHWAuoIR5OdAKWbspvrxgB7hzBX4cZx8
 3hqeaTuSasQ8mZYADqmY+wiXWJ2GNoQCBxWaQ/cpPqG1+WP7x
X-Received: by 2002:a05:6000:2887:b0:4b3:e5d7:215a with SMTP id
 ffacd0b85a97d-4b3e5d72317mr69906602f8f.24.1796290564501; 
 Thu, 03 Dec 2026 01:36:04 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([154.250.10.65])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4bef07f9e0dsm31800001f8f.53.2026.12.03.01.36.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 01:36:04 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 "Michael S . Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org,
 Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Subject: [PATCH v2] Replace qemu_mutex_lock()/qemu_mutex_unlock() pairs with
 QEMU_LOCK_GUARD()/WITH_QEMU_LOCK_GUARD() in functions with error paths and
 early returns: xen_evtchn_bind_pirq_op(), xen_physdev_unmap_pirq(),
 xen_be_evtchn_bind_interdomain() and xen_be_evtchn_unbind().
Date: Thu,  3 Dec 2026 10:36:00 +0100
Message-ID: <20261203093600.11378-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=drifabdelmalekmohamedsaid@gmail.com;
 helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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


