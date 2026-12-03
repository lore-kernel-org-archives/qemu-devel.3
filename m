Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085D7606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G6lVcUyv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4j8-0003lI-7i; Thu, 03 Dec 2026 06:11:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iq-0003YT-Sr
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:33 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007TH-A7
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so128423245e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296281; x=1796901081; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Rw+n0AaG0pCUo8NZxiAXwvDHL2fi8n013J09jsCGu+Q=;
 b=G6lVcUyvsSZLD9NBs183i97tGbCYSbiqgOYtPZU9r/vFYXeYqXg3CleUry7eskdvh7
 DQDvc3S3FGdmQosPAerlrQi9fhkHeeLY6uKXITg8RTHd8lHTZChL3K33uUUY/HknJxKO
 yTy15GLCmK0ZUG3Fz+OFCBUEfYPH+VcvL0XxxR2uy9SeBdM42GRxR4zjGVwbR0i4zN1A
 iL3dZ8VIUK/cRZML2VsdlxejifLKFFKFBOsoMQm8bu1ZxTUvOYNbpI29NAHjmEwr/W+c
 3H+EgYXoh9duj4IZAPa9clOTT2qgNcxLu+IxkqTovLzYlehAQFBYRjdzRMNKHHMZew6B
 R/Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296281; x=1796901081;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Rw+n0AaG0pCUo8NZxiAXwvDHL2fi8n013J09jsCGu+Q=;
 b=k15Xqk9W1sD23d3Qilz8GB9nWwpiZYOGKnXMEn2dInoZUU8/ZsY9lyVEVVejt+nUQX
 OwVb8hP0rXR+8LIf/N90sGTFWIlI9Pwmu0EIfn4staTmKTAAPwQUjECMQr6vu0icuRFG
 oYlg4Nzc36kbYED81Ges5SsPfJ47/huQODyiPloyK/93zzbLmrLyuwks9mRSes5NNWHF
 +9jWBh523Shaqu2T8BIVGw7QHqIOjdFeyxOXabxzWs6ogyuhXKQWO0U75zkGhZD4/mMd
 a8B2nzFkzAjRSaczJ2A2/NuvNDceA8AaPlp5yOshSTMzEg0OMXN4v8Cy33/3EQYMo58Q
 iiqA==
X-Forwarded-Encrypted: i=1;
 AL+hErGrBP4ndhbDLbX49cJy2lS2JyQ7DRMKWPVo+Ip/R+aPdvT7iwEPtHoudkSABHg9IXEln34Tz8ow9A6b@nongnu.org
X-Gm-Message-State: APuU4Z+X+RKVM9njMdKwwfppcSOdmfH+BqS6yPZ6jT9shSLpCVmZZk/o
 NBxXc4IDK6D5EXF/+7ct5qXJdkFwU6kKt2HOR7k8E04zxRPoLtM/80Kc8YtEk20ZvjQ=
X-Gm-Gg: AZFdTZcWhdSCF8qKCTCOZ82Ah/FnaIAK8SxUzOgWfNdBqCnJxAiYYSXO/fOpLzCkk6C
 l2x8dw7MkZ4tfpt+LTPXcsMTPtlHxrjXuNP1rkj7cpWvDNtdhLHgfzraE6fhBzd69bvawDboArP
 /i76T1Yy0l0XDled69PT+Ffzx8hC1XXKCMIX9Xa7yoiLqc9gJxu5fd6ODr2I+lYd3EKmtWWPcYm
 nIWD8f7uTKtcNYrSOUZ7EXfCvDblKI8kfyF48V3UEZ2Jsl+tI8SfBEZUkqyX760QqYI6VtkyWHx
 BjTeQmZ5g2TKA68an5oSJNZYuCr852nY6cij+dljskJVeqiMZy42vl2hYsj1exMP8t9O6IajI8s
 b6M4KRtxtl78+bLDh7NJGJVfFNdfSGKYuug3pdDEy4BAQ6AX52vKFeaMBnhG0iE0aO9xdL/cDPe
 jdWQGoFiUASKO1B/jw4O2ciJV4YkGvFR2569gv1L1mdVdMbuacVA0DqR6PiSpUF8riBQu0UhHOm
 CpkLE7QgrvvJBW85SR+2WI6AKlK458ME0UAvEgeEg8ZoAk1h8Q8DNZLLj/MS0GTjC9ZXvJyVGgH
 GFBDAyzV4H8qh8Xw5P/iZNTUNdxaREJauTrseiuOkvklG1eA6x814ShaDoQk1SPUTwUmQpzph0p
 C0Rm5Dw1OPkd/DGgaHI1kYcDMHaip75urZw==
