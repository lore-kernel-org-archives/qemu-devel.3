Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA35606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bjtKI5ef
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdYn-0001EG-Lr; Thu, 10 Dec 2026 07:47:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX3-0000Tu-Sw
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:02 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdWz-0000AP-Pr
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:45:57 -0500
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6b894a5ce3dso2495576a12.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906750; x=1797511550; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fHq9E+ESh8mLhWpFBfhhZuLeF1MUaVaTiJEzESFQOdk=;
 b=bjtKI5efpm1maP+UMtMTm/NGJlebTyil5KlkTS/NMiT6YCWYYF8qs8hCuBNpFqLtWP
 Xy2XRlbEEdq1FFvygr6EFQqgDzGEslhu5SuHicff6YdPoGsN8qzNnfLLlFFp0Z0r9xbE
 idRb1UWlJbwxIvpJQLOyyqJZtZ1E05yjwpHZcJWyzcVEldnfHS6P+CqnvPp7m5/RW+Rg
 zKWcoP33Turga6Son8aHyPLniQzZB1klT9v1Lysn2QAyUJ+2c06+9BcCdVbJIzJuvsuw
 Z+CGQAf99WmRWwsWGoZNzZ2ZgC9sW3V5y/QFMODa3VB3V6FlhWWynTPHd62VRwwBWk3d
 04Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906750; x=1797511550;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fHq9E+ESh8mLhWpFBfhhZuLeF1MUaVaTiJEzESFQOdk=;
 b=kYFm/v4WKufdAeZIo1cMAK2o+81NRrtQw6/1eHsVurUwW7AMoj+d39vTrFT0B24Ck/
 BdZZAUr5MsfgkkLsTdoZK75htYTNqXgzrg9YpdXOAusgraw06D3p5KhMjsoW1JzUmC4r
 r2hFJh8UkbOOPayUfdR0/zaeYYrUq+FY7PrqcfFZ0DRNwZoGA1dxvzTpAJPU3ZQw3e2S
 BZAVfj5ocbAZfgNHYjDqlnEQF6HPZ6fDNZ6Zg0AUw7tbIvpp+b5ORooNbCVOPnbqNJ8I
 6RwUJt7gAj44ubzzSoBI8fagYeN0opYrSRYxrNCSRfPZsewI+lR8IVA6DAEPlsCE5W4Y
 cxYg==
X-Gm-Message-State: AB4q+uG8Z6twVmHFV0wpdL/bytNsdY/N/DXAZHfK7+ounPqiSuh6kO89
 VCX4sPsThBu7HTuFL1Vm33CEpY0npUIMPoaSi/FBYSvaPnZRWuc0if0afDpHLIhT11V2H32YnJl
 ENx8Tg7I=
X-Gm-Gg: AZFdTZcs0XB03xnSVz/6VsLJXmhN/S3L3IXnwZyV8nqx0i0g6R4Q8WQ3Fosx1d8omvT
 Bsf8K1LLrFDtTz2kRNr0Hd4cn9Tyyiiq30hgn1qxp+S2Jf6Ijd19dQ+6iMRc05uyAzxQzLaqCgg
 LOx5JbFnkQOLjufcT2HGDaSRzOXSVMUtseNdCFOpyhf0PU6airNi+lOmakBTiujWmftveLK6MJr
 Zl4ljjzciAAogf+6Y5d7MERzdQpYG6jtbVXzYH+8D1eBSMcukeaPo7K8M74Tk5UotRuRYPltrbE
 st6iLRt4tEO3Ym0dD/attFldY+xU2+1Qgsq53QRdWsdyQKP5+hO3exHfjq5f4noigMDWPXw+WQ6
 XsDGU1WKfUU26YDqgownidQfrKkU3Cyhvudj/UyeM3wLmgpUUh7G34GDq+NbJ63jLFrEXdcj1ju
 jUWNASghSARwtkRIG7RfruZnL/xDNBiB5b53+PfQTmQ8obMT4ZsTVaXQxcRSoSMFE1uAc6KIIbA
 coscYofhpR9wPMBhtZtGiplOszCjf43LxnC/l6TRfgsVi6pzGrqXVYM7Ws1SLS04fSkUxPCXdwm
 2qIsg5ho5nYKEAhe106AVrjuMfon8FgYEvi8vw0CuqDPQQyXFsiwluLfGXZrFtNKq/e1az85XI4
 8qTv8YMdRaFM17J8BNAs5I5/T0lGKPn2bCDcSaxn8quZ1xj6mjPrdAL/vnbTw/Pv61g==
X-Received: by 2002:a05:6402:1f45:b0:6bb:d63d:e313 with SMTP id
 4fb4d7f45d1cf-6be65dd878fmr3940183a12.13.1796906750453; 
 Thu, 10 Dec 2026 04:45:50 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:50 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Torbj=C3=B6rn=20SVENSSON?= <torbjorn.svensson@foss.st.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 01/10] target/arm/tcg: add PAC related instructions
Date: Thu, 10 Dec 2026 13:45:36 +0100
Message-ID: <20261210124545.79727-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x535.google.com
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

From: Torbjörn SVENSSON <torbjorn.svensson@foss.st.com>

This commit adds the pointer authentication instructions from the Arm
v8.1-m PACBTI extension.
While the instructions are properly recognized, they are all NOPs.

Signed-off-by: Torbjörn SVENSSON <torbjorn.svensson@foss.st.com>
Co-authored-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpu-features.h  |  6 +++++
 target/arm/tcg/t32.decode  | 21 ++++++++++++---
 target/arm/tcg/translate.c | 52 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 76 insertions(+), 3 deletions(-)

diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
index b0edec2837..9c534b3e86 100644
--- a/target/arm/cpu-features.h
+++ b/target/arm/cpu-features.h
@@ -114,6 +114,7 @@ FIELD(ID_ISAR5, AES, 4, 4)
 FIELD(ID_ISAR5, SHA1, 8, 4)
 FIELD(ID_ISAR5, SHA2, 12, 4)
 FIELD(ID_ISAR5, CRC32, 16, 4)
+FIELD(ID_ISAR5, PACBTI, 20, 4)
 FIELD(ID_ISAR5, RDM, 24, 4)
 FIELD(ID_ISAR5, VCMA, 28, 4)
 
@@ -613,6 +614,11 @@ static inline bool isar_feature_aa32_m_sec_state(const ARMISARegisters *id)
     return FIELD_EX32_IDREG(id, ID_PFR1, SECURITY) >= 3;
 }
 
+static inline bool isar_feature_aa32_m_pacbti(const ARMISARegisters *id)
+{
+    return FIELD_EX32_IDREG(id, ID_ISAR5, PACBTI) != 0;
+}
+
 static inline bool isar_feature_aa32_fp16_arith(const ARMISARegisters *id)
 {
     /* Sadly this is encoded differently for A-profile and M-profile */
diff --git a/target/arm/tcg/t32.decode b/target/arm/tcg/t32.decode
index 8ae277fe11..3c1dd9b0fd 100644
--- a/target/arm/tcg/t32.decode
+++ b/target/arm/tcg/t32.decode
@@ -263,6 +263,7 @@ BFCI             1111 0011 011 0 .... 0 ... .... ..0.....     @bfi
 @s0_rnadm        .... .... .... rn:4 ra:4 rd:4 .... rm:4      &s_rrrr s=0
 @s0_rn0dm        .... .... .... rn:4 .... rd:4 .... rm:4      &s_rrrr ra=0 s=0
 @rnadm           .... .... .... rn:4 ra:4 rd:4 .... rm:4      &rrrr
+@rna0m           .... .... .... rn:4 ra:4 .... .... rm:4      &rrrr rd=0
 @rn0dm           .... .... .... rn:4 .... rd:4 .... rm:4      &rrrr ra=0
 @rndm            .... .... .... rn:4 .... rd:4 .... rm:4      &rrr
 @rdm             .... .... .... .... .... rd:4 .... rm:4      &rr
@@ -319,9 +320,18 @@ SMLALDX          1111 1011 1100 .... .... .... 1101 ....      @rnadm
 SMLSLD           1111 1011 1101 .... .... .... 1100 ....      @rnadm
 SMLSLDX          1111 1011 1101 .... .... .... 1101 ....      @rnadm
 
-SMMLA            1111 1011 0101 .... .... .... 0000 ....      @rnadm
-SMMLAR           1111 1011 0101 .... .... .... 0001 ....      @rnadm
-SMMLS            1111 1011 0110 .... .... .... 0000 ....      @rnadm
+{
+  AUTG           1111 1011 0101 .... .... 1111 0000 ....      @rna0m
+  SMMLA          1111 1011 0101 .... .... .... 0000 ....      @rnadm
+}
+{
+  BXAUT          1111 1011 0101 .... .... 1111 0001 ....      @rna0m
+  SMMLAR         1111 1011 0101 .... .... .... 0001 ....      @rnadm
+}
+{
+  PACG           1111 1011 0110 .... 1111 .... 0000 ....      @rndm
+  SMMLS          1111 1011 0110 .... .... .... 0000 ....      @rnadm
+}
 SMMLSR           1111 1011 0110 .... .... .... 0001 ....      @rnadm
 
 SDIV             1111 1011 1001 .... 1111 .... 1111 ....      @rndm
@@ -373,6 +383,11 @@ CLZ              1111 1010 1011 ---- 1111 .... 1000 ....      @rdm
         SEVL     1111 0011 1010 1111 1000 0000 0000 0101
 
         ESB      1111 0011 1010 1111 1000 0000 0001 0000
+
+        # v8.1-m PACBTI extention
+        AUT      1111 0011 1010 1111 1000 0000 0010 1101
+        PAC      1111 0011 1010 1111 1000 0000 0001 1101
+        PACBTI   1111 0011 1010 1111 1000 0000 0000 1101
       ]
 
       # The canonical nop ends in 0000 0000, but the whole rest
diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
index 19a53abede..e495b9c4cb 100644
--- a/target/arm/tcg/translate.c
+++ b/target/arm/tcg/translate.c
@@ -5083,6 +5083,58 @@ static bool trans_SMMLSR(DisasContext *s, arg_rrrr *a)
     return op_smmla(s, a, true, true);
 }
 
+static bool trans_PAC(DisasContext *s, arg_empty *a)
+{
+    /* Handle as if PACBTI is disabled. */
+    return true;
+}
+
+static bool trans_PACBTI(DisasContext *s, arg_empty *a)
+{
+    /* Handle as if PACBTI is disabled. */
+    return true;
+}
+
+static bool trans_PACG(DisasContext *s, arg_rrr *a)
+{
+    if (dc_isar_feature(aa32_m_pacbti, s)) {
+        return false;
+    }
+
+    /* Handle as if PACBTI is disabled. */
+    return true;
+}
+
+static bool trans_BXAUT(DisasContext *s, arg_rrrr *a)
+{
+    if (dc_isar_feature(aa32_m_pacbti, s)) {
+        return false;
+    }
+
+    /* Handle as if PACBTI is disabled. */
+    return true;
+}
+
+static bool trans_AUT(DisasContext *s, arg_empty *a)
+{
+    if (dc_isar_feature(aa32_m_pacbti, s)) {
+        return false;
+    }
+
+    /* Handle as if PACBTI is disabled. */
+    return true;
+}
+
+static bool trans_AUTG(DisasContext *s, arg_rrrr *a)
+{
+    if (dc_isar_feature(aa32_m_pacbti, s)) {
+        return false;
+    }
+
+    /* Handle as if PACBTI is disabled. */
+    return true;
+}
+
 static bool op_div(DisasContext *s, arg_rrr *a, bool u)
 {
     TCGv_i32 t1, t2;
-- 
2.54.0 (Apple Git-157)


