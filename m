Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785D2606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoiVYrMr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcP0g-0008L9-AO; Sat, 12 Dec 2026 10:27:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xcP0e-0008KU-PY
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:27:40 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xcP0c-0005QM-TF
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:27:40 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so1123995f8f.2
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797089257; x=1797694057; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M/DwyOMdqdtw4VGxTLO2zLBdK1AGGaNMIm+X/Z8GiiI=;
 b=YoiVYrMrf7VxJslUpJF/rQAeTmV269R0/jA7gRjHdpM4FAwSqG/Rs5zOKpWH2HiTny
 7l3C6BRfYBSP0wYMpEHOi+6hGxiciRDB9G8vPwb3aXpz+LNawbncQBdfYsy8fwTFHZBf
 qAzodRCYgdw//iN857mBub5Ap/zxhgyBCN1R/5ehBVaAbR0j2642XB80V9xcZ7uXf2qp
 rY7R/3GBy8Ne/EMCT/yTUqIr4MIv77VESBEPeVTQF3WR/vbmekPc7mp7ht6+Akm8deAN
 +VITpF9u66y0UDjOSZpAH19BEPf4EOvaRSHgX33LZHeGqw1zWnCXCUwT4k0Mzb6+XYDl
 cD+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797089257; x=1797694057;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M/DwyOMdqdtw4VGxTLO2zLBdK1AGGaNMIm+X/Z8GiiI=;
 b=eolOmyEUODQKMgBMYoVZlsLKL51O6HYCh8uij5vmXjQwn0csC2YEYnV/s5kwmiz7Y8
 X1BAmxOLwpmz9TvzYpf5G5OOArO3kQifWTfohzQLp2QBzgXeqnCPl5GS9wICdUETp4Q0
 mGSlH0ghvanTyxrrEeaEczt4zJOa8Y2U9ne89reU7zMYpKeA/GBepCN9bqUen/LD4hXJ
 38Xa5Cf+gRwETfCbEJfw6wW3zQGLLkU4J8Vp3+WZuy0PZvyDMaZAAYmtDHoFvW/CL+H2
 Jb7DfXe1+S7596Z5tFSeZ9Qc0p+qPAx9I3fJEjhV11ahCE5jvrXbDAbNZW38Df5FeKc2
 Vb0Q==
X-Gm-Message-State: AB4q+uEyIqja8IcXPfoGJdwUJecIqlx/zjzU8eYadLzIb5cMAjCgOoyz
 4LoZK9UeWtC/sTnJwTInNhhWl1LbGpBt51cRXeLnxzZZA5F5HEsw6QaBWFV7ww==
X-Gm-Gg: AZFdTZen2PO+IEsS749fKIi42yWI8zpU0KJhSYXtKSZuVl7h42O+awuP2ERunPIWN2/
 BCdKN+rZIGb2Gx0paT14HkNN6AGrndAsX1KuOGdFV0ynX+9MXdWkDRubJ8pHitleW4ZdkrwCJN9
 tJkjq+YgETwitutMjQUzPA7emHdu6X0CYm3TUpErMPyH3zrQFDwBMEKkQa15+KWcUh4UPh++6H4
 oiJUz5KGx8xQBZs0IdFZ1FoPIBdOPVqApA/gBjQEc1xIBCi4hCQdR5b+aWGyFuby3I51Wd0IEjX
 rwKf1AAtDZJGDNuG1nI6rMiqsp2P1mVW/gbo+VNcaExU8vN5L7TPk21QebAy6q4tcRcpvSh35/z
 CEZ/OHvyOWnAGPHBJmsviAcc3c7ZpxJ63c5zcJ1YupqeMi2vmqNzsSk0A7QNrRgZQ98cVRDujOi
 9DM336f2S0pXwloy1pukMJU6zLBXjuWT5l7mR3OaTNeWP7DvK1Bsj+a5e9ik9DsdZ1hFb3L+bz3
 eIeDEs164RLBFBDeKqHcXJG7QbdTjCZN1Gbl6ciL/jD40YUqPQRJ0ThjG3BE7s80ZDYlzYgmdhC
 b7rnqKLZxoZZChBzj2If0AKfHqAko9u2I+Aowv8FsfMntbC/cAUrbw0F/tbU1pDrvMAb3drdfhf
 qxYhxXJh1Q4ahcvJI/AW5iyfUlsSneGEWpXav7RCwVQIVTA==
X-Received: by 2002:a05:6000:18a4:b0:49d:78ad:a2ec with SMTP id
 ffacd0b85a97d-4e55ad99d0fmr2517942f8f.25.1797089256780; 
 Sat, 12 Dec 2026 07:27:36 -0800 (PST)