X-Received: by 2002:a05:600c:8210:b0:4a1:dbdf:17a8 with SMTP id
 5b1f17b1804b1-4bb887e25e8mr829884175e9.2.1796296280949; 
 Thu, 03 Dec 2026 03:11:20 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:20 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 01/77] hw/intc/arm_gicv5: Make lpi_cache hash value be L2
 ISTE, not pointer to it
Date: Thu,  3 Dec 2026 11:10:02 +0000
Message-ID: <20261203111118.1380524-2-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32e.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GICv5 model uses a hashtable to cache the L2 ISTE words for
interrupts which are currently pending.  For this hashtable, the keys
are GINT_TO_POINTER of the interrupt ID, and the values are pointers
to allocated memory containing the L2 ISTE value.

Because the L2 ISTE value is only 32 bits, we can avoid the memory
allocations by having the values be GINT_TO_POINTER of the L2 ISTE.

If we ever wanted to use the architecturally permitted option to
store implementation-specific metadata in guest memory in an L2 ISTE
(which makes L2 ISTEs bigger than 32 bits) then we would need to
return to having hash values be pointers to allocated memory, but it
is unlikely that QEMU's implementation will ever need to do that.

Suggested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-id: 20261201113633.1083586-1-peter.maydell@linaro.org
---
 hw/intc/arm_gicv5.c | 67 ++++++++++++++++++++-------------------------
 1 file changed, 30 insertions(+), 37 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 59b8596bf0c..5a923eae6cf 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -390,7 +390,7 @@ typedef struct GetHPPIUserData {
 static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
 {
     uint64_t id = GPOINTER_TO_INT(key);
-    uint32_t l2_iste = *(uint32_t *)value;
+    uint32_t l2_iste = GPOINTER_TO_INT(value);
     uint32_t prio, iaffid;
     GetHPPIUserData *ud = user_data;
 
@@ -646,12 +646,8 @@ static bool write_l2_iste_mem(GICv5Common *cs, const GICv5ISTConfig *cfg,
 typedef struct L2_ISTE_Handle {
     /* Guest memory address of the L2 ISTE; valid only if !hashed */
     hwaddr l2_iste_addr;
-    union {
-        /* Actual L2_ISTE word; valid only if !hashed */
-        uint32_t l2_iste;
-        /* Pointer to L2 ISTE word; valid only if hashed */
-        uint32_t *l2_iste_p;
-    };
+    /* Actual L2_ISTE word */
+    uint32_t l2_iste;
     uint32_t id;
     /* True if this ISTE is currently in the cache */
     bool hashed;
@@ -674,22 +670,20 @@ static uint32_t *get_l2_iste(GICv5Common *cs, const GICv5ISTConfig *cfg,
      * If the ISTE could not be read (typically because of a memory
      * error), return NULL.
      */
-    uint32_t *hashvalue;
+    gpointer hashvalue;
 
     if (!cfg->valid) {
         /* Catch invalid config early, it has no lpi_cache */
         return NULL;
     }
 
-    hashvalue = g_hash_table_lookup(cfg->lpi_cache,
-                                    GINT_TO_POINTER(id));
-
     h->id = id;
 
-    if (hashvalue) {
+    if (g_hash_table_lookup_extended(cfg->lpi_cache, GINT_TO_POINTER(id),
+                                     NULL, &hashvalue)) {
         h->hashed = true;
-        h->l2_iste_p = hashvalue;
-        return hashvalue;
+        h->l2_iste = GPOINTER_TO_INT(hashvalue);
+        return &h->l2_iste;
     }
 
     h->hashed = false;
@@ -708,32 +702,31 @@ static void put_l2_iste(GICv5Common *cs, const GICv5ISTConfig *cfg,
      * Once this has been called the L2_ISTE_Handle @h and the pointer
      * to the L2 ISTE word are no longer valid.
      */
-    if (h->hashed) {
-        uint32_t l2_iste = *h->l2_iste_p;
-        if (!FIELD_EX32(l2_iste, L2_ISTE, PENDING)) {
-            /*
-             * We just made this not pending: remove from hash table
-             * and write back to memory.
-             */
-            hwaddr l2_iste_addr;
+    if (h->hashed && !FIELD_EX32(h->l2_iste, L2_ISTE, PENDING)) {
+        /*
+         * We just made this not pending: remove from hash table
+         * and write back to memory.
+         */
+        hwaddr l2_iste_addr;
 
-            g_hash_table_remove(cfg->lpi_cache, GINT_TO_POINTER(h->id));
-            if (get_l2_iste_addr(cs, cfg, h->id, &l2_iste_addr)) {
-                write_l2_iste_mem(cs, cfg, l2_iste_addr, l2_iste);
-                /* Writeback errors are ignored. */
-            }
+        g_hash_table_remove(cfg->lpi_cache, GINT_TO_POINTER(h->id));
+        if (get_l2_iste_addr(cs, cfg, h->id, &l2_iste_addr)) {
+            write_l2_iste_mem(cs, cfg, l2_iste_addr, h->l2_iste);
+            /* Writeback errors are ignored. */
         }
         return;
     }
 
     if (FIELD_EX32(h->l2_iste, L2_ISTE, PENDING)) {
         /*
-         * We just made this pending: add it to the hash table, and
-         * don't bother writing it back to memory.
+         * Either we just made this pending and need to add this to the
+         * hash table, or else it was already pending and we need to
+         * update the hash table with the altered l2_iste value.
+         * Either way, insert or update the hash table value, and don't
+         * bother writing it back to memory.
          */
-        uint32_t *hashvalue = g_new(uint32_t, 1);
-        *hashvalue = h->l2_iste;
-        g_hash_table_insert(cfg->lpi_cache, GINT_TO_POINTER(h->id), hashvalue);
+        g_hash_table_insert(cfg->lpi_cache, GINT_TO_POINTER(h->id),
+                            GINT_TO_POINTER(h->l2_iste));
         return;
     }
     write_l2_iste_mem(cs, cfg, h->l2_iste_addr, h->l2_iste);
@@ -1268,7 +1261,7 @@ static gboolean irs_clean_lpi_cache_entry(gpointer key, gpointer value,
     CleanLPICacheUserData *ud = user_data;
     hwaddr l2_iste_addr;
     uint64_t id = GPOINTER_TO_INT(key);
-    uint32_t l2_iste = *(uint32_t *)value;
+    uint32_t l2_iste = GPOINTER_TO_INT(value);
 
     if (!get_l2_iste_addr(ud->cs, ud->cfg, id, &l2_iste_addr) ||
         !write_l2_iste_mem(ud->cs, ud->cfg, l2_iste_addr, l2_iste)) {
@@ -1394,11 +1387,11 @@ static void irs_ist_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
         if (!cfg->lpi_cache) {
             /*
              * Keys are GINT_TO_POINTER(intid), so we want the g_direct_hash
-             * and g_direct_equal hash and equality functions. We don't
-             * want to free the keys, but we do want to free the values
-             * (which are pointer-to-uint32_t).
+             * and g_direct_equal hash and equality functions. Keys are
+             * GINT_TO_POINTER(L2_ISTE). We don't want the hash table to try
+             * to free either keys or values.
              */
-            cfg->lpi_cache = g_hash_table_new_full(NULL, NULL, NULL, g_free);
+            cfg->lpi_cache = g_hash_table_new(NULL, NULL);
         }
         cfg->valid = true;
         trace_gicv5_ist_valid(domain_name[domain], cfg->base, cfg->id_bits,
-- 
2.43.0


