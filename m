Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0256606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Be9VD9zr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHo-0007EW-80; Fri, 11 Dec 2026 18:44:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGz-0004xJ-TQ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:37 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGv-0002sP-Kb
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:32 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso724052a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032606; x=1797637406; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pPdaunTSZ95x5iNgV8QfbUOCj9+VTDCwKddp3UV8I8w=;
 b=Be9VD9zr22ZZXbR4TF5oMSQV+6r6uwjWJU+Ra6fv2EPAI3CQYTTaaRPffLJrseZC21
 c+JzGau5L0Zm+2Zh01zDCyZ11TxqsTGDrhvWMb0QDpL535McXZjT4TpDxvfDiu0NYTBJ
 Oio271SqdzKaEu6zbQfVe9L12sgpvubPSLc+dMjkjuiMLVf5I7cgwAcvGWLrUrumhZEy
 cf9p4cVQ4EB++LgKaqbYt4AbS1jpJcwYYf9JNx7Dng5K7ckuNPHsli8dpEI2eSKBVI45
 FWoJ7tFGhvCdkIC5QM6BhxKJ1MvQa6XaYZkcgkC8r5HDHzsVaWkuJk9eC2H9u++9kRID
 ocEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032606; x=1797637406;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pPdaunTSZ95x5iNgV8QfbUOCj9+VTDCwKddp3UV8I8w=;
 b=rN+Kv4Cy2VJWmg/2kMsi4+6i/E9B12vNZNqbHSh1RLEBYgnxnVR44/g1oVPpv+ksTs
 BAhJlIZ6sq74HlBQDPcwRYPvUypRJiWAIG5O1w/F2F3jwkN8iG9k14B/E0dUuPfBkc8I
 pCuf17bTfrbXqEa7CU6lBl86Fv6+2O2+IAJIdHYOtKI5qqizPv7/SYx9nRAShs5q01T0
 wOwX8kRvu4tR4Oigr1CnsAPyARzrvjXWGtWwJJxQAoVIfWusqCxDyKltLiQM20RegrxB
 r9yolRwmFwVcNRZM7BE4nadbs4/ezBFGxaX66ryCLrXJiq0aOLQqFs/oKMLCs1CWmJ/C
 ItDg==
X-Gm-Message-State: AB4q+uEbP2hRT+xWxlUof/1e5OyKgvlylPB4kRrzaMwl0Tad8H2xVt9L
 E9PEUYfrh7bC0XAxqQ91pT/AVYn7hdvf5ZeygEdKJku+DN9RfK12WaefKq8GPSOxWMxgxsO12B2
 NvGOf
X-Gm-Gg: AZFdTZfrCshzYXGupfbv8/lZKvXb7k6U/tWQsFtzq3//GwH/zMUQp7lg+Y7p0aW+hxK
 09DcAtQ0fNMNMp5hZzwn9PutPz/K8o97hjaVAfP0XuxiyjlNpqX7N7dzyzrTFauSdeZTh3XOc7t
 Olvn41QCtMQMe/7I2LzzAdfRgbPbVEoXTQd+1sn5pI0dfm9Qcj8OCJmCa+HScWycgGgF0K585kj
 wU33xVSaqptm38xi44ByaByNcJh1sdncfBOG5oHrkSsQ099yQ+Ic85zeUSI3Gyqe/y8vl/FDJZO
 VBczi0knWj/DXorDlHgi1f6ZDNbxr+Vf+4PzxtM+LrihgKKG5JXJtLE/SZGX5IOBTRDMFI4sg9K
 LxWf6gLIWKYiQj14OUL3aHNy7Nb86XWI9jLy0BtTHdEHiV7i9mh6vP1z606lrsr5PSXpHYRkFfB
 2wv5ehv3iAwshoP0Tc0uTMwXlP5uVhIFXr+ti1Vx35fHO6ZvPnllUJ5g/Z2lDP7jXGc1E6RTLbh
 4QaYd3fYlj01VIk7A1YRFOBVAM+IDbnAq6af+JHwMYF1DXyB5qMAQharxK6twi/MPch/qslZE33
 oPHNSF44/kKJjF2W6HRzR2qRcjOi9nfVN8RPk+Xqae/FIyGB0YVjEnNDvnqkaoUX11jN7rWdHiG
 2mo7vvGADnQWQo8EVDQ==
X-Received: by 2002:a17:90b:5348:b0:3a0:d7f2:5a58 with SMTP id
 98e67ed59e1d1-3b8dd5e5066mr247834a91.3.1797032605958; 
 Fri, 11 Dec 2026 15:43:25 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.24
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:25 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 36/51] target/m68k: Do not call tlb_set_page in helper_ptest
Date: Sat, 12 Dec 2026 10:41:47 +1100
Message-ID: <20261211234202.2345016-37-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1031.google.com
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

The entire operation of ptest is performed within
get_physical_address as part of ACCESS_PTEST.
There is no need to install the page into softmmu.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/m68k/helper.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/target/m68k/helper.c b/target/m68k/helper.c
index 620fee18ec..bd89109ab6 100644
--- a/target/m68k/helper.c
+++ b/target/m68k/helper.c
@@ -1472,7 +1472,6 @@ void HELPER(ptest)(CPUM68KState *env, uint32_t addr, uint32_t is_read)
     hwaddr physical;
     int access_type;
     int prot;
-    int ret;
     target_ulong page_size;
 
     access_type = ACCESS_PTEST;
@@ -1488,14 +1487,7 @@ void HELPER(ptest)(CPUM68KState *env, uint32_t addr, uint32_t is_read)
 
     env->mmu.mmusr = 0;
     env->mmu.ssw = 0;
-    ret = get_physical_address(env, &physical, &prot, addr,
-                               access_type, &page_size);
-    if (ret == 0) {
-        tlb_set_page(env_cpu(env), addr & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK,
-                     prot, access_type & ACCESS_SUPER ?
-                     MMU_KERNEL_IDX : MMU_USER_IDX, page_size);
-    }
+    get_physical_address(env, &physical, &prot, addr, access_type, &page_size);
 }
 
 void HELPER(pflush)(CPUM68KState *env, uint32_t addr, uint32_t opmode)
-- 
2.53.0


