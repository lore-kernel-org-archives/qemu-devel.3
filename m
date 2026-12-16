Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F64A606A33E
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n3pUtAb1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdvsL-0007vR-K8; Wed, 16 Dec 2026 15:45:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsI-0007uI-Av
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:45:22 -0500
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsF-0001B8-P6
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:45:22 -0500
Received: by mail-qk1-x731.google.com with SMTP id
 af79cd13be357-94965745d92so7856085a.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 12:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797453918; x=1798058718; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tbYWiiR2KVMFdwy+JsgaawC0xVG2ov50rJBe8ATYr5M=;
 b=n3pUtAb1aNjlDHJRPBbgvA5sdkmQt6l2eTccElrlmumRIsrF9hyhmERTpIo9Dxq5G4
 x/WNpkiw2riBlReaBa5OLDN1yibNhuqR3tSu5WIWKfYqKUzJhxZXNKKC2lmaIeP+Bics
 kk9Bg3Yo7xq++WM3AbZjDhqAPR43sximeMFN1T8x5J6k+gpOOwFm9fKtNYTjXYx5xcYK
 FXnY33QYpzquBjx0TGPvKpOdH6d81SAWwNLFoYHIY5GykpW1x6Y6SGCw58774AWPZQ5b
 o99rcTHV31U8Iz1FS2zSyv48v6+PrwbpUcZv3d3UQqp66kmRNZIgUISWBZ01OBNEyzRN
 Vhhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453918; x=1798058718;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tbYWiiR2KVMFdwy+JsgaawC0xVG2ov50rJBe8ATYr5M=;
 b=n2owSUsUXbfnyKwDvTMWQNDxnilVFHGzrHkJhSS7f+dJpO8otQc1JtUtgT+vWSaikP
 ihtHHjACFkrtaYho0w+tEzJYZNOK5MWp9ugHvWj3JSP3LIlTIaSKYVjfBTOdsSLYK+Oc
 +4nEKkPKQedQK7gY6j0cnaaHnmDHsXdajOonYXeu5IWe3bjaw8TXkYFPfAOVwXcBNin5
 nP4fcI8XdzExcoTp1qQtG5rlplkgaadr09qaUVA2Z2WkrtsrNLyk5uYUoLeXT9B2Xbho
 0G/Or7xMNOuoC77xefG7tAf6vd65ATL88ObpbbnxL9f3y+LME0eG/VmHpEwyMDbaklW1
 Nsaw==
X-Gm-Message-State: AB4q+uHV1eVZ091mRe55OyIET8SyaoT4mgoTqifssy+SRSgInGT0osUH
 25es9+Y3tJcCBycksHSC4xpb0DO/6FOWnOzroLOdNlYPg6oEHBA/hlbMFdKmwFZhhsI=
X-Gm-Gg: AZFdTZeK5QlzsWVAEhvCDaLi9VSYm/uxKRn6fV4wWLnOLAVsWfQGBagTb2dxDVgnXBN
 tGWq5f2WOogU9XB/tgYBokW6MOYWQhRQEY8Ozm9SMRf5/yJu/PrB7zbmllH1FDxsJXBz6payc99
 pQ1CEckNbmXrfycPGd49S+T5Q+nj1ySZaLoH/lMp3U2FRGKDe8CuYlcjul+KaxMpcL0K6vD3+UJ
 gBjbuClMtpqGDJfwOQXNNzjRJiEqjiCg3kHKsOv3ijd+KZAkIcxlnIA3OjWpJdltSR91ht296dO
 nXn67LEMUUR/TO0gqxDXiQysp+uj3vm5302fry0a7460Mmik7fJ/S0MaWXgl8wxvi3gnqU84+Xo
 aL46GEVdGeun8OXHrXU/Yfl3z7D2I7yoMrXYnkE6nRY728MdOfGMsETqkoofX1nP4wKrtc6rpYP
 SKbmOwHtERmLJa0BdmDcDXbBQC1JCHXYUr5oMMYJn/j9OMKHn0YR2kaMiNyd7xGjt+8YqiwkEXw
 0xi+xsm8XCia4ELDALaP2FVBAy0llYUDqIydRWP6Pca7esjXsBngyTQRte7UkVPbh/am+Qro1LQ
 ZarUdBCvw/kBgIfmXbeaH4yUrfklEQF1kcYWCsVRqtkkJZiMS+fFL3fitWFhealgjb6rx4Xt0eS
 cX9CBUCjxkdLVFRDxnD8l
X-Received: by 2002:a05:620a:1713:b0:94b:989:bde2 with SMTP id
 af79cd13be357-94d48a87f17mr801713285a.31.1797453918431; 
 Wed, 16 Dec 2026 12:45:18 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243586fee6sm27045136d6.42.2026.12.16.12.45.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:45:17 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Wed, 16 Dec 2026 15:44:24 -0500
Subject: [PATCH v4 2/3] target/riscv: extract check_sfence_vma() from
 tlb_flush helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-riscv_tlb_page_flush-v4-2-4b5ace4c4658@baylibre.com>
References: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
In-Reply-To: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
To: qemu-devel@nongnu.org
Cc: Trevor Gamblin <tgamblin@baylibre.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797453906; l=1856;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=IR6FPbhxcav0nMpp5tkB6RvcVncLzZR42XXUHLT3mqk=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QMc12GB+EJ7nms/XHHHrXp7pirmeXd8XDUw70yzQ8g6UPO8GrHPYO7BGPv6qvLOmb3ZZTOTf8+J
 pS3togC4oRQo=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=tgamblin@baylibre.com; helo=mail-qk1-x731.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Create a new function to encapsulate the privilege/hypervisor checks
performed inside the tlb_flush helper. The idea is to pass GETPC() as an
argument directly to it inside the helper function. We'll use this
function in the following patch for the new tlb_flush_page helper.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 target/riscv/tcg/op_helper.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index f9c79fe6b9..43192969d4 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -660,21 +660,25 @@ void HELPER(wrs_nto)(CPURISCVState *env)
     }
 }
 
-void HELPER(tlb_flush)(CPURISCVState *env)
+static void check_sfence_vma(CPURISCVState *env, uintptr_t ra)
 {
-    CPUState *cs = env_cpu(env);
     if (!env->virt_enabled &&
         (env->priv == PRV_U ||
          (env->priv == PRV_S && get_field(env->mstatus, MSTATUS_TVM)))) {
-        riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, GETPC());
+        riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, ra);
     } else if (env->virt_enabled &&
                (env->priv == PRV_U || get_field(env->hstatus, HSTATUS_VTVM))) {
-        riscv_raise_exception(env, RISCV_EXCP_VIRT_INSTRUCTION_FAULT, GETPC());
-    } else {
-        tlb_flush(cs);
+        riscv_raise_exception(env, RISCV_EXCP_VIRT_INSTRUCTION_FAULT, ra);
     }
 }
 
+void HELPER(tlb_flush)(CPURISCVState *env)
+{
+    CPUState *cs = env_cpu(env);
+    check_sfence_vma(env, GETPC());
+    tlb_flush(cs);
+}
+
 void HELPER(tlb_flush_all)(CPURISCVState *env)
 {
     CPUState *cs = env_cpu(env);

-- 
2.56.1