Received: from ehlo.thunderbird.net
 (p200300faaf37c000b5897a955b016b4b.dip0.t-ipconnect.de.
 [2003:fa:af37:c000:b589:7a95:5b01:6b4b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b33eesm13380543f8f.9.2026.12.12.07.27.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 07:27:36 -0800 (PST)
Date: Sat, 12 Dec 2026 15:27:35 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org, Radu Pascale <radu.pascale@nxp.com>
CC: Simona Toaca <simona.toaca@nxp.com>,
 =?ISO-8859-1?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org
Subject: Re: [PATCH 7/9] hw/sd/sdhci: Add missing i.MX uSDHC registers
In-Reply-To: <20261211074640.1458998-8-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
 <20261211074640.1458998-8-radu.pascale@nxp.com>
Message-ID: <A2B109F5-F652-4E65-A0A7-DC0365327BC6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=shentey@gmail.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 11=2E Dezember 2026 07:46:35 UTC schrieb Radu Pascale <radu=2Epascale@n=
xp=2Ecom>:
>From: Simona Toaca <simona=2Etoaca@nxp=2Ecom>
>
>The U-Boot i=2EMX eSDHC driver uses the SYS_CTL or
>the VENDOR_SPEC registers to enable/disable clocking=2E

Looks like <https://lore=2Ekernel=2Eorg/qemu-devel/20261104165927=2E678833=
-7-bin=2Emeng@processmission=2Ecom/> fixes the same issue=2E

Best regards,
Bernhard

>
>Signed-off-by: Simona Toaca <simona=2Etoaca@nxp=2Ecom>
>Signed-off-by: Radu Pascale <radu=2Epascale@nxp=2Ecom>
>---
> hw/sd/sdhci=2Ec | 37 +++++++++++++++++++++++++++++++++++--
> 1 file changed, 35 insertions(+), 2 deletions(-)
>
>diff --git a/hw/sd/sdhci=2Ec b/hw/sd/sdhci=2Ec
>index f33e2cec9b=2E=2E781dedf254 100644
>--- a/hw/sd/sdhci=2Ec
>+++ b/hw/sd/sdhci=2Ec
>@@ -1787,11 +1787,17 @@ static void sdhci_bus_class_init(ObjectClass *kla=
ss, const void *data)
> }
>=20
> /* --- qdev i=2EMX eSDHC --- */
>+#define ESDHC_SYS_CTRL                  0x2C
>+#define ESDHC_SYS_CTRL_PEREN            BIT(2)
>+#define ESDHC_SYS_CTRL_HCKEN            BIT(1)
>+#define ESDHC_SYS_CTRL_IPGEN            BIT(0)
>=20
> #define ESDHC_MIX_CTRL                  0x48
>=20
> #define ESDHC_VENDOR_SPEC               0xc0
>-#define ESDHC_FRC_SDCLK_ON              (1 << 8)
>+#define ESDHC_VENDOR_SPEC_FRC_SDCLK_ON  (1 << 8)
>+#define ESDHC_VENDOR_SPEC_PEREN         (1 << 13)
>+#define ESDHC_VENDOR_SPEC_CKEN          (1 << 14)
>=20
> #define ESDHC_DLL_CTRL                  0x60
>=20
>@@ -1851,6 +1857,8 @@ static uint64_t esdhc_read(void *opaque, hwaddr off=
set, unsigned size)
>     case ESDHC_VENDOR_SPEC:
>         ret =3D s->vendor_spec;
>         break;
>+    case ESDHC_SYS_CTRL:
>+        return 0x0080800F;
>     case ESDHC_DLL_CTRL:
>     case ESDHC_TUNE_CTRL_STATUS:
>     case ESDHC_UNDOCUMENTED_REG27:
>@@ -1879,13 +1887,38 @@ esdhc_write(void *opaque, hwaddr offset, uint64_t=
 val, unsigned size)
>     case ESDHC_WTMK_LVL:
>         break;
>=20
>+    case ESDHC_SYS_CTRL:
>+        if (value & (ESDHC_SYS_CTRL_PEREN |
>+                     ESDHC_SYS_CTRL_HCKEN |
>+                     ESDHC_SYS_CTRL_IPGEN)) {
>+            s->clkcon |=3D SDHC_CLOCK_INT_STABLE |
>+                         SDHC_CLOCK_INT_EN |
>+                         SDHC_CLOCK_SDCLK_EN;
>+        } else {
>+            s->clkcon &=3D ~(SDHC_CLOCK_INT_STABLE |
>+                           SDHC_CLOCK_INT_EN |
>+                           SDHC_CLOCK_SDCLK_EN);
>+        }
>+
>+        break;
>+
>     case ESDHC_VENDOR_SPEC:
>         s->vendor_spec =3D value;
>-        if (value & ESDHC_FRC_SDCLK_ON) {
>+        if (value & ESDHC_VENDOR_SPEC_FRC_SDCLK_ON) {
>             s->prnsts &=3D ~ESDHC_PRNSTS_CLOCK_GATE_OFF;
>         } else {
>             s->prnsts |=3D ESDHC_PRNSTS_CLOCK_GATE_OFF;
>         }
>+
>+        if (value & (ESDHC_VENDOR_SPEC_PEREN | ESDHC_VENDOR_SPEC_CKEN)) =
{
>+            s->clkcon |=3D SDHC_CLOCK_INT_STABLE |
>+                         SDHC_CLOCK_INT_EN |
>+                         SDHC_CLOCK_SDCLK_EN;
>+        } else {
>+            s->clkcon &=3D ~(SDHC_CLOCK_INT_STABLE |
>+                           SDHC_CLOCK_INT_EN |
>+                           SDHC_CLOCK_SDCLK_EN);
>+        }
>         break;
>=20
>     case SDHC_HOSTCTL:

