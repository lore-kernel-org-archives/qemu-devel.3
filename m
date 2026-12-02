Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A355606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 02:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQtOmjE5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYZfr-0006SY-7F; Tue, 01 Dec 2026 21:02:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYZfp-0006Ru-4w
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 21:02:21 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYZfn-0002be-Ab
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 21:02:20 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so7478740b3a.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 18:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796176937; x=1796781737; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=37J98d7EY85CE0owecSMXO9NYtWC4GnEDFYJtjWbMKE=;
 b=uQtOmjE5hpemFsJVJCswA1qw2FiABtgxSe1zj8/j93wCPMrvfdpxJooqX/p6tUIDDj
 UVXCUkhHL3rnF0PvdtcK1CymSPvjE5rI/WiXt+l924l7/sYT/GiF+fBAIWFY5PLr+jNW
 K+FwM3YgTlyCoeWZGoJrr1fpfsPgVQjzfft5EQrF7hFrvq3lDzReiJfW429B+zxRfmOr
 BXlrjFdnwMv3wxRDcvpBJQ0df5M3BhdphhSygPTvKviCvYusXwrSwr54bLRzLWRQZjOS
 wuk+ckq4vpCFNN5NJz4kQyX1oIGL1AxEuyGjPBoXWh/NFEab2WYIPYwE+F9AX3zDNWaK
 d5YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796176937; x=1796781737;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=37J98d7EY85CE0owecSMXO9NYtWC4GnEDFYJtjWbMKE=;
 b=za5AEtDR2nlyiu4NB199W/Hf2Mxp9oqUPkyEYGMR8PKzQ2kNLZF4+SSbJq+gP1icvk
 Pm8YY7I4qn+knbfJinoMhD7/2JTOlKt2kz01ql6ZBjdMGJwRnr72iqviaXC3BAOjc+Y8
 QijMOt3EtKF7ZwVDKBFgCKZQWxMXYEpIq5C8yaDENYTiNYpYqskS9ZVEL0U3S9MwwgGc
 Foxg93Uk58ORT4UlsHMInial0duMujZDn/G8+va26WvTqyIeyEdC4v7npvWMlqInFM/9
 kWIMH1CfL0KZlSGI4LyJeqy0fd+p8bn0TfiFSfO9a0poicBDDa5ssp1a9lVcSyu1er/i
 Oazg==
X-Gm-Message-State: APuU4Z/FhJMGP8d3vDGTN9xda6DMWK+2DH/UZ1bOtlhFvmEU49hnADAK
 cunxN2t/YJBSnkBgmPXiGy1991Sn6OreYMWcWuaqEbW6flH3Y8xUUf5U
X-Gm-Gg: AZFdTZdK+L8eeb5X/wez298CX0f7w7Vh4nniMWt5zRJDw1NDmM2SSejL500Ni74kE1s
 ZBUc/ktxWu9dwJkHtyTsRzdO727ZNomUWTAadgeYPExa6o3faBAMEGx4MrAc8/GD86IOUwliHHf
 hoZhOSSDEptzVypSMnNRN9RuTiKbT5romJ4DcYHcD+HL6Y8EFz3xPadHAgCvV+OHCjwhM2hlnji
 PE0ZV73WjzFypBkFhgbQnbHqhBPxPK//gZ/yozpywL6xK2WLYSgEPIB3x5NjtWJpfds7rcBsQJA
 u507fWGI6KgUUiIOCth3ZNyTuozy/rlhU7CrpM63NJfH1vX+CVhQBzgpkKWCLcXKfd5XLcST81c
 Kw589izNeMMdnnQJXFpBzQwpHpulRPFzZqDEs/nAemmjM5/nRs+c8oZTukqaKFOefnCBVq4dmZ9
 PTdVD+zOoUAmwW/XYPO9cj9336YHHfYTUm+8r1xTbniWrPMDYCBnSYu4bo1fFFrfjsAG3Zqh85a
 Qcz2Ggs+uR9acx82HL4lvlqGTuyT11seSZn3UfiEOd5IU5d0q4RMrq5eH0tMIYj6GtasSwAzboy
 69szg/PoISZtTGrtbiymYOOnXfY7iAznwrQIvzV3JWtK+ntQKvTF3ULOGP1krFNGpm+/HM8NuYL
 8JO9/yC3yIuIFbIfTOD+hXJJKS5oOVZ0=
X-Received: by 2002:a05:6a00:2d84:b0:8a9:b07c:7709 with SMTP id
 d2e1a72fcca58-8c87d0232e6mr24932116b3a.19.1796176937468; 
 Tue, 01 Dec 2026 18:02:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm20916719b3a.27.2026.12.01.18.02.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 18:02:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 02:01:56 +0000
Subject: [PATCH v2] hw/arm/virt: Use g_assert_not_reached() in
 virt_get_caches()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-virt-assert-not-reached-v2-1-d58f4b4ce276@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0Jm7Rha5CeuvIdhMZYBxgg1bW00h
 Ltb8AAuX/K97y3g2Ql7OGcLOI7ixc4J9CEDM9I8MEqXGHSuK6WKHKO4gOSTFnC2AR2TGbnD5mQ
 qKlRZkykh2U/Hvbz352v7Y/+63dmE7W5bjOKDdZ89HdW2+1+JChVS36g+r5uyIH0ZJpLH0dgJ2
 nVdvxEdwp7QAAAA
X-Change-ID: 20261130-virt-assert-not-reached-84c6a3157ac5
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Jonathan Cameron <jic23@kernel.org>, Bin Meng <bin.meng@processmission.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42e.google.com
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

Replace error_setg(&error_abort, ...) on an unreachable branch with
g_assert_not_reached(), as documented in include/qapi/error.h.

In virt_get_caches(), clidr is never populated from a host CPU by any
accelerator (and is explicitly forced to 0 under KVM). All non-zero
CLIDR values come from static TCG CPU model definitions in target/arm/,
which only encode valid CTYPE values 0-4, making the fallback branch for
reserved encodings 5-7 unreachable.

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v2;
- Explain in the commit message why CTYPE values 5-7 cannot occur in
  virt_get_caches() (Jonathan Cameron).
- Link to v1: https://lore.kernel.org/qemu-devel/20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com
---
 hw/arm/virt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e..278882e 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -383,8 +383,7 @@ unsigned int virt_get_caches(const VirtMachineState *vms, CPUCoreCaches *caches)
             set_cpu_cache(&caches[num_cache++], INSTRUCTION_CACHE, cache_level,
                           true);
         } else {
-            error_setg(&error_abort, "Unrecognized cache type");
-            return 0;
+            g_assert_not_reached();
         }
     }
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-virt-assert-not-reached-84c6a3157ac5

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


